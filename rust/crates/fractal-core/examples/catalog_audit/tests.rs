use super::{inventory::*, report};
use fractal_core::catalog_baseline::{ModuleId, ModulePresets, ParameterValue};
use serde_json::{Value, json};

fn id(name: &str) -> ModuleId {
    serde_json::from_value(json!(name)).unwrap()
}

// shared_julia_catalog.dart: Chebyshev's Classic copies the default ID,
// but changes both the palette and zoom. Role is NOT the isBuiltIn flag.
fn chebyshev() -> ModulePresets {
    let module = "f0166_chebyshev_julia";
    let default = json!({"id":format!("{module}-default"),"moduleId":module,
        "name":"Default","isBuiltIn":true,"thumbnailPath":null,
        "params":{"colorScheme":1,"juliaCReal":-2.0},
        "view":{"panX":0.0,"panY":0.0,"rotX":0.0,"rotY":0.0,"rotZ":0.0,"zoom":0.22}});
    let mut classic = default.clone();
    classic["order"] = json!(0);
    classic["name"] = json!("Classic");
    classic["params"]["colorScheme"] = json!(0);
    classic["view"]["zoom"] = json!(1.25);
    serde_json::from_value(json!({"module_id":module,"default":default,"built_in":[classic]}))
        .unwrap()
}

#[test]
fn roles_retain_the_original_id_values_and_position() {
    let record = chebyshev();
    let key = |role| PresetKey {
        module_id: record.module_id.clone(),
        role,
        position: 0,
        id: record.default.id.clone(),
    };
    let default = key(Role::Default);
    let classic = key(Role::BuiltIn);
    let presets = index_presets(record).unwrap();
    for (key, name, zoom, color) in [
        (default, "Default", "0.22", "1"),
        (classic, "Classic", "1.25", "0"),
    ] {
        let preset = &presets[&key];
        assert_eq!(preset.name, name);
        assert_eq!(preset.view.zoom.to_string(), zoom);
        assert_eq!(
            serde_json::to_string(&preset.params["colorScheme"]).unwrap(),
            color
        );
        assert_eq!(
            serde_json::to_string(&preset.params["juliaCReal"]).unwrap(),
            "-2.0"
        );
    }
}

#[test]
fn reject_wrong_module_role_order_or_duplicate_within_role() {
    let mut record = chebyshev();
    record.default.order = Some(None);
    assert!(index_presets(record).is_err());
    let mut record = chebyshev();
    record.built_in[0].module_id = id("julia");
    assert!(index_presets(record).is_err());
    for order in [None, Some(None), Some(Some(0)), Some(Some(1))] {
        let mut record = chebyshev();
        let mut conflict = record.built_in[0].clone();
        conflict.order = order;
        conflict.name = "Conflict".into();
        record.built_in.push(conflict);
        assert!(index_presets(record).is_err());
    }
}

#[test]
fn trajectory_nulls_are_invalid_in_both_roles() {
    let path = std::path::Path::new(env!("CARGO_MANIFEST_DIR"))
        .join("../../../migration/baseline/presets.json");
    let doc: Value = serde_json::from_slice(&std::fs::read(path).unwrap()).unwrap();
    let thomas = doc["payload"]["records"]
        .as_array()
        .unwrap()
        .iter()
        .find(|r| r["module_id"] == "thomas_attractor")
        .unwrap();
    for path in [
        "/default/view/trajectory/system",
        "/built_in/0/view/trajectory/seed/1",
        "/built_in/0/view/trajectory",
    ] {
        let mut record = thomas.clone();
        *record.pointer_mut(path).unwrap() = Value::Null;
        let error = index_presets(serde_json::from_value(record).unwrap()).unwrap_err();
        assert!(error.contains("thomas_attractor: invalid trajectory"));
    }
}

#[test]
fn no_default_asset_means_absent_gpu_not_a_fabricated_ceiling() {
    let raw = json!({"module_id":"tesseract","native_cpu":false,"curated_cpu":false,
        "gpu_ceiling_zoom":null,"precision_default_power":null,"precision_samples":[],
        "mathematics":{"algebra":"R","default_formula":"projection","family":"Fields","group_id":"tesseract","method":"rotation","qualification":"","relationship":"","view":"3D"}});
    let caps: Capabilities = serde_json::from_value(raw.clone()).unwrap();
    assert!(caps.validate_gpu("").is_ok());
    assert!(caps.validate_gpu("shader.frag").is_err());
    let mut missing = raw;
    missing
        .as_object_mut()
        .unwrap()
        .remove("precision_default_power");
    assert!(serde_json::from_value::<Capabilities>(missing).is_err());
}

// Project the checked envelopes rather than maintaining a parallel catalog.
// These structural tests exercise the model *after* the CLI custody check.
const EFFECT: &str = "shaders/runtime/ink_sparkle.frag";

fn projection() -> Value {
    use std::{fs, path::Path, sync::OnceLock};
    static SAMPLE: OnceLock<Value> = OnceLock::new();
    SAMPLE.get_or_init(|| {
        let root=Path::new(env!("CARGO_MANIFEST_DIR")).join("../../../migration/baseline");
        let ids=["f0166_chebyshev_julia","julia"];
        let alternate="shaders/escape_time_family/core/escape_time_perturb_gpu.frag";
        let mut docs=json!({});
        for kind in ["modules","presets","parameters","capabilities","shader-contracts"] {
            let mut doc:Value=serde_json::from_slice(&fs::read(root.join(format!("{kind}.json"))).unwrap()).unwrap();
            let records=doc["payload"]["records"].as_array_mut().unwrap();
            if kind=="shader-contracts"{
                records.retain(|r|r["asset"]==alternate || r["asset"]==EFFECT || r["module_ids"].as_array().unwrap().contains(&json!("julia")));
                for r in records {r["module_ids"].as_array_mut().unwrap().retain(|v|ids.contains(&v.as_str().unwrap()));}
            }else{
                let key=if kind=="modules"{"id"}else{"module_id"};
                records.retain(|r|ids.contains(&r[key].as_str().unwrap()));
            }
            docs[kind]=doc;
        }
        let mut rows=vec![];
        for (i,r) in docs["modules"]["payload"]["records"].as_array_mut().unwrap().iter_mut().enumerate(){
            let order=1-i;
            r["registry_order"]=json!(order);
            r["catalog"][0]["order"]=json!(order);
            rows.push(json!({"id":r["id"],"registry_order":order,"catalog":r["catalog"],"shader_asset":r["shader_asset"],
                "diagnostic":false,"non_fractal":false,"production_fractal":true,"performance":false,"public":true,
                "explore":true,"alias":null,"hidden_reason":null,"shader_users":ids,
                "renderer":{"kind":"shader","source":r["shader_asset"]},"algorithm":{"kind":"frag","source":r["shader_asset"]}}));
        }
        let mut routes=std::collections::BTreeMap::new();
        for r in docs["capabilities"]["payload"]["records"].as_array().unwrap(){
            for s in r["precision_samples"].as_array().unwrap(){*routes.entry(s["path"].as_str().unwrap()).or_insert(0)+=1;}
        }
        let provenance=&docs["modules"]["provenance"];
        let coverage=json!({"schema":1,"files_sha256":{},"sources":provenance["sources"],
            "source_set_sha256":provenance["source_set_sha256"],"rows":rows,"auxiliary_assets":[alternate, EFFECT],
            "precision_routes":routes,"renamed_ids":{},"m0":{"count":2,"added":[],"removed":[]}});
        docs["coverage"]=coverage;
        docs["coverage_sha256"]=json!("projection");
        docs
    }).clone()
}

#[test]
fn shared_declarations_do_not_share_admission_or_qualify_a_port() {
    use fractal_core::catalog_baseline::CatalogBaseline;
    let doc = projection();
    let frozen = CatalogBaseline::from_jsons(
        &doc["modules"].to_string(),
        &doc["parameters"].to_string(),
        &doc["presets"].to_string(),
        &doc["capabilities"].to_string(),
    )
    .unwrap();
    let live = Inventory::parse(&serde_json::to_vec(&doc).unwrap()).unwrap();
    let audit = report::build(&live, std::sync::Arc::new(frozen)).unwrap();
    assert_eq!(
        audit["catalog_order"],
        json!(["core.julia", "core.f0166_chebyshev_julia"])
    );
    assert_eq!(audit["scopes"]["session_admitted"]["ids"], json!(["julia"]));
    assert_eq!(
        audit["scopes"]["session_unsupported"]["ids"],
        json!(["f0166_chebyshev_julia"])
    );
    assert_eq!(audit["scopes"]["julia"]["count"], 2);
    assert_eq!(audit["scopes"]["qualified_ports"]["count"], 0);
    assert_eq!(audit["rows"][0]["comparison"]["result"], "untested");
    assert_eq!(
        audit["rows"][1]["bindings"]["dart_setter_abi"],
        "unresolved"
    );
    assert_eq!(audit["inventory_complete"], true);
    assert_eq!(audit["migration_complete"], false);
}

#[test]
fn named_failures_for_broken_joins_nulls_and_associations() {
    for (path, value, expected) in [
        (
            "/parameters/payload/records/0/module_id",
            json!("ghost"),
            "ghost",
        ),
        (
            "/modules/payload/records/0/id",
            json!("julia"),
            "duplicate modules: julia",
        ),
        (
            "/coverage/rows/0/renderer",
            Value::Null,
            "f0166_chebyshev_julia",
        ),
        (
            "/coverage/rows/1/renderer/source",
            json!("missing.frag"),
            "julia",
        ),
        (
            "/coverage/rows/1/shader_users",
            json!(["julia"]),
            "shader_users",
        ),
        ("/coverage/rows/1/catalog/0/order", json!(7), "julia"),
        (
            "/coverage/rows/1/algorithm",
            json!({"kind":"dart","source":"lib/core/modules/module_registry.dart"}),
            "julia",
        ),
        (
            "/capabilities/payload/records/1/precision_samples/0/zoom",
            json!(100000.0),
            "julia",
        ),
        (
            "/shader-contracts/payload/records/0/dart_setter_abi/reason",
            Value::Null,
            "shader-contracts",
        ),
        (
            "/shader-contracts/payload/family_float_slots",
            Value::Null,
            "family_float_slots",
        ),
        (
            "/capabilities/payload/records/1/precision_default_power",
            Value::Null,
            "julia",
        ),
        (
            "/shader-contracts/payload/records/0/module_ids",
            json!(["ghost"]),
            "shader-contracts",
        ),
    ] {
        let mut doc = projection();
        *doc.pointer_mut(path).unwrap() = value;
        let error = Inventory::parse(&serde_json::to_vec(&doc).unwrap())
            .err()
            .unwrap();
        assert!(error.contains(expected), "{path}: {error}");
    }
}

#[test]
fn unused_contract_is_not_necessarily_a_precision_alternate() {
    let mut doc = projection();
    // This is a real auxiliary shader, but not the perturbation module's asset.
    let sample = &mut doc["capabilities"]["payload"]["records"][1]["precision_samples"][2];
    assert_eq!(sample["path"], "gpuPerturbation");
    sample["shader_asset"] = json!(EFFECT);
    let error = Inventory::parse(&serde_json::to_vec(&doc).unwrap())
        .err()
        .unwrap();
    assert!(
        error.contains("invalid precision asset") && error.contains(EFFECT),
        "{error}"
    );
}

#[test]
fn exact_text_and_number_tokens_are_not_normalized() {
    let text: ParameterValue = serde_json::from_str(r#""9007199254740993123456789""#).unwrap();
    assert_eq!(
        text,
        ParameterValue::Text("9007199254740993123456789".into())
    );
    for token in ["1.2300e+30", "9007199254740993123456789", "-0.0"] {
        let v: Value = serde_json::from_str(token).unwrap();
        let number: ParameterValue = serde_json::from_value(v).unwrap();
        assert_eq!(serde_json::to_string(&number).unwrap(), token);
    }
}

#[test]
fn preflight_rejects_missing_stale_and_rehashed_replacements() {
    use std::{fs, path::Path};
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
    let dir = std::env::temp_dir().join(format!("catalog-audit-{}", std::process::id()));
    fs::create_dir(&dir).unwrap();
    let reject = |message: &str| {
        let result = super::python()
            .arg(root.join("scripts/migration/check_catalog_inputs.py"))
            .arg(&dir)
            .output()
            .unwrap();
        let error = String::from_utf8_lossy(&result.stderr);
        assert!(
            !result.status.success() && result.stdout.is_empty() && error.contains(message),
            "{error}"
        );
    };
    let fixture: Vec<Value> = serde_json::from_slice(
        &fs::read(root.join("test/fixtures/animation_capability_inventory.json")).unwrap(),
    )
    .unwrap();
    let pairs: Vec<_> = fixture
        .iter()
        .map(|r| json!({"id":r["id"],"shader_asset":r["shaderAsset"]}))
        .collect();
    let coverage = dir.join("coverage.json");
    fs::write(&coverage, r#"{"files_sha256":{}}"#).unwrap();
    reject("missing file: modules.json");
    let modules = dir.join("modules.json");
    fs::write(&modules, "{}").unwrap();
    reject("modules.json: SHA-256 mismatch");
    for file in ["presets", "parameters", "shader-contracts", "capabilities"] {
        fs::write(dir.join(format!("{file}.json")), "{}").unwrap();
    }
    for (field, value) in [("id", "invented_id"), ("shader_asset", "wrong.frag")] {
        let mut changed = pairs.clone();
        changed.iter_mut().find(|p| p["id"] == "epicycles").unwrap()[field] = json!(value);
        fs::write(
            &modules,
            json!({"schema":1,"kind":"modules","payload":{"records":changed}}).to_string(),
        )
        .unwrap();
        let output = super::python()
            .current_dir(&dir)
            .args([
                "-c",
                r#"
import hashlib, json, pathlib
print(json.dumps({p.name: hashlib.sha256(p.read_bytes()).hexdigest()
                  for p in pathlib.Path().glob('*.json') if p.name != 'coverage.json'}))
"#,
            ])
            .output()
            .unwrap();
        assert!(output.status.success());
        let hashes: Value = serde_json::from_slice(&output.stdout).unwrap();
        fs::write(
            &coverage,
            json!({"files_sha256":hashes,"rows":changed}).to_string(),
        )
        .unwrap();
        reject("reviewed fixture");
    }
    fs::remove_dir_all(dir).unwrap();
}
