//! One publication for ordered raw input, including hidden recognizer state.
use super::*;
use crate::physical_events::{
    Interaction, KeyDisposition, PhysicalContext, PhysicalEvent, PhysicalInput, PhysicalOutput,
    PhysicalUpdate,
};

/// Shell-reported key routing for one physical transaction.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct PhysicalRouting {
    /// Enable ordinary viewer shortcuts (Explore); disable them in Walk mode.
    pub viewer_keys_enabled: bool,
}

#[derive(Debug, Clone, PartialEq)]
pub struct PhysicalTransaction {
    pub snapshot: Snapshot,
    pub output: PhysicalOutput,
}

/// Detached logical results only; recovering a reply never reissues camera updates.
#[derive(Debug)]
pub struct PhysicalSubmission {
    pub recovered: bool,
    pub snapshot: Snapshot,
    pub generation: u64,
    pub interactions: Vec<Interaction>,
    pub keys: Vec<KeyDisposition>,
}

#[derive(Debug)]
pub(super) struct PhysicalReceipt {
    base: u64,
    revision: u64,
    viewport_bits: Option<[u64; 2]>,
    routing: PhysicalRouting,
    events: Vec<PhysicalEvent>,
    generation: u64,
    interactions: Vec<Interaction>,
    keys: Vec<KeyDisposition>,
}

// Consumed events can carry NaNs. Ordinary float equality would also merge ±0.
fn same_event(a: &PhysicalEvent, b: &PhysicalEvent) -> bool {
    use PhysicalInput::{Pointer, Wheel};
    if a.sequence != b.sequence || a.source_us != b.source_us || a.consumed != b.consumed {
        return false;
    }
    match (&a.input, &b.input) {
        (
            Pointer {
                id,
                local,
                phase,
                kind,
                buttons,
            },
            Pointer {
                id: other_id,
                local: other_local,
                phase: other_phase,
                kind: other_kind,
                buttons: other_buttons,
            },
        ) => {
            id == other_id
                && phase == other_phase
                && kind == other_kind
                && buttons == other_buttons
                && local.map(f64::to_bits) == other_local.map(f64::to_bits)
        }
        (
            Wheel { local, dy },
            Wheel {
                local: other_local,
                dy: other_dy,
            },
        ) => {
            local.map(f64::to_bits) == other_local.map(f64::to_bits)
                && dy.to_bits() == other_dy.to_bits()
        }
        _ => a.input == b.input,
    }
}

impl Session {
    pub fn physical_generation(&self) -> u64 {
        self.physical.generation()
    }

    /// Publish at the current base or recover the last exact, still-current reply.
    /// Only this operation bounds batches to 64 events; an empty read keeps the receipt.
    pub fn submit_physical(
        &mut self,
        session_id: u64,
        expected_revision: u64,
        viewport: Option<[f64; 2]>,
        routing: PhysicalRouting,
        events: &[PhysicalEvent],
    ) -> Result<PhysicalSubmission, SessionError> {
        if session_id != self.state.session_id {
            return Err(SessionError::WrongSession);
        }
        let viewport_bits = viewport.map(|v| v.map(f64::to_bits));
        if expected_revision != self.state.revision {
            let receipt = self
                .physical_receipt
                .as_ref()
                .filter(|r| {
                    r.base == expected_revision
                        && r.revision == self.state.revision
                        && r.viewport_bits == viewport_bits
                        && r.routing == routing
                        && r.events.len() == events.len()
                        && r.events.iter().zip(events).all(|(a, b)| same_event(a, b))
                })
                .ok_or(SessionError::StaleRevision)?;
            return Ok(PhysicalSubmission {
                recovered: true,
                snapshot: self.snapshot(),
                generation: receipt.generation,
                interactions: receipt.interactions.clone(),
                keys: receipt.keys.clone(),
            });
        }
        if events.len() > 64 {
            return Err(SessionError::PhysicalBatchTooLarge);
        }
        let result =
            self.apply_physical_routed(session_id, expected_revision, viewport, routing, events)?;
        let generation = self.physical_generation();
        if !events.is_empty() {
            self.physical_receipt = Some(PhysicalReceipt {
                base: expected_revision,
                revision: result.snapshot.revision(),
                viewport_bits,
                routing,
                events: events.to_vec(),
                generation,
                interactions: result.output.interactions.clone(),
                keys: result.output.keys.clone(),
            });
        }
        Ok(PhysicalSubmission {
            recovered: false,
            snapshot: result.snapshot,
            generation,
            interactions: result.output.interactions,
            keys: result.output.keys,
        })
    }

    /// Apply physical input with ordinary viewer shortcuts enabled.
    pub fn apply_physical(
        &mut self,
        session_id: u64,
        expected_revision: u64,
        viewport: Option<[f64; 2]>,
        events: &[PhysicalEvent],
    ) -> Result<PhysicalTransaction, SessionError> {
        self.apply_physical_routed(
            session_id,
            expected_revision,
            viewport,
            PhysicalRouting {
                viewer_keys_enabled: true,
            },
            events,
        )
    }

    /// Apply physical input using the shell's current viewer-key routing.
    pub fn apply_physical_routed(
        &mut self,
        session_id: u64,
        expected_revision: u64,
        viewport: Option<[f64; 2]>,
        routing: PhysicalRouting,
        events: &[PhysicalEvent],
    ) -> Result<PhysicalTransaction, SessionError> {
        self.check_owner(session_id, expected_revision)?;
        if events.is_empty() {
            return Ok(PhysicalTransaction {
                snapshot: self.snapshot(),
                output: PhysicalOutput::default(),
            });
        }
        let revision = expected_revision
            .checked_add(1)
            .ok_or(SessionError::RevisionOverflow)?;
        let mut candidate = self.state.clone();
        let mut physical = self.physical.clone();
        let mut output = PhysicalOutput::default();
        for event in events {
            let data = module_data(&self.catalog, &candidate.module_id)?;
            let context = PhysicalContext {
                viewer_keys_enabled: routing.viewer_keys_enabled,
                dimension: &data.module.dimension,
                horizontal_orbit_sign: data
                    .module
                    .horizontal_orbit_sign
                    .as_f64()
                    .filter(|sign| sign.is_finite())
                    .ok_or_else(|| SessionError::InvalidCatalog(candidate.module_id.clone()))?,
                rotation_locked: candidate.effects.rotation_locked,
                viewport,
                view: ViewInput {
                    zoom: candidate.view.zoom(),
                    pan: candidate.view.pan(),
                    rotation: candidate.view.rotation(),
                },
            };
            let next = physical
                .reduce(&context, event)
                .map_err(SessionError::Physical)?;
            for update in &next.updates {
                let command = match update {
                    PhysicalUpdate::View { camera, adaptive } => Command::View {
                        camera: CameraInput {
                            trajectory: candidate.trajectory,
                            ..(*camera).into()
                        },
                        adaptive: *adaptive,
                    },
                    PhysicalUpdate::Pan(pan) => Command::Pan(*pan),
                    PhysicalUpdate::Zoom(zoom) => Command::Zoom(*zoom),
                    PhysicalUpdate::Reset => Command::ResetView,
                };
                let before = candidate.clone();
                apply_command(&self.catalog, &mut candidate, &command)?;
                trajectory_jobs::invalidate_changed(&before, &mut candidate, revision);
            }
            output.updates.extend(next.updates);
            output.interactions.extend(next.interactions);
            output.keys.extend(next.keys);
        }
        candidate.reserve_terminals(revision)?;
        candidate.revision = revision;
        self.physical = physical;
        self.publish_candidate(candidate);
        Ok(PhysicalTransaction {
            snapshot: self.snapshot(),
            output,
        })
    }
}
