//! Prints seeded draws and view checks, for a byte comparison with a rustc build of the same sources.

use fractal_core::seeded_random::SeededRandom;
use fractal_core::view::ViewState;

fn main() {
    for seed in [0_i64, 1, 42, -1, i64::MIN, i64::MAX, 20261222] {
        let mut random = SeededRandom::new(seed);
        let a = random.next_int(100).unwrap();
        let b = random.next_int(1_i64 << 32).unwrap();
        let c = random.next_int(1_000_003).unwrap();
        let d = random.next_double().to_bits();
        let e = random.next_bool();
        println!("{seed} {a} {b} {c} {d} {e}");
    }
    let mut random = SeededRandom::new(7);
    println!(
        "{:?} {:?}",
        random.next_int(0),
        random.next_int((1_i64 << 32) + 1)
    );
    let mut view = ViewState::default();
    println!("{}", view.is_finite());
    view.zoom = f64::NAN;
    println!("{}", view.is_finite());
}
