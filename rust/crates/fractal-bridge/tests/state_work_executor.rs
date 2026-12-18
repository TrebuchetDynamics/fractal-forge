//! Deterministic public admission seam; no FRB runtime or extra worker pool.
use fractal_bridge::api::*;
use fractal_core::{
    catalog_baseline::{CatalogBaseline, ParameterValue},
    normalization::RawScalar,
    number_wall_prime::NumberWallPrimeStatus,
    session::{Command, RequestGuard, RequestProgress, RequestToken, Session, Snapshot},
};
use std::sync::{Arc, Mutex};

const MODULES: &str = include_str!("../../../../migration/baseline/modules.json");
const PARAMETERS: &str = include_str!("../../../../migration/baseline/parameters.json");
const PRESETS: &str = include_str!("../../../../migration/baseline/presets.json");
const CAPABILITIES: &str = include_str!("../../../../migration/baseline/capabilities.json");

type Pump = Box<dyn FnOnce() + Send>;
fn session(module: &str) -> StateSession {
    StateSession::new(
        MODULES.into(),
        PARAMETERS.into(),
        PRESETS.into(),
        CAPABILITIES.into(),
        module.into(),
    )
    .unwrap()
}
fn submit(service: &StateWorkService, session: &StateSession) -> Result<StateWorkTicket, String> {
    let s = session.snapshot().unwrap();
    service.submit_trajectory(session, s.session_id(), s.revision())
}
fn counted() -> (StateWorkService, Arc<Mutex<Vec<Pump>>>) {
    let pumps = Arc::new(Mutex::new(Vec::new()));
    let sink = pumps.clone();
    (
        StateWorkService::with_submitter(move |pump| sink.lock().unwrap().push(pump)),
        pumps,
    )
}
fn run(pumps: &Mutex<Vec<Pump>>) {
    let pump = pumps.lock().unwrap().pop().unwrap();
    pump();
}

#[test]
fn capacity_is_reserved_before_one_submission_and_replacement_is_atomic() {
    let (service, pumps) = counted();
    let sessions: Vec<_> = (0..9).map(|_| session("thomas_attractor")).collect();
    let mut tickets: Vec<_> = sessions[..8]
        .iter()
        .map(|s| submit(&service, s).unwrap())
        .collect();
    assert_eq!(
        submit(&service, &sessions[8]).err().as_deref(),
        Some("Busy")
    );
    assert_eq!(pumps.lock().unwrap().len(), 1);
    assert!(
        tickets
            .iter()
            .all(|t| t.status().phase == StateWorkPhase::Queued)
    );
    assert_eq!(sessions[0].snapshot().unwrap().revision(), 0);
    let s = sessions[0].snapshot().unwrap();
    let replacement = service
        .replace_trajectory(&sessions[0], s.session_id(), s.revision(), &tickets[0])
        .unwrap();
    assert_eq!(tickets[0].status().phase, StateWorkPhase::Cancelled);
    tickets[0] = replacement;
    run(&pumps);
    assert!(
        tickets
            .iter()
            .all(|t| t.status().phase == StateWorkPhase::Finished)
    );
    assert!(
        tickets[0]
            .status()
            .snapshot
            .unwrap()
            .trajectory_frame()
            .is_some()
    );
    assert!(pumps.lock().unwrap().is_empty());
    let next = submit(&service, &sessions[8]).unwrap();
    assert_eq!(pumps.lock().unwrap().len(), 1);
    next.cancel();
    run(&pumps);
}

#[test]
fn concurrent_admission_and_empty_exit_never_lose_a_wake() {
    let (service, pumps) = counted();
    for _ in 0..16 {
        let a = session("thomas_attractor");
        let b = session("thomas_attractor");
        let first = submit(&service, &a).unwrap();
        let (second, replacement) = std::thread::scope(|scope| {
            let pump = pumps.lock().unwrap().pop().unwrap();
            scope.spawn(pump);
            let replacement =
                service.replace_trajectory(&a, a.snapshot().unwrap().session_id(), 0, &first);
            let replacement = match replacement {
                Ok(ticket) => Some(ticket),
                Err(error) => {
                    assert_eq!(error, "Stale ticket");
                    None
                }
            };
            (submit(&service, &b).unwrap(), replacement)
        });
        while !pumps.lock().unwrap().is_empty() {
            run(&pumps);
        }
        assert!(matches!(
            first.status().phase,
            StateWorkPhase::Finished | StateWorkPhase::Cancelled
        ));
        if let Some(replacement) = replacement {
            // Revision zero can have become stale while the first begin was running.
            assert!(matches!(
                replacement.status().phase,
                StateWorkPhase::Finished | StateWorkPhase::Failed
            ));
        }
        assert_eq!(second.status().phase, StateWorkPhase::Finished);
    }
}

#[test]
fn cancellation_close_drop_and_stale_jobs_release_capacity_without_late_publication() {
    let (service, pumps) = counted();
    let s = session("thomas_attractor");
    let dropped = submit(&service, &s).unwrap();
    drop(dropped);
    let cancelled = submit(&service, &s).unwrap();
    cancelled.cancel();
    let stale = submit(&service, &s).unwrap();
    let before = s.snapshot().unwrap();
    s.apply_batch(
        before.session_id(),
        before.revision(),
        vec![StateCommand::zoom(2.0)],
    )
    .unwrap();
    run(&pumps);
    assert_eq!(stale.status().phase, StateWorkPhase::Failed);
    assert!(s.snapshot().unwrap().trajectory_frame().is_none());
    let closed = submit(&service, &s).unwrap();
    s.shutdown().unwrap();
    assert_eq!(
        service
            .submit_trajectory(&s, before.session_id(), 0)
            .err()
            .as_deref(),
        Some("Rust state session is closed")
    );
    assert_eq!(closed.status().phase, StateWorkPhase::Cancelled);
    run(&pumps);
    let gone = session("thomas_attractor");
    let ticket = submit(&service, &gone).unwrap();
    drop(gone);
    assert_eq!(ticket.status().phase, StateWorkPhase::Cancelled);
    run(&pumps);
    let fresh = session("thomas_attractor");
    let last = submit(&service, &fresh).unwrap();
    run(&pumps);
    assert_eq!(last.status().phase, StateWorkPhase::Finished);
}

#[test]
fn seeded_wall_is_inert_until_pumped_and_needs_a_committed_frame() {
    let (service, pumps) = counted();
    let wall = session("number_wall");
    let id = wall.snapshot().unwrap().session_id();
    let ticket = service
        .submit_number_wall(
            &wall,
            id,
            0,
            StateCommand::randomize_number_wall(-1),
            100_000,
        )
        .unwrap();
    assert_eq!(pumps.lock().unwrap().len(), 1);
    assert_eq!(ticket.status().phase, StateWorkPhase::Queued);
    assert!(ticket.status().snapshot.is_none());
    assert_eq!(wall.snapshot().unwrap().revision(), 0);
    run(&pumps);
    let status = ticket.status();
    assert_eq!(status.phase, StateWorkPhase::Finished);
    assert_eq!(status.wall_status, None);
    let snapshot = status.snapshot.unwrap();
    assert_eq!(snapshot.revision(), 0);
    assert!(snapshot.number_wall_frame().is_none());
    assert!(!snapshot.can_undo_number_wall_randomization());
}

fn verified(ticket: &StateWorkTicket) -> StateSnapshot {
    let status = ticket.status();
    assert_eq!(status.phase, StateWorkPhase::Finished, "{:?}", status.error);
    assert_eq!(
        status.wall_status,
        Some(StateNumberWallStatus::VerifiedPrime)
    );
    let snapshot = status.snapshot.unwrap();
    assert_eq!(snapshot.number_wall_status(), status.wall_status);
    assert!(!snapshot.number_wall_pending());
    snapshot
}

// randomization.json's two initial walls differ only in randomizeModulus.
fn committed_wall(
    service: &StateWorkService,
    pumps: &Mutex<Vec<Pump>>,
    pick: bool,
) -> StateSession {
    let wall = session("number_wall");
    let id = wall.snapshot().unwrap().session_id();
    let number = |n: i64| StateValue::from_number(n.to_string()).unwrap();
    let command = StateCommand::select_module(
        "number_wall".into(),
        false,
        [
            ("prime".into(), StateValue::from_text("97".into())),
            ("rows".into(), number(4)),
            ("columns".into(), number(16)),
            ("columnStart".into(), number(3)),
            ("randomizeModulus".into(), StateValue::from_boolean(pick)),
        ]
        .into(),
    );
    let ticket = service
        .submit_number_wall(&wall, id, 0, command, 100_000)
        .unwrap();
    run(pumps);
    assert!(!verified(&ticket).can_undo_number_wall_randomization());
    wall
}

fn finish_core(core: &mut Session, token: RequestToken) {
    for _ in 0..1000 {
        let before = core.snapshot();
        if let RequestProgress::Finished(status) = core
            .advance_number_wall(before.session_id(), before.revision(), token, 256)
            .unwrap()
        {
            assert_eq!(status, NumberWallPrimeStatus::VerifiedPrime);
            return;
        }
    }
    panic!("wall did not finish");
}

fn assert_wall(actual: &StateSnapshot, expected: &Snapshot) {
    assert_eq!(actual.revision(), expected.revision());
    assert_eq!(
        actual.can_undo_number_wall_randomization(),
        expected.can_undo_number_wall_randomization()
    );
    let frame = actual.number_wall_frame().unwrap();
    let grid = expected.number_wall_frame().unwrap().grid();
    assert_eq!(frame.modulus(), grid.modulus());
    assert_eq!(frame.row_count() as usize, grid.row_count());
    assert_eq!(frame.column_count() as usize, grid.column_count());
    assert_eq!(frame.column_start(), grid.column_start());
    assert_eq!((frame.support_start(), frame.support_end()), grid.support());
    assert_eq!(frame.values(), grid.values());
    for params in [actual.params(), frame.params()] {
        assert_eq!(params.len(), expected.params().len());
        for (key, value) in expected.params() {
            let got = &params[key];
            match value {
                ParameterValue::Text(v) => assert_eq!(got.text().as_ref(), Some(v)),
                ParameterValue::Boolean(v) => assert_eq!(got.boolean(), Some(*v)),
                ParameterValue::Number(v) => assert_eq!(got.number(), Some(v.to_string())),
            }
        }
    }
}

#[test]
fn scheduled_wall_matches_direct_core_for_all_fifteen_oracle_seeds_and_modes() {
    let (service, pumps) = counted();
    let catalog =
        Arc::new(CatalogBaseline::from_jsons(MODULES, PARAMETERS, PRESETS, CAPABILITIES).unwrap());
    let seeds = [0, 1, 42, 2147483647, -1, 2147483648, 3, 8, 19];
    for (pick, cases) in [(false, &seeds[..6]), (true, &seeds[..])] {
        let wall = committed_wall(&service, &pumps, pick);
        let id = wall.snapshot().unwrap().session_id();
        let mut core = Session::new(catalog.clone(), id, "number_wall").unwrap();
        let setup = Command::SelectModule {
            module_id: "number_wall".into(),
            reset_view: false,
            initial_params: [
                ("prime".into(), RawScalar::Text("97".into())),
                ("rows".into(), RawScalar::Number(4.into())),
                ("columns".into(), RawScalar::Number(16.into())),
                ("columnStart".into(), RawScalar::Number(3.into())),
                ("randomizeModulus".into(), RawScalar::Boolean(pick)),
            ]
            .into(),
        };
        let token = core
            .begin_number_wall(id, 0, &setup, RequestGuard::new(true), 100_000)
            .unwrap()
            .unwrap();
        finish_core(&mut core, token);
        for &seed in cases {
            let before = core.snapshot();
            let ticket = service
                .submit_number_wall(
                    &wall,
                    id,
                    before.revision(),
                    StateCommand::randomize_number_wall(seed),
                    100_000,
                )
                .unwrap();
            assert_eq!(ticket.status().phase, StateWorkPhase::Queued);
            assert!(ticket.status().snapshot.is_none());
            assert_wall(&wall.snapshot().unwrap(), &before);
            let token = core
                .begin_number_wall_randomization(
                    id,
                    before.revision(),
                    seed,
                    RequestGuard::new(true),
                    100_000,
                )
                .unwrap()
                .unwrap();
            finish_core(&mut core, token);
            run(&pumps);
            let result = verified(&ticket);
            assert_wall(&result, &core.snapshot());
            assert!(result.can_undo_number_wall_randomization());
            ticket.cancel();
            assert_eq!(verified(&ticket).revision(), result.revision());
            assert_wall(&wall.snapshot().unwrap(), &core.snapshot());
            let undo = wall
                .undo_number_wall_randomization(id, result.revision())
                .unwrap();
            assert!(undo.changed());
            assert!(
                core.undo_number_wall_randomization(id, result.revision())
                    .unwrap()
            );
            assert_wall(&undo.snapshot(), &core.snapshot());
            let again = wall
                .undo_number_wall_randomization(id, undo.snapshot().revision())
                .unwrap();
            assert!(!again.changed());
            assert_eq!(again.snapshot().revision(), undo.snapshot().revision());
        }
    }
}

#[test]
fn manual_and_batch_ingress_reject_seeds_and_failed_work_preserves_one_undo() {
    let (service, pumps) = counted();
    let wall = committed_wall(&service, &pumps, true);
    let before = wall.snapshot().unwrap();
    let id = before.session_id();
    let rev = before.revision();
    let seed = || StateCommand::randomize_number_wall(42);
    let guard = StateNumberWallGuard::new(true);
    for begin in [
        StateSession::begin_number_wall,
        StateSession::begin_number_wall_async,
    ] {
        assert_eq!(
            begin(&wall, id, rev, seed(), &guard, 100_000).unwrap_err(),
            "Number Wall randomization requires StateWorkService"
        );
    }
    assert_eq!(
        wall.apply_batch(id, rev, vec![StateCommand::transparent(true), seed()])
            .unwrap_err(),
        "DeferredOperation"
    );
    assert!(pumps.lock().unwrap().is_empty());
    let unchanged = wall.snapshot().unwrap();
    assert_eq!(unchanged.revision(), rev);
    assert!(!unchanged.transparent_background());
    assert!(!unchanged.number_wall_pending());
    let good = service
        .submit_number_wall(&wall, id, rev, seed(), 100_000)
        .unwrap();
    run(&pumps);
    let committed = verified(&good);
    assert_eq!(committed.number_wall_frame().unwrap().modulus(), "5");
    let cancelled = service
        .submit_number_wall(&wall, id, committed.revision(), seed(), 100_000)
        .unwrap();
    cancelled.cancel();
    let stale = service
        .submit_number_wall(&wall, id, committed.revision(), seed(), 100_000)
        .unwrap();
    let edited = wall
        .apply_batch(
            id,
            committed.revision(),
            vec![StateCommand::zoom(3.0), StateCommand::transparent(true)],
        )
        .unwrap();
    run(&pumps);
    assert_eq!(cancelled.status().phase, StateWorkPhase::Cancelled);
    assert_eq!(stale.status().phase, StateWorkPhase::Failed);
    assert_eq!(stale.status().error.as_deref(), Some("StaleRevision"));
    let undo = wall
        .undo_number_wall_randomization(id, edited.revision())
        .unwrap();
    assert!(undo.changed());
    let restored = undo.snapshot();
    assert_eq!(restored.view().zoom, 3.0);
    assert!(restored.transparent_background());
    assert_eq!(restored.number_wall_frame().unwrap().modulus(), "97");
    assert_eq!(
        restored.number_wall_frame().unwrap().values(),
        before.number_wall_frame().unwrap().values()
    );
    assert!(!restored.can_undo_number_wall_randomization());
}

#[test]
fn seeded_replacement_at_capacity_is_owner_bound_and_shares_the_trajectory_pump() {
    let (service, pumps) = counted();
    let wall = committed_wall(&service, &pumps, true);
    let before = wall.snapshot().unwrap();
    let id = before.session_id();
    let rev = before.revision();
    let old = service
        .submit_number_wall(
            &wall,
            id,
            rev,
            StateCommand::randomize_number_wall(1),
            100_000,
        )
        .unwrap();
    let others: Vec<_> = (0..7).map(|_| session("thomas_attractor")).collect();
    let trajectories: Vec<_> = others
        .iter()
        .map(|s| submit(&service, s).unwrap())
        .collect();
    let ninth = session("number_wall");
    let ninth_id = ninth.snapshot().unwrap().session_id();
    let extra = || {
        service.submit_number_wall(
            &ninth,
            ninth_id,
            0,
            StateCommand::randomize_number_wall(0),
            100_000,
        )
    };
    assert_eq!(extra().err().as_deref(), Some("Busy"));
    let replace = |owner: &StateWorkService, ticket: &StateWorkTicket| {
        owner.replace_number_wall(
            &wall,
            id,
            rev,
            StateCommand::randomize_number_wall(8),
            100_000,
            ticket,
        )
    };
    let (foreign, foreign_pumps) = counted();
    assert_eq!(
        replace(&foreign, &old).err().as_deref(),
        Some("Foreign ticket")
    );
    assert!(foreign_pumps.lock().unwrap().is_empty());
    assert_eq!(
        replace(&service, &trajectories[0]).err().as_deref(),
        Some("StalePermit")
    );
    assert_eq!(old.status().phase, StateWorkPhase::Queued);
    let next = replace(&service, &old).unwrap();
    assert_eq!(old.status().phase, StateWorkPhase::Cancelled);
    old.cancel();
    assert_eq!(extra().err().as_deref(), Some("Busy"));
    assert_eq!(pumps.lock().unwrap().len(), 1);
    assert_eq!(wall.snapshot().unwrap().revision(), rev);
    run(&pumps);
    let result = verified(&next);
    assert_eq!(result.revision(), rev + 2);
    assert_eq!(result.number_wall_frame().unwrap().modulus(), "13");
    assert!(
        trajectories
            .iter()
            .all(|t| t.status().phase == StateWorkPhase::Finished)
    );
    assert!(
        trajectories[0]
            .status()
            .snapshot
            .unwrap()
            .trajectory_frame()
            .is_some()
    );
    assert!(pumps.lock().unwrap().is_empty());
    let retry = extra().unwrap();
    next.cancel();
    assert_eq!(extra().err().as_deref(), Some("AlreadyAdmitted"));
    run(&pumps);
    assert_eq!(retry.status().phase, StateWorkPhase::Finished);
}
