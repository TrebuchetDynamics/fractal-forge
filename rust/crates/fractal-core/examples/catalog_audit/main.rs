//! Offline developer audit. No live registry, rendering or Session changes.
mod inventory;
mod probes;
mod report;
#[cfg(test)]
mod tests;

use fractal_core::catalog_baseline::CatalogBaseline;
use std::{
    env, fs,
    io::Write,
    path::Path,
    process::{Command, ExitCode, Stdio},
    sync::Arc,
};

fn python() -> Command {
    let mut command = Command::new("/usr/bin/timeout");
    command.args(["60", "/usr/bin/python3", "-I"]);
    command
}

// Digest exactly the bytes written by the default CLI, including its final LF.
fn report_digest(report: &str) -> Result<String, String> {
    let mut child = python()
        .args([
            "-c",
            "import hashlib, sys; print(hashlib.sha256(sys.stdin.buffer.read()).hexdigest())",
        ])
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .spawn()
        .map_err(|e| e.to_string())?;
    let mut input = child.stdin.take().ok_or("missing digest pipe")?;
    let sent = writeln!(input, "{report}");
    drop(input);
    let output = child.wait_with_output().map_err(|e| e.to_string())?;
    if !output.status.success() {
        return Err(format!("report digest: {}", output.status));
    }
    sent.map_err(|e| e.to_string())?;
    Ok(String::from_utf8_lossy(&output.stdout).trim().to_owned())
}

fn run() -> Result<String, String> {
    let args: Vec<_> = env::args_os().skip(1).collect();
    let (directory, family_probes) = match args.as_slice() {
        [dir] => (dir, false),
        [dir, flag] if flag == "--family-probes" => (dir, true),
        _ => {
            return Err(
                "usage: catalog_audit <external-inventory-directory> [--family-probes]".into(),
            );
        }
    };
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
    let checked = python()
        .arg(root.join("scripts/migration/check_catalog_inputs.py"))
        .arg(directory)
        .output()
        .map_err(|e| format!("catalog preflight: {e}"))?;
    let repair = |error: &str| {
        format!(
            "{error}; regenerate all six files from this checkout in a fresh external directory"
        )
    };
    if !checked.status.success() {
        let error = String::from_utf8_lossy(&checked.stderr);
        return Err(match checked.status.code() {
            Some(124) => "catalog preflight timed out after 60 seconds".into(),
            Some(1) => repair(error.trim()),
            _ => format!("preflight {}: {}", checked.status, error.trim()),
        });
    }
    let live = inventory::Inventory::parse(&checked.stdout).map_err(|e| repair(&e))?;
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
    let frozen = Arc::new(frozen);
    let report = report::build(&live, Arc::clone(&frozen))?;
    let output = serde_json::to_string(&report).map_err(|e| e.to_string())?;
    if !family_probes {
        return Ok(output);
    }
    let probes =
        probes::build(&live, &frozen, &report, &report_digest(&output)?).map_err(|e| repair(&e))?;
    serde_json::to_string(&probes).map_err(|e| e.to_string())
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
