//! Source-derived M0 expectations only. Neither observed Dart writes nor a
//! simulation of cellular evolution. Slot 9 is NOT part of the shared prefix.
use crate::inventory::{Contract, Entry, Inventory, Parameter, PresetKey, Role};
use fractal_core::catalog_baseline::{CatalogBaseline, ModuleId, ParameterValue, View};
use serde_json::{Number, Value, json};
use std::collections::{BTreeMap, BTreeSet};

type Result<T> = std::result::Result<T, String>;

#[derive(Clone, Copy)]
pub enum Layout {
    Julia,
    Cellular,
}

impl Layout {
    pub fn check_contract(self, id: &str, contract: &Contract) -> Result<()> {
        if !contract.samplers.is_empty() || contract.sampler_count != Some(0) {
            return Err(format!("{id}: unexpected or unresolved samplers"));
        }
        let tail = match self {
            Self::Julia => ["uJuliaReal", "uJuliaImag", "uTransparentBg"],
            Self::Cellular => ["uTransparentBg", "uBirthMask", "uSurvivalMask"],
        };
        let common = [
            "uTime",
            "uResolution",
            "uCenter",
            "uZoom",
            "uIterations",
            "uBailout",
            "uColorScheme",
        ];
        if contract.status != "declarations_resolved"
            || contract.float_slot_count != Some(12)
            || contract.float_slots.len() != common.len() + tail.len()
        {
            return Err(format!("{id}: expected 12 resolved floats"));
        }
        let mut slot = 0;
        for (name, actual) in common.into_iter().chain(tail).zip(&contract.float_slots) {
            let (kind, width) = match name {
                "uResolution" | "uCenter" => ("vec2", 2),
                _ => ("float", 1),
            };
            if *actual != json!({"slot":slot, "name":name, "type":kind, "width":width}) {
                return Err(format!(
                    "{id}: slot {slot} expected {kind} {name}, got {actual}"
                ));
            }
            slot += width;
        }
        Ok(())
    }
}

const CHEBYSHEV: &str = "f0166_chebyshev_julia";
type Params = BTreeMap<String, ParameterValue>;

fn finite(n: &Number, field: &str) -> Result<f64> {
    n.as_f64()
        .filter(|n| n.is_finite())
        .ok_or_else(|| format!("nonfinite {field}"))
}

fn read(p: &Parameter, params: &Params, name: &str, kind: &str) -> Result<f64> {
    if p.id != name || p.kind != kind {
        return Err(format!(
            "expected {name} ({kind}), got {} ({})",
            p.id, p.kind
        ));
    }
    let numeric = |value: &ParameterValue| match value {
        ParameterValue::Number(n) => finite(n, name),
        _ => Err(format!("expected numeric {name}")),
    };
    // The declaration default is the missing-key fallback, not necessarily
    // the opening preset (notably julia's palette 0 vs 19).
    let fallback = numeric(&p.default)?;
    params.get(name).map_or(Ok(fallback), numeric)
}

pub struct Input<'a> {
    pub params: &'a Params,
    pub camera: &'a View,
    pub width: u32,
    pub height: u32,
    pub time: f64,
    pub transparent: bool,
}

impl Layout {
    pub fn encode(
        self,
        id: &str,
        declarations: &[Parameter],
        input: &Input<'_>,
    ) -> Result<[u32; 12]> {
        let [iterations, bailout, scheme, x, y] = declarations else {
            return Err("expected five parameter declarations".into());
        };
        let params = input.params;
        let iterations = read(iterations, params, "iterations", "integer")?;
        let bailout = read(bailout, params, "bailout", "float")?;
        let palette = read(scheme, params, "colorScheme", "enumeration")?;
        let alpha = if input.transparent { 1.0 } else { 0.0 };
        let [color, a, b, c] = match self {
            Layout::Julia => [
                if id == CHEBYSHEV && palette == 1.0 {
                    65.0
                } else {
                    palette
                },
                read(x, params, "juliaCReal", "float")?,
                read(y, params, "juliaCImag", "float")?,
                alpha,
            ],
            Layout::Cellular => {
                let mask = |p: &Parameter, name: &str| {
                    let kind = if id.starts_with("life_like_") {
                        "integer"
                    } else {
                        "float"
                    };
                    let value = read(p, params, name, kind)?;
                    // Only escape_time/builder.dart clamps its extra values.
                    if id == "maze_ca" {
                        if finite(&p.min, name)? != 0.0 || finite(&p.max, name)? != 511.0 {
                            return Err(format!("unexpected {name} bounds"));
                        }
                        return Ok(value.clamp(0.0, 511.0));
                    }
                    Ok(value)
                };
                [
                    palette,
                    alpha,
                    mask(x, "birthMask")?,
                    mask(y, "survivalMask")?,
                ]
            }
        };
        let view = input.camera;
        let values = [
            input.time,
            f64::from(input.width),
            f64::from(input.height),
            finite(&view.pan_x, "panX")?,
            finite(&view.pan_y, "panY")?,
            finite(&view.zoom, "zoom")?,
            iterations,
            bailout,
            color,
            a,
            b,
            c,
        ];
        if let Some(slot) = values.iter().position(|n| !(*n as f32).is_finite()) {
            return Err(format!("nonfinite float32 at slot {slot}"));
        }
        Ok(values.map(|n| (n as f32).to_bits()))
    }

    fn packets(
        self,
        id: &ModuleId,
        entry: &Entry,
        group: &str,
        cases: &mut Vec<Value>,
    ) -> Result<()> {
        let name = id.as_str();
        let emit = |case: &str, preset: Option<&PresetKey>, input: Input<'_>| -> Result<Value> {
            let bits = self.encode(name, &entry.parameters, &input)?;
            Ok(json!({"case_id":format!("{name}:{case}"),"module_id":id,
                "catalog_ids":entry.definition.catalog.iter().map(|c|&c.id).collect::<Vec<_>>(),
                "preset":preset,"params":input.params,"camera":input.camera,
                "width":input.width,"height":input.height,"time":input.time,"transparent":input.transparent,
                "shader_asset":entry.definition.shader_asset,"layout_key":group,"layout_version":1,
                "float_bits":bits,"samplers":[]}))
        };
        let default = entry
            .presets
            .keys()
            .find(|k| k.role == Role::Default)
            .ok_or("missing default preset")?;
        let from_preset = |case: &str, role: Role| {
            // Classic deliberately reuses the default ID. Neither isBuiltIn nor
            // a lookup by string alone selects the correct preset.
            let (key, p) = entry
                .presets
                .iter()
                .find(|(key, _)| key.role == role && key.position == 0 && key.id == default.id)
                .ok_or_else(|| format!("missing {case} preset {} at position 0", default.id))?;
            if case == "classic" && p.name != "Classic" {
                return Err("expected Classic at built-in position 0".into());
            }
            emit(
                case,
                Some(key),
                Input {
                    params: &p.params,
                    camera: &p.view,
                    width: 96,
                    height: 96,
                    time: 0.0,
                    transparent: false,
                },
            )
        };
        cases.push(from_preset("default", Role::Default)?);
        let mut edits = json!({"iterations":64,"bailout":4.0,"colorScheme":1});
        match self {
            Layout::Julia => {
                edits["juliaCReal"] = json!(-0.75);
                edits["juliaCImag"] = json!(0.125);
            }
            Layout::Cellular => {
                edits["birthMask"] = json!(8);
                edits["survivalMask"] = json!(12);
            }
        }
        let params = serde_json::from_value(edits).map_err(|e| e.to_string())?;
        let camera = serde_json::from_value(
            json!({"panX":0.125,"panY":-0.25,"zoom":1.5,"rotX":0,"rotY":0,"rotZ":0}),
        )
        .map_err(|e| e.to_string())?;
        cases.push(emit(
            "edit",
            None,
            Input {
                params: &params,
                camera: &camera,
                width: 128,
                height: 96,
                time: 0.25,
                transparent: true,
            },
        )?);
        if name == CHEBYSHEV {
            cases.push(from_preset("classic", Role::BuiltIn)?);
        }
        Ok(())
    }
}

pub fn build(
    live: &Inventory,
    frozen: &CatalogBaseline,
    report: &Value,
    digest: &str,
) -> Result<Value> {
    // Preflight verifies hashes of listed sources. Require the setters behind
    // these expectations to actually be in that source set as well.
    for (anchor, source) in [
        ("julia", "fractals/julia_module.dart"),
        (
            "julia",
            "builders/shared_catalogs/shared_julia_catalog.dart",
        ),
        ("maze_ca", "builders/escape_time/builder.dart"),
        (
            "maze_ca",
            "builders/escape_time_catalog/families/cellular_stochastic.dart",
        ),
        (
            "maze_ca",
            "builders/shared_catalogs/shared_residual_ca_catalog.dart",
        ),
        (
            "maze_ca",
            "builders/shared_catalogs/shared_life_like_catalog.dart",
        ),
        ("julia", "param_reader.dart"),
    ] {
        let path = format!("lib/core/modules/{source}");
        if !live.coverage.sources.contains_key(&path) {
            return Err(format!("{anchor}: missing source {path}"));
        }
    }
    if live.escape_slots.as_ref()
        != Some(&json!({
            "time":0,"resolutionX":1,"resolutionY":2,"centerX":3,"centerY":4,"zoom":5,
            "iterations":6,"bailout":7,"colorScheme":8,"transparentBackground":9,"extraStart":10
        }))
    {
        return Err("maze_ca: incompatible EscapeTimeUniformSlots layout".into());
    }
    let mut cases = vec![];
    let mut variants = BTreeMap::new();
    for (anchor, group, layout, asset, count) in [
        (
            "julia",
            "julia",
            Layout::Julia,
            "shaders/escape_time_family/core/julia_gpu.frag",
            52,
        ),
        (
            "maze_ca",
            "cellular_bs",
            Layout::Cellular,
            "shaders/cellular_and_stochastic/maze_ca_gpu.frag",
            57,
        ),
    ] {
        // The reviewed builder sets coincide with these immutable M0 identities.
        // Never take *values* from M0 or admit a new user by shader path alone.
        let reviewed: BTreeSet<_> = frozen
            .modules()
            .payload
            .records
            .iter()
            .filter(|m| m.shader_asset == asset)
            .map(|m| &m.id)
            .collect();
        let ids: Vec<ModuleId> = serde_json::from_value(report["scopes"][group]["ids"].clone())
            .map_err(|e| format!("{group} report IDs: {e}"))?;
        let actual: BTreeSet<_> = ids.iter().collect();
        if let Some(id) = actual.difference(&reviewed).next() {
            return Err(format!("{}: unreviewed {group} layout", id.as_str()));
        }
        if let Some(id) = reviewed.difference(&actual).next() {
            return Err(format!("{}: missing {group} layout", id.as_str()));
        }
        if ids.len() != count || actual.len() != count {
            return Err(format!("{group}: expected {count} distinct IDs"));
        }
        let contract = live
            .contracts
            .get(asset)
            .ok_or_else(|| format!("{anchor}: unknown layout {asset}"))?;
        if contract.module_ids != ids {
            return Err(format!("{anchor}: contract identities differ for {asset}"));
        }
        layout.check_contract(anchor, contract)?;
        for id in &ids {
            let name = id.as_str();
            let entry = live
                .entries
                .get(id)
                .ok_or_else(|| format!("{name}: missing inventory entry"))?;
            if entry.definition.shader_asset != asset || entry.evidence.renderer.kind != "shader" {
                return Err(format!(
                    "{name}: unknown layout {}",
                    entry.definition.shader_asset
                ));
            }
            variants.insert(
                id.clone(),
                json!({"parameters":entry.parameters,"mathematics":entry.capabilities.mathematics,
                "shader_iteration_ceiling":matches!(layout,Layout::Julia).then_some(320)}),
            );
            layout
                .packets(id, entry, group, &mut cases)
                .map_err(|e| format!("{name}: {e}"))?;
        }
    }
    Ok(
        json!({"schema":1,"coverage_sha256":live.coverage_sha256,"files_sha256":live.coverage.files_sha256,
        "source_set_sha256":live.coverage.source_set_sha256,"report_sha256":digest,
        "evidence":"M0_source_expectations","setter_comparison":"untested",
        "variants":variants,"cases":cases}),
    )
}
