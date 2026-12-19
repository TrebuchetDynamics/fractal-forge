//! Read-only live schema. In particular, neither the historical Animation and
//! ParameterKind enums nor the M0 preset identity rule describe this producer.
use fractal_core::catalog_baseline::{
    CatalogEntry, Dimension, Envelope, Mathematics, ModuleId, ModulePresets, ParameterOption,
    ParameterValue, PrecisionPath, PrecisionSample, Preset,
};
use serde::{Deserialize, Serialize, de::DeserializeOwned};
use serde_json::{Number, Value, json};
use std::collections::{BTreeMap, BTreeSet};

type ById<T> = BTreeMap<ModuleId, T>;
type Result<T> = std::result::Result<T, String>;

#[derive(Deserialize)]
struct Documents {
    coverage_sha256: String,
    coverage: Coverage,
    modules: Envelope<Value>,
    parameters: Envelope<Value>,
    presets: Envelope<Value>,
    capabilities: Envelope<Value>,
    #[serde(rename = "shader-contracts")]
    contracts: Envelope<Value>,
}

#[derive(Deserialize)]
pub struct Coverage {
    schema: u32,
    pub files_sha256: BTreeMap<String, String>,
    pub source_set_sha256: String,
    pub sources: BTreeMap<String, String>,
    pub m0: Value,
    pub renamed_ids: ById<Rename>,
    pub auxiliary_assets: Vec<String>,
    pub precision_routes: BTreeMap<String, usize>,
    rows: Vec<Value>,
}

#[derive(Deserialize, Serialize)]
pub struct Rename {
    target: ModuleId,
    view_transform: String,
}

#[derive(Deserialize, Serialize)]
#[serde(rename_all = "camelCase")]
enum Animation {
    Static,
    TimeDriven,
    StepDriven,
}

#[derive(Deserialize, Serialize)]
pub struct Definition {
    #[serde(deserialize_with = "Option::deserialize")]
    pub registry_order: Option<usize>,
    pub catalog: Vec<CatalogEntry>,
    pub diagnostic: bool,
    pub shader_asset: String,
    animation: Animation,
    dimension: Dimension,
    display_name_en: String,
    hides_effect_controls: bool,
    horizontal_orbit_sign: Number,
}

#[derive(Deserialize, Serialize)]
pub struct Alias {
    pub target: ModuleId,
    power: Number,
    view_transform: String,
}

#[derive(Deserialize, Serialize)]
pub struct Route {
    pub kind: String,
    pub source: String,
}

#[derive(Deserialize, Serialize)]
#[serde(tag = "kind")]
pub enum Algorithm {
    #[serde(rename = "rs")]
    Rust { source: String },
    #[serde(rename = "dart")]
    Dart { source: String },
    #[serde(rename = "frag")]
    Shader { source: String },
    #[serde(rename = "unknown")]
    Unknown { reason: String },
}

#[derive(Deserialize, Serialize)]
pub struct Evidence {
    pub non_fractal: bool,
    pub performance: bool,
    pub production_fractal: bool,
    pub explore: bool,
    pub public: bool,
    #[serde(deserialize_with = "Option::deserialize")]
    pub hidden_reason: Option<String>,
    #[serde(deserialize_with = "Option::deserialize")]
    pub alias: Option<Alias>,
    pub renderer: Route,
    pub algorithm: Algorithm,
    pub shader_users: Vec<ModuleId>,
}

#[derive(Deserialize)]
struct Parameters {
    parameters: Vec<Parameter>,
}

#[derive(Deserialize, Serialize)]
pub struct Parameter {
    pub id: String,
    order: usize,
    #[serde(rename = "type")]
    pub kind: String,
    pub default: ParameterValue,
    label_en: String,
    #[serde(deserialize_with = "Option::deserialize")]
    control: Option<String>,
    resolved_control: String,
    pub min: Number,
    pub max: Number,
    step: Number,
    options: Vec<ParameterOption>,
}

impl Parameter {
    fn accepts(&self, value: &ParameterValue) -> bool {
        use ParameterValue::*;
        match (self.kind.as_str(), value) {
            ("integer" | "float", Number(_)) | ("boolean", Boolean(_)) | ("turnRule", Text(_)) => {
                true
            }
            ("decimalInteger", Text(text)) => {
                let digits = text.strip_prefix('-').unwrap_or(text);
                !digits.is_empty() && digits.bytes().all(|c| c.is_ascii_digit())
            }
            ("enumeration", _) => self
                .options
                .iter()
                .any(|o| std::mem::discriminant(&o.value) == std::mem::discriminant(value)),
            _ => false,
        }
    }
}

#[derive(Debug, PartialEq, Eq, PartialOrd, Ord, Serialize)]
#[serde(rename_all = "snake_case")]
pub enum Role {
    Default,
    BuiltIn,
}

#[derive(Debug, PartialEq, Eq, PartialOrd, Ord, Serialize)]
pub struct PresetKey {
    pub module_id: ModuleId,
    pub role: Role,
    pub position: usize,
    pub id: String,
}

type Presets = BTreeMap<PresetKey, Preset>;

// View stores trajectory as opaque metadata. Check the live settings shape
// without narrowing systems to the three supported by the frozen Rust reader
// or reserializing the original numbers through floating point.
fn valid_trajectory(t: &Value) -> bool {
    t["version"] == 1
        && t["integrator"] == "rk4"
        && t["system"].as_str().is_some_and(|s| !s.is_empty())
        && t["projection"].as_str().is_some_and(|s| !s.is_empty())
        && t["burnInSteps"].is_u64()
        && t["retainedSteps"].is_u64()
        && t["stepSize"].is_number()
        && t["seed"]
            .as_array()
            .is_some_and(|seed| seed.len() == 3 && seed.iter().all(Value::is_number))
}

pub fn index_presets(record: ModulePresets) -> Result<Presets> {
    let mut presets = BTreeMap::new();
    let mut built_ids = BTreeSet::new();
    let default = std::iter::once((Role::Default, 0, record.default));
    let built = record
        .built_in
        .into_iter()
        .enumerate()
        .map(|(i, p)| (Role::BuiltIn, i, p));
    for (role, position, preset) in default.chain(built) {
        let valid = match role {
            Role::Default => preset.order.is_none(),
            Role::BuiltIn => {
                preset.is_built_in
                    && preset.order == Some(Some(position as u64))
                    && built_ids.insert(preset.id.clone())
            }
        };
        if !valid || preset.id.is_empty() || preset.module_id != record.module_id {
            return Err(format!(
                "{}: invalid {role:?} preset {position}: {}",
                record.module_id.as_str(),
                preset.id
            ));
        }
        if let Some(trajectory) = preset.view.metadata.get("trajectory")
            && !valid_trajectory(trajectory)
        {
            return Err(format!(
                "{}: invalid trajectory in {role:?} preset {position}: {}",
                record.module_id.as_str(),
                preset.id
            ));
        }
        let key = PresetKey {
            module_id: record.module_id.clone(),
            role,
            position,
            id: preset.id.clone(),
        };
        presets.insert(key, preset);
    }
    Ok(presets)
}

#[derive(Deserialize, Serialize)]
pub struct Capabilities {
    curated_cpu: bool,
    native_cpu: bool,
    #[serde(deserialize_with = "Option::deserialize")]
    pub gpu_ceiling_zoom: Option<Number>,
    #[serde(deserialize_with = "Option::deserialize")]
    pub precision_default_power: Option<Number>,
    pub precision_samples: Vec<PrecisionSample>,
    pub mathematics: Mathematics,
}

impl Capabilities {
    pub fn validate_gpu(&self, asset: &str) -> Result<()> {
        let gpu = !asset.is_empty();
        // baseline_inventory.dart exports this ordered probe grid, not just
        // seven interchangeable observations. Compare without float conversion.
        let zooms = [
            "1.0",
            "100000.0",
            "5000000.0",
            "10000000.0",
            "1000000000.0",
            "1000000000000.0",
            "1e+30",
        ];
        let expected = if gpu { &zooms[..] } else { &[] };
        if self.gpu_ceiling_zoom.is_some() != gpu
            || self.precision_default_power.is_some() != gpu
            || self
                .precision_samples
                .iter()
                .map(|s| s.zoom.as_str())
                .ne(expected.iter().copied())
        {
            return Err("inconsistent GPU ceiling, power or precision samples".into());
        }
        Ok(())
    }
}

#[derive(Deserialize, Serialize)]
pub struct Contract {
    pub module_ids: Vec<ModuleId>,
    pub status: String,
    declared_in_pubspec: bool,
    includes: Vec<String>,
    pub dart_setter_abi: Value,
    pub float_slots: Vec<Value>,
    pub samplers: Vec<Value>,
    #[serde(deserialize_with = "Option::deserialize")]
    pub float_slot_count: Option<u64>,
    #[serde(deserialize_with = "Option::deserialize")]
    pub sampler_count: Option<u64>,
    unresolved: Vec<String>,
}

pub struct Entry {
    pub definition: Definition,
    pub evidence: Evidence,
    pub parameters: Vec<Parameter>,
    pub presets: Presets,
    pub capabilities: Capabilities,
}

pub struct Inventory {
    pub coverage_sha256: String,
    pub coverage: Coverage,
    pub entries: ById<Entry>,
    pub contracts: BTreeMap<String, Contract>,
    pub escape_slots: Option<Value>,
}

// Decode records individually so even a type error names its source identity.
fn index<K: DeserializeOwned + Ord, T: DeserializeOwned>(
    kind: &str,
    field: &str,
    records: Vec<Value>,
) -> Result<BTreeMap<K, T>> {
    let mut result = BTreeMap::new();
    for (i, record) in records.into_iter().enumerate() {
        let id = record[field]
            .as_str()
            .filter(|s| !s.is_empty())
            .ok_or_else(|| format!("{kind} record {i}: invalid {field}"))?
            .to_owned();
        let key = serde_json::from_value(json!(id)).map_err(|e| format!("{kind} {id}: {e}"))?;
        let item = serde_json::from_value(record).map_err(|e| format!("{kind} {id}: {e}"))?;
        if result.insert(key, item).is_some() {
            return Err(format!("duplicate {kind}: {id}"));
        }
    }
    Ok(result)
}

fn join<T: DeserializeOwned>(doc: Envelope<Value>, modules: &ById<Definition>) -> Result<ById<T>> {
    let records: ById<T> = index(&doc.kind, "module_id", doc.payload.records)?;
    if let Some(id) = records
        .keys()
        .find(|id| !modules.contains_key(id))
        .or_else(|| modules.keys().find(|id| !records.contains_key(id)))
    {
        return Err(format!("{}: unmatched module {}", doc.kind, id.as_str()));
    }
    Ok(records)
}

impl Inventory {
    pub fn parse(bytes: &[u8]) -> Result<Self> {
        let Documents {
            coverage_sha256,
            mut coverage,
            modules,
            parameters,
            presets,
            capabilities,
            contracts,
        } = serde_json::from_slice(bytes)
            .map_err(|e| format!("inventory envelopes/coverage.json: {e}"))?;
        if coverage.schema != 1 {
            return Err("coverage.json: expected schema 1".into());
        }
        let modules: ById<Definition> = index("modules", "id", modules.payload.records)?;
        let mut parameters: ById<Parameters> = join(parameters, &modules)?;
        let mut presets = join(presets, &modules)?;
        let mut capabilities = join(capabilities, &modules)?;
        let layouts = contracts
            .payload
            .metadata
            .get("family_float_slots")
            .and_then(Value::as_object)
            .filter(|m| !m.is_empty())
            .ok_or("shader-contracts: missing family_float_slots")?;
        for (family, slots) in layouts {
            if !slots
                .as_object()
                .is_some_and(|m| !m.is_empty() && m.values().all(Value::is_u64))
            {
                return Err(format!(
                    "shader-contracts: invalid family_float_slots for {family}"
                ));
            }
        }
        let contracts: BTreeMap<String, Contract> =
            index("shader-contracts", "asset", contracts.payload.records)?;
        let mut rows: ById<Value> = index("coverage", "id", std::mem::take(&mut coverage.rows))?;
        let mut entries = ById::new();
        let mut catalog_ids = BTreeSet::new();
        let mut catalog_order = BTreeSet::new();
        let mut registry_order = BTreeSet::new();
        let mut users: BTreeMap<String, Vec<ModuleId>> = BTreeMap::new();
        let mut routes = BTreeMap::new();
        for (id, definition) in modules {
            let name = id.as_str();
            let row = rows
                .remove(&id)
                .ok_or_else(|| format!("missing coverage: {name}"))?;
            let descriptor = json!(&definition);
            for field in ["catalog", "registry_order", "diagnostic", "shader_asset"] {
                if row.get(field) != descriptor.get(field) {
                    return Err(format!("{name}: inconsistent {field}"));
                }
            }
            let evidence: Evidence =
                serde_json::from_value(row).map_err(|e| format!("coverage {name}: {e}"))?;
            if let Some(order) = definition.registry_order
                && !registry_order.insert(order)
            {
                return Err(format!("{name}: duplicate registry order {order}"));
            }
            if definition.catalog.is_empty() {
                return Err(format!("{name}: missing catalog entry"));
            }
            for item in &definition.catalog {
                if item.id.as_str() != format!("{}.{name}", item.family)
                    || !catalog_ids.insert(item.id.clone())
                    || !item.order.is_some_and(|order| catalog_order.insert(order))
                {
                    return Err(format!(
                        "{name}: invalid catalog identity or order {}",
                        item.id.as_str()
                    ));
                }
            }
            let asset = &definition.shader_asset;
            if !asset.is_empty() {
                users.entry(asset.clone()).or_default().push(id.clone());
            }
            let entry = Entry {
                definition,
                evidence,
                parameters: parameters
                    .remove(&id)
                    .ok_or_else(|| format!("missing parameters: {name}"))?
                    .parameters,
                presets: index_presets(
                    presets
                        .remove(&id)
                        .ok_or_else(|| format!("missing presets: {name}"))?,
                )?,
                capabilities: capabilities
                    .remove(&id)
                    .ok_or_else(|| format!("missing capabilities: {name}"))?,
            };
            entry
                .validate(&coverage, &contracts, &mut routes)
                .map_err(|e| format!("{name}: {e}"))?;
            entries.insert(id, entry);
        }
        if let Some(id) = rows.keys().next() {
            return Err(format!("orphan coverage: {}", id.as_str()));
        }
        if registry_order.iter().copied().ne(0..registry_order.len())
            || catalog_order
                .iter()
                .copied()
                .ne(0..catalog_order.len() as u64)
        {
            return Err("modules: non-contiguous registry or catalog order".into());
        }
        if routes != coverage.precision_routes {
            return Err("coverage.json: precision_routes mismatch".into());
        }
        let mut auxiliary = vec![];
        for (asset, contract) in &contracts {
            let ids = users.remove(asset).unwrap_or_default();
            if ids.is_empty() {
                auxiliary.push(asset.clone());
            }
            if contract.module_ids != ids || !contract.valid(asset, &coverage) {
                let user = ids
                    .first()
                    .or_else(|| contract.module_ids.first())
                    .map_or("auxiliary", ModuleId::as_str);
                return Err(format!(
                    "shader-contracts: {user}: invalid association or declarations: {asset}"
                ));
            }
            for id in ids {
                if entries
                    .get(&id)
                    .is_none_or(|e| e.evidence.shader_users != contract.module_ids)
                {
                    return Err(format!("{}: wrong shader_users for {asset}", id.as_str()));
                }
            }
        }
        if let Some(asset) = users.keys().next() {
            return Err(format!("missing shader contract: {asset}"));
        }
        if auxiliary != coverage.auxiliary_assets {
            return Err("coverage.json: auxiliary_assets mismatch".into());
        }
        for (id, rename) in &coverage.renamed_ids {
            if entries.contains_key(id)
                || !entries.contains_key(&rename.target)
                || rename.view_transform != "identity"
            {
                return Err(format!("invalid renamed ID: {}", id.as_str()));
            }
        }
        // Join both ways: dropping the alias and changing hidden_reason must
        // not turn an existing degree preset into a separate identity.
        let mut degrees = BTreeMap::new();
        for (target, entry) in &entries {
            for (key, preset) in &entry.presets {
                if key.role == Role::BuiltIn
                    && let Some(id) = key.id.strip_suffix("-degree")
                    && degrees
                        .insert(id, (target, preset.params.get("power")))
                        .is_some()
                {
                    return Err(format!("{id}: duplicate saved alias target"));
                }
            }
        }
        for (id, entry) in &entries {
            let degree = degrees.remove(id.as_str());
            if let Some(alias) = &entry.evidence.alias {
                // burningShipDegreeView reflects only the legacy power4–7 shaders.
                let flip = matches!(
                    id.as_str().strip_prefix("burning_ship_power"),
                    Some("4" | "5" | "6" | "7")
                );
                if !matches!(degree, Some((target, Some(ParameterValue::Number(n)))) if target == &alias.target && n == &alias.power)
                    || alias.view_transform != if flip { "flip_pan_y" } else { "identity" }
                {
                    return Err(format!("{}: invalid saved alias", id.as_str()));
                }
            } else if degree.is_some() {
                return Err(format!("{}: missing saved alias", id.as_str()));
            }
        }
        if let Some(id) = degrees.keys().next() {
            return Err(format!("{id}: orphan degree preset"));
        }
        Ok(Self {
            coverage_sha256,
            coverage,
            entries,
            escape_slots: layouts.get("EscapeTimeUniformSlots").cloned(),
            contracts,
        })
    }
}

impl Entry {
    fn validate(
        &self,
        coverage: &Coverage,
        contracts: &BTreeMap<String, Contract>,
        routes: &mut BTreeMap<String, usize>,
    ) -> Result<()> {
        let d = &self.definition;
        let e = &self.evidence;
        let asset = &d.shader_asset;
        let explore = d.catalog.iter().any(|c| !c.hidden_from_explore);
        let production = d.registry_order.is_some() && !d.diagnostic && !e.non_fractal;
        if d.diagnostic != asset.starts_with("shaders/diagnostic/")
            || e.performance != d.catalog.iter().any(|c| c.family == "performance")
            || e.explore != explore
            || e.production_fractal != production
            || e.public != (production && explore)
            || e.hidden_reason.is_some() == explore
            || e.alias.is_some() != (e.hidden_reason.as_deref() == Some("legacy_degree_preset"))
        {
            return Err("inconsistent scope or alias".into());
        }
        let default = self.presets.values().next().ok_or("missing default")?;
        let id = default.module_id.as_str();
        let route = &e.renderer;
        // Match the producer's dispatch, not just any existing source with a
        // plausible extension. The coupled lattice uses a shorter file stem.
        let stem = if id == "coupled_logistic_map_lattice" {
            "coupled_logistic_lattice"
        } else {
            id
        };
        let exact = format!("lib/features/renderer/widgets/renderer/{id}_exact_renderer.dart");
        let trajectory = default.view.metadata.get("trajectory");
        let valid = match route.kind.as_str() {
            "shader" => {
                !asset.is_empty()
                    && route.source == *asset
                    && !coverage.sources.contains_key(&exact)
            }
            "trajectory" => {
                route.source
                    == "lib/features/renderer/widgets/canvas/attractor_trajectory_canvas.dart"
            }
            "exact" => route.source == exact,
            "view" => asset.is_empty() && route.source.ends_with(&format!("/{stem}_view.dart")),
            _ => false,
        };
        if !valid
            || (route.kind == "trajectory") != trajectory.is_some()
            || !coverage.sources.contains_key(&route.source)
            || (asset.is_empty() && !e.shader_users.is_empty())
        {
            return Err(format!("invalid renderer: {}", route.source));
        }
        let bound = match &e.algorithm {
            Algorithm::Rust { source } => {
                route.kind == "view"
                    && source == &format!("rust/crates/fractal-core/src/{id}.rs")
                    && coverage.sources.contains_key(source)
            }
            Algorithm::Dart { source } => {
                coverage.sources.contains_key(source)
                    && match route.kind.as_str() {
                        "trajectory" => source == "lib/core/modules/attractor_trajectory.dart",
                        "exact" => source == &format!("lib/core/models/{id}_model.dart"),
                        "view" => ["", "_model", "_frame"].iter().any(|suffix| {
                            source == &format!("lib/core/modules/fractals/{stem}{suffix}.dart")
                        }),
                        _ => false,
                    }
            }
            Algorithm::Shader { source } => route.kind == "shader" && source == asset,
            Algorithm::Unknown { reason } => !reason.trim().is_empty(),
        };
        if !bound {
            return Err("invalid algorithm source or missing unknown reason".into());
        }
        let mut params = BTreeMap::new();
        for (position, p) in self.parameters.iter().enumerate() {
            if p.id.is_empty()
                || p.order != position
                || params.insert(&p.id, p).is_some()
                || !p.accepts(&p.default)
            {
                return Err(format!("invalid parameter {} at {position}", p.id));
            }
        }
        for preset in self.presets.values() {
            for (key, value) in &preset.params {
                // Some 3D variants carry a fixed selector, not an editable control.
                if !params.get(key).map_or(
                    key == "fractalType"
                        && matches!(d.dimension, Dimension::ThreeD)
                        && matches!(value, ParameterValue::Number(_)),
                    |p| p.accepts(value),
                ) {
                    return Err(format!("preset {}: invalid parameter {key}", preset.id));
                }
            }
        }
        self.capabilities.validate_gpu(asset)?;
        if let Some(power) = &self.capabilities.precision_default_power {
            let expected = match default.params.get("power") {
                Some(ParameterValue::Number(n)) => n.clone(),
                _ => Number::from(2),
            };
            if *power != expected {
                return Err("precision power disagrees with default preset".into());
            }
        }
        for sample in &self.capabilities.precision_samples {
            // RendererPlanModuleResolver selects dedicated assets for the two
            // extended GPU paths. An arbitrary unused contract is not evidence.
            let (path, expected) = match sample.path {
                PrecisionPath::Cpu => ("cpu", None),
                PrecisionPath::GpuFloat => ("gpuFloat", Some(asset.as_str())),
                PrecisionPath::GpuDoubleFloat => (
                    "gpuDoubleFloat",
                    Some("shaders/legacy/precision/mandelbrot_df2.frag"),
                ),
                PrecisionPath::GpuPerturbation => (
                    "gpuPerturbation",
                    Some("shaders/escape_time_family/core/escape_time_perturb_gpu.frag"),
                ),
            };
            if sample.shader_asset.as_deref() != expected
                || expected.is_some_and(|s| {
                    s != asset && contracts.get(s).is_none_or(|c| !c.module_ids.is_empty())
                })
            {
                return Err(format!(
                    "shader-contracts: invalid precision asset {:?} for {path}",
                    sample.shader_asset
                ));
            }
            *routes.entry(path.into()).or_default() += 1;
        }
        Ok(())
    }
}

impl Contract {
    fn valid(&self, asset: &str, coverage: &Coverage) -> bool {
        let abi = &self.dart_setter_abi;
        let resolved = self.unresolved.is_empty();
        if !self.declared_in_pubspec
            || !coverage.sources.contains_key(asset)
            || self
                .includes
                .iter()
                .any(|p| !coverage.sources.contains_key(p))
            || abi["status"] != "unresolved"
            || abi["shader_source_path"] != asset
            || abi["reason"].as_str().is_none_or(|s| s.trim().is_empty())
            || abi["source_path"] != "lib/core/modules/module_registry.dart"
            || !coverage
                .sources
                .contains_key("lib/core/modules/module_registry.dart")
            || self.status
                != if resolved {
                    "declarations_resolved"
                } else {
                    "unresolved"
                }
        {
            return false;
        }
        let mut count = 0;
        for slot in &self.float_slots {
            let Some(width) = slot["width"].as_u64().filter(|w| (1..=4).contains(w)) else {
                return false;
            };
            if !slot["name"].is_string()
                || !slot["type"].is_string()
                || slot.get("slot") != Some(&json!(resolved.then_some(count)))
            {
                return false;
            }
            count += width;
        }
        self.float_slot_count == resolved.then_some(count)
            && self.sampler_count == resolved.then_some(self.samplers.len() as u64)
            && self.samplers.iter().enumerate().all(|(i, s)| {
                s["name"].is_string()
                    && s["type"].is_string()
                    && s.get("binding") == Some(&json!(resolved.then_some(i)))
            })
    }
}
