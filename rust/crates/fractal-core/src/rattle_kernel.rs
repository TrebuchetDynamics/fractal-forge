//! Crate root for the Rattle proof check only (`scripts/ci/rattle-check.sh`).
//!
//! `lib.rs` does not name this file, so cargo does not compile it. It lists
//! the modules that Rattle reads from this folder, the same files that cargo
//! compiles through `lib.rs`.

pub mod seeded_random;
pub mod view;
