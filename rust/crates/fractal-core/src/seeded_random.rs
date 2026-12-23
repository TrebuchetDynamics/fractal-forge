//! Seeded Dart VM 3.13.7 Random, not browser, secure or cross-version randomness.
//! Port of dart-sdk/lib/_internal/vm/lib/math_patch.dart, bound by the oracle.

use std::fmt;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct InvalidBound(pub i64);

impl fmt::Display for InvalidBound {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "next_int bound must be in 1..=2^32, got {}", self.0)
    }
}

impl std::error::Error for InvalidBound {}

#[derive(Debug, Clone)]
pub struct SeededRandom {
    state: u64,
}

impl SeededRandom {
    /// Signed VM seeds are mixed as wrapping 64-bit words with logical shifts.
    pub fn new(seed: i64) -> Self {
        let mut n = seed as u64;
        n = (!n).wrapping_add(n.wrapping_shl(21));
        n ^= n >> 24;
        n = n.wrapping_mul(265);
        n ^= n >> 14;
        n = n.wrapping_mul(21);
        n ^= n >> 28;
        n = n.wrapping_add(n.wrapping_shl(31));
        let mut random = Self {
            state: if n == 0 { 0x5a17 } else { n },
        };
        for _ in 0..4 {
            random.next_state();
        }
        random
    }

    fn next_state(&mut self) -> u64 {
        self.state = 0xffffda61_u64
            .wrapping_mul(self.state & 0xffffffff)
            .wrapping_add(self.state >> 32);
        self.state & 0xffffffff
    }

    /// Invalid bounds return before consuming state. Even bound 1 draws once.
    pub fn next_int(&mut self, max: i64) -> Result<i64, InvalidBound> {
        // The pattern exposes both bounds to Rattle for the remainder and addition.
        let 1..=0x1_0000_0000 = max else {
            return Err(InvalidBound(max));
        };
        let max = max as u64;
        if max.is_power_of_two() {
            return Ok((self.next_state() & (max - 1)) as i64);
        }
        loop {
            // Repeat next_state's mask so Rattle can bound the sum below.
            let rnd32 = self.next_state() & 0xffff_ffff;
            let result = rnd32 % max;
            // Deliberately >, not >=: this is the pinned VM rejection rule.
            if rnd32 - result + max <= 1_u64 << 32 {
                return Ok(result as i64);
            }
        }
    }

    pub fn next_double(&mut self) -> f64 {
        // Inline next_int's power-of-two masks so Rattle need not prove two expects.
        let high = self.next_state() & 0x3ff_ffff;
        let low = self.next_state() & 0x7ff_ffff;
        ((high as f64 * (1_u64 << 27) as f64) + low as f64) / (1_u64 << 53) as f64
    }

    pub fn next_bool(&mut self) -> bool {
        // Use next_int(2)'s low bit directly to avoid an expect Rattle cannot prove.
        self.next_state() & 1 == 0
    }
}
