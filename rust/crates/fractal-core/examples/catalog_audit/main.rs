//! Offline developer audit. No live registry, rendering or Session changes.
mod inventory;
mod report;
#[cfg(test)]
mod tests;

use fractal_core::catalog_baseline::CatalogBaseline;
use std::{
    env, fs,
    path::Path,
    process::{Command, ExitCode},
    sync::Arc,
};

fn run() -> Result<String, String> {
    let args: Vec<_> = env::args_os().skip(1).collect();
    let [directory] = args.as_slice() else {
        return Err("usage: catalog_audit <external-inventory-directory>".into());
    };
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
    let checked = Command::new("/usr/bin/python3")
        .arg("-I")
        .arg(root.join("scripts/migration/check_catalog_inputs.py"))
        .arg(directory)
        .output()
        .map_err(|e| format!("catalog preflight: {e}"))?;
    if !checked.status.success() {
        return Err(String::from_utf8_lossy(&checked.stderr).trim().to_owned());
    }
    let live = inventory::Inventory::parse(&checked.stdout)?;
    let read = |name: &str| {
        fs::read_to_string(root.join(format!("migration/baseline/{name}.json")))
            .map_err(|e| format!("frozen {name}: {e}"))
    };
    let frozen = CatalogBaseline::from_jsons(
        &read("modules")?,
        &read("parameters")?,
        &read("presets")?,
        &read("capabilities")?,
    )
    .map_err(|e| format!("frozen catalog: {e}"))?;
    let report = report::build(&live, Arc::new(frozen))?;
    serde_json::to_string(&report).map_err(|e| e.to_string())
}

fn main() -> ExitCode {
    match run() {
        Ok(json) => {
            println!("{json}");
            ExitCode::SUCCESS
        }
        Err(error) => {
            eprintln!("catalog_audit: {error}");
            ExitCode::FAILURE
        }
    }
}
