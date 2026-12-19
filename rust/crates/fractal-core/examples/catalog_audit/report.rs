//! Schema 1 distinguishes source observations, diagnostic probes, proposed
//! comparisons and (absent) runtime qualification. None implies the next.
use crate::inventory::{Algorithm, Inventory};
use fractal_core::{
    catalog_baseline::{CatalogBaseline, ModuleId},
    session::{Session, SessionError},
};
use serde_json::{Value, json};
use std::{
    collections::{BTreeMap, BTreeSet},
    sync::Arc,
};

fn admission(
    frozen: &Arc<CatalogBaseline>,
    id: &str,
    retained: bool,
) -> Result<&'static str, String> {
    if !retained {
        return Ok("unprobed");
    }
    match Session::new(Arc::clone(frozen), 1, id) {
        Ok(_) => Ok("admitted"),
        Err(SessionError::UnsupportedModule(_)) => Ok("unsupported_module"),
        Err(error) => Err(format!("{id}: Session::new: {error}")),
    }
}

fn group(ids: &[&ModuleId]) -> Value {
    json!({"count":ids.len(),"ids":ids})
}

pub fn build(live: &Inventory, frozen: Arc<CatalogBaseline>) -> Result<Value, String> {
    let original: BTreeSet<_> = frozen
        .modules()
        .payload
        .records
        .iter()
        .map(|m| &m.id)
        .collect();
    let current: BTreeSet<_> = live.entries.keys().collect();
    let added: Vec<_> = current.difference(&original).copied().collect();
    let removed: Vec<_> = original.difference(&current).copied().collect();
    let coverage = &live.coverage;
    if coverage.m0 != json!({"count":original.len(),"added":added,"removed":removed}) {
        return Err("coverage.json: m0 does not match frozen modules".into());
    }
    let mut scopes = BTreeMap::<&str, Vec<&ModuleId>>::new();
    let mut assets = BTreeMap::new();
    let mut alternates: BTreeMap<&str, Vec<&ModuleId>> = BTreeMap::new();
    let mut custom: BTreeMap<&str, Vec<&ModuleId>> = BTreeMap::new();
    let mut rows = vec![];
    let mut catalog = BTreeMap::new();
    let mut registry = BTreeMap::new();
    for (asset, contract) in &live.contracts {
        if !contract.module_ids.is_empty() {
            assets.insert(
                asset,
                json!({"count":contract.module_ids.len(),"ids":contract.module_ids,
                "declarations":contract.status,"dart_setter_abi":contract.dart_setter_abi}),
            );
        }
    }
    // Membership is only a comparison proposal, never a shared result.
    let pilot_asset = |anchor: &str| {
        live.entries
            .iter()
            .find(|(id, _)| id.as_str() == anchor)
            .map(|(_, e)| e.definition.shader_asset.as_str())
            .filter(|s| !s.is_empty())
    };
    let julia = pilot_asset("julia");
    let cellular = pilot_asset("maze_ca");
    for (id, entry) in &live.entries {
        let d = &entry.definition;
        let e = &entry.evidence;
        let asset = d.shader_asset.as_str();
        let retained = original.contains(id);
        let session = admission(&frozen, id.as_str(), retained)?;
        let route = &e.renderer;
        let owner = match &e.algorithm {
            Algorithm::Rust { .. } => "rust",
            Algorithm::Dart { .. } => "dart",
            Algorithm::Shader { .. } => "shader",
            Algorithm::Unknown { .. } => "unknown",
        };
        let pilot = if Some(asset) == julia {
            "julia"
        } else if Some(asset) == cellular {
            "cellular_bs"
        } else {
            "outside_pilot"
        };
        let candidate = match (pilot, route.kind.as_str()) {
            _ if e.alias.is_some() => "saved_alias",
            ("julia", _) => "julia",
            ("cellular_bs", _) => "cellular_bs",
            (_, "shader") => "unknown",
            (_, specialized) => specialized,
        };
        let mut missing = vec!["per_platform_render_parity", "rollback"];
        if owner != "rust" {
            missing.push("rust_algorithm_parity");
        }
        if !retained {
            missing.push("retained_session_probe");
        } else if session != "admitted" {
            missing.push("direct_session_admission");
        }
        if !asset.is_empty() {
            missing.push("setter_binding_comparison");
        }
        if route.kind != "shader" {
            custom.entry(&route.source).or_default().push(id);
            missing.push("specialized_route_parity");
        }
        let alternate: BTreeSet<_> = entry
            .capabilities
            .precision_samples
            .iter()
            .filter_map(|s| s.shader_asset.as_deref())
            .filter(|s| *s != asset)
            .collect();
        for path in &alternate {
            alternates.entry(path).or_default().push(id);
        }
        if !alternate.is_empty() {
            missing.push("precision_alternate_parity");
        }
        for item in &d.catalog {
            catalog.insert(item.order, &item.id);
        }
        if let Some(order) = d.registry_order {
            registry.insert(order, id);
        }
        for (scope, member) in [
            ("all", true),
            ("registered", d.registry_order.is_some()),
            ("diagnostic", d.diagnostic),
            ("non_fractal", e.non_fractal),
            ("performance", e.performance),
            ("production_fractal", e.production_fractal),
            ("explore", e.explore),
            ("public", e.public),
            ("hidden", !e.explore),
            ("saved_alias", e.alias.is_some()),
            ("retained", retained),
            ("added", !retained),
            ("shaderless", asset.is_empty()),
            ("shared_asset", e.shader_users.len() > 1),
            ("singleton_asset", e.shader_users.len() == 1),
            ("custom", route.kind != "shader"),
            ("rust_algorithm", owner == "rust"),
            ("session_admitted", session == "admitted"),
            ("session_unsupported", session == "unsupported_module"),
            ("session_unprobed", session == "unprobed"),
            ("julia", pilot == "julia"),
            ("cellular_bs", pilot == "cellular_bs"),
            ("outside_pilot", pilot == "outside_pilot"),
            ("qualified_ports", false),
        ] {
            let ids = scopes.entry(scope).or_default();
            if member {
                ids.push(id);
            }
        }
        let defaults: BTreeMap<_, _> = entry
            .parameters
            .iter()
            .map(|p| (&p.id, &p.default))
            .collect();
        let presets: Vec<_> = entry
            .presets
            .iter()
            .map(|(key, preset)| json!({"key":key,"preset":preset}))
            .collect();
        let bindings = match live.contracts.get(asset) {
            Some(contract) => json!({
                "observed": contract.status, "dart_setter_abi": contract.dart_setter_abi["status"],
                "setter_comparison": "untested"
            }),
            None => json!({"observed": "no_shader", "setter_comparison": "not_applicable"}),
        };
        let mut row = json!({
            "id":id, "definition_present":true, "origin":if retained {"original"}else{"added"},
            "data_owner":"dart_catalog", "algorithm_owner":owner, "diagnostic_session":session,
            "parameter_defaults":defaults, "presets":presets, "capabilities":entry.capabilities,
            "precision_alternate_assets":alternate, "bindings":bindings,
            "candidate_family":entry.capabilities.mathematics.family, "candidate_kernel_or_route":candidate,
            "unknown_reason":(candidate=="unknown").then_some("Asset and family alone do not establish kernel equivalence"),
            "comparison":{"group":pilot,"result":if pilot=="outside_pilot"{"not_applicable"}else{"untested"}},
            "qualification_stage":"M0_inventory", "missing_proof":missing,
            "platform_parity":{"linux":"untested","windows":"untested","macos":"untested",
                "web":"untested","android":"untested","ios":"untested"}
        });
        for fields in [json!(d), json!(e)] {
            if let Value::Object(fields) = fields {
                row.as_object_mut()
                    .ok_or("invalid report row")?
                    .extend(fields);
            }
        }
        rows.push(row);
    }
    scopes.insert("removed", removed);
    let scopes: BTreeMap<_, _> = scopes.iter().map(|(s, ids)| (s, group(ids))).collect();
    let grouped = |map: BTreeMap<&str, Vec<&ModuleId>>| {
        map.into_iter()
            .map(|(path, ids)| (path.to_owned(), group(&ids)))
            .collect::<BTreeMap<_, _>>()
    };
    Ok(
        json!({"schema":1,"inventory_complete":true,"migration_complete":false,
        "coverage_sha256":live.coverage_sha256,"files_sha256":coverage.files_sha256,
        "source_set_sha256":coverage.source_set_sha256,"m0":coverage.m0,"renamed_ids":coverage.renamed_ids,
        "registry_order":registry.into_values().collect::<Vec<_>>(),"catalog_order":catalog.into_values().collect::<Vec<_>>(),
        "scopes":scopes,"default_asset_count":assets.len(),
        "shared_asset_count":live.contracts.values().filter(|c|c.module_ids.len()>1).count(),
        "default_assets":assets,"auxiliary_assets":coverage.auxiliary_assets,
        "precision_routes":coverage.precision_routes,"precision_alternate_assets":grouped(alternates),
        "custom_paths":grouped(custom),"rows":rows}),
    )
}
