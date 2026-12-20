use fractal_bridge::api::*;

fn session() -> StateSession {
    let s = StateSession::new(
        include_str!("../../../../migration/baseline/modules.json").into(),
        include_str!("../../../../migration/baseline/parameters.json").into(),
        include_str!("../../../../migration/baseline/presets.json").into(),
        include_str!("../../../../migration/baseline/capabilities.json").into(),
        "mandelbrot".into(),
    )
    .unwrap();
    let id = s.snapshot().unwrap().session_id();
    s.apply_batch(
        id,
        0,
        vec![StateCommand::zoom(10.0), StateCommand::pan(0.0, 0.0)],
    )
    .unwrap();
    s
}
fn close(a: StateView, zoom: f64, pan: [f64; 2]) {
    for (a, b) in [a.zoom, a.pan_x, a.pan_y, a.rot_x, a.rot_y, a.rot_z]
        .into_iter()
        .zip([zoom, pan[0], pan[1], 0.0, 0.0, 0.0])
    {
        assert!((a - b).abs() < 1e-8, "{a} != {b}");
    }
}
fn apply(s: &StateSession, events: Vec<StatePhysicalEvent>) -> StatePhysicalResult {
    let snap = s.snapshot().unwrap();
    s.apply_physical_async(
        snap.session_id(),
        snap.revision(),
        Some(StateViewport {
            width: 300.0,
            height: 240.0,
        }),
        events,
    )
    .unwrap()
}
fn e(seq: u64, input: StatePhysicalInput) -> StatePhysicalEvent {
    StatePhysicalEvent::new(seq, None, false, input)
}
fn pointer(seq: u64, id: u64, x: f64, phase: StatePointerPhase, source: i64) -> StatePhysicalEvent {
    StatePhysicalEvent::new(
        seq,
        Some(source),
        false,
        StatePhysicalInput::pointer(
            id,
            x,
            100.0,
            phase,
            StatePointerKind::Touch,
            if phase == StatePointerPhase::Down || phase == StatePointerPhase::Move {
                1
            } else {
                0
            },
        ),
    )
}
// Exact raw prefix of physical-events.json double-interruption/new-input, seq 0..8.
fn in_flight(s: &StateSession) {
    use StatePointerPhase::*;
    apply(
        s,
        vec![
            e(0, StatePhysicalInput::wall(0)),
            pointer(1, 1, 100.0, Down, 16000),
            pointer(2, 1, 100.0, Up, 32000),
        ],
    );
    apply(
        s,
        vec![
            e(
                3,
                StatePhysicalInput::pump(s.physical_generation().unwrap(), 400000),
            ),
            e(4, StatePhysicalInput::wall(10000)),
            pointer(5, 2, 100.0, Down, 48000),
            pointer(6, 2, 100.0, Up, 64000),
        ],
    );
    apply(
        s,
        vec![
            e(
                7,
                StatePhysicalInput::pump(s.physical_generation().unwrap(), 0),
            ),
            e(
                8,
                StatePhysicalInput::pump(s.physical_generation().unwrap(), 50000),
            ),
        ],
    );
}

#[test]
fn supported_raw_oracle_inputs_and_ordered_results_through_typed_constructors() {
    // Frozen wheel/mandelbrot seq 0 and 2; then a repeated wheel in one publication.
    let s = session();
    let before = s.snapshot().unwrap();
    let wheel = |seq, dy| {
        StatePhysicalEvent::new(
            seq,
            Some(12345),
            false,
            StatePhysicalInput::wheel(200.0, 90.0, dy),
        )
    };
    let result = apply(&s, vec![wheel(0, -200.0)]);
    close(
        result.snapshot().view(),
        12.214027581601698,
        [0.003776442644208712, -0.0022658655865252265],
    );
    let result = apply(&s, vec![wheel(2, 200.0), wheel(4, -200.0)]);
    assert_eq!(result.snapshot().revision(), before.revision() + 2);
    assert_eq!(result.interactions(), vec![StateInteraction::Correction; 2]);
    close(
        result.snapshot().view(),
        12.214027581601698,
        [0.003776442644208712, -0.0022658655865252265],
    );
    assert_eq!(result.generation(), s.physical_generation().unwrap());

    // Frozen double-interruption/new-input seq 9/12/18 camera checkpoints.
    let s = session();
    in_flight(&s);
    close(
        s.snapshot().unwrap().view(),
        15.99159558415413,
        [-0.007805656874345826, -0.00312226274973833],
    );
    let result = apply(
        &s,
        vec![
            pointer(10, 3, 140.0, StatePointerPhase::Down, 80000),
            pointer(11, 3, 190.0, StatePointerPhase::Move, 96000),
        ],
    );
    assert_eq!(result.interactions(), vec![StateInteraction::Start]);
    close(
        result.snapshot().view(),
        15.99159558415413,
        [-0.020833333333333336, -0.00312226274973833],
    );
    let released = apply(
        &s,
        vec![
            e(13, StatePhysicalInput::pump(result.generation(), 500000)),
            pointer(15, 3, 190.0, StatePointerPhase::Cancel, 112000),
        ],
    );
    let generation = s.physical_generation().unwrap();
    let result = apply(
        &s,
        vec![
            e(16, StatePhysicalInput::pump(generation, 0)),
            e(17, StatePhysicalInput::pump(generation, 2100000)),
        ],
    );
    assert_eq!(released.interactions(), vec![StateInteraction::End]);
    assert!(result.interactions().is_empty());
    close(
        result.snapshot().view(),
        15.99159558415413,
        [-0.020833333333333336, -0.00312226274973833],
    );

    // Canvas/control/none routing, all key phases and key variants, exact ordering.
    let mut events = vec![e(20, StatePhysicalInput::focus(StateFocus::Canvas))];
    let mut expected = Vec::new();
    let mut seq = 21;
    for key in [
        StateKey::Left,
        StateKey::Right,
        StateKey::Up,
        StateKey::Down,
        StateKey::Plus,
        StateKey::Minus,
        StateKey::Reset,
        StateKey::Unknown,
    ] {
        for phase in [
            StateKeyPhase::Down,
            StateKeyPhase::Repeat,
            StateKeyPhase::Up,
        ] {
            events.push(e(seq, StatePhysicalInput::key(key, phase)));
            seq += 1;
            expected.push(
                if phase == StateKeyPhase::Down && key != StateKey::Unknown {
                    StateKeyDisposition::Handled
                } else {
                    StateKeyDisposition::Ignored
                },
            );
        }
    }
    events.extend([
        e(seq, StatePhysicalInput::focus(StateFocus::Control)),
        e(
            seq + 1,
            StatePhysicalInput::key(StateKey::Left, StateKeyPhase::Down),
        ),
        e(seq + 2, StatePhysicalInput::focus(StateFocus::None)),
        e(
            seq + 3,
            StatePhysicalInput::key(StateKey::Left, StateKeyPhase::Down),
        ),
    ]);
    expected.extend([
        StateKeyDisposition::ControlHandled,
        StateKeyDisposition::Ignored,
    ]);
    let result = apply(&s, events);
    assert_eq!(result.keys(), expected);
    close(result.snapshot().view(), 1.0, [0.0, 0.0]);
    // Consumed routing must not inspect invalid geometry or invent a callback.
    let result = apply(
        &s,
        vec![StatePhysicalEvent::new(
            100,
            None,
            true,
            StatePhysicalInput::wheel(f64::NAN, 0.0, f64::NAN),
        )],
    );
    assert!(result.interactions().is_empty());
    close(result.snapshot().view(), 1.0, [0.0, 0.0]);
}

#[test]
fn finger_lift_starts_gesture_and_keeps_session_usable() {
    use StatePointerPhase::*;

    let s = session();
    let before = s.snapshot().unwrap();
    for event in [
        pointer(0, 1, 100.0, Down, 0),
        pointer(1, 2, 100.0, Down, 16000),
        pointer(2, 3, 400.0, Down, 32000),
        pointer(3, 3, 400.0, Up, 48000),
        pointer(4, 1, 101.0, Move, 64000),
    ] {
        apply(&s, vec![event]);
    }
    let after = s.snapshot().unwrap();
    assert_eq!(after.session_id(), before.session_id());
    assert_eq!(after.revision(), before.revision() + 5);
}

#[test]
fn rejected_batches_and_abandoned_pumps_are_atomic_and_detached() {
    let s = session();
    let control = session();
    in_flight(&s);
    in_flight(&control);
    let before = s.snapshot().unwrap();
    let generation = s.physical_generation().unwrap();
    let pump = || {
        StatePhysicalEvent::new(
            9,
            Some(i64::MIN),
            false,
            StatePhysicalInput::pump(generation, 10000),
        )
    };
    assert!(
        s.apply_physical_async(
            before.session_id() + 1,
            before.revision(),
            None,
            vec![pump()]
        )
        .is_err()
    );
    assert!(
        s.apply_physical_async(before.session_id(), 0, None, vec![pump()])
            .is_err()
    );
    for invalid in [
        e(10, StatePhysicalInput::pump(generation, -1)),
        e(9, StatePhysicalInput::wall(0)),
        e(10, StatePhysicalInput::pump(generation, i64::MAX)),
        e(10, StatePhysicalInput::wheel(f64::NAN, 0.0, 1.0)),
    ] {
        assert!(
            s.apply_physical_async(
                before.session_id(),
                before.revision(),
                None,
                vec![pump(), invalid]
            )
            .is_err()
        );
        assert_eq!(s.snapshot().unwrap().revision(), before.revision());
        assert_eq!(s.physical_generation().unwrap(), generation);
        close(
            s.snapshot().unwrap().view(),
            before.view().zoom,
            [before.view().pan_x, before.view().pan_y],
        );
    }
    let result = apply(&s, vec![pump()]);
    let expected = apply(&control, vec![pump()]);
    close(
        result.snapshot().view(),
        expected.snapshot().view().zoom,
        [
            expected.snapshot().view().pan_x,
            expected.snapshot().view().pan_y,
        ],
    );
    assert_eq!(result.interactions(), expected.interactions());
    apply(
        &s,
        vec![
            pointer(10, 3, 140.0, StatePointerPhase::Down, 80000),
            pointer(11, 3, 190.0, StatePointerPhase::Move, 96000),
        ],
    );
    assert_ne!(generation, s.physical_generation().unwrap());
    let old = s.snapshot().unwrap();
    let stale = apply(
        &s,
        vec![e(20, StatePhysicalInput::pump(generation, 500000))],
    );
    close(
        stale.snapshot().view(),
        old.view().zoom,
        [old.view().pan_x, old.view().pan_y],
    );
    assert!(stale.interactions().is_empty());
    assert_eq!(stale.snapshot().revision(), old.revision() + 1);
    let snap = s.snapshot().unwrap();
    assert_eq!(
        s.apply_physical_async(snap.session_id(), snap.revision(), None, vec![])
            .unwrap()
            .snapshot()
            .revision(),
        snap.revision()
    );
    // Full-width ID/buttons/sequence and signed times cross the public constructors.
    // Cancel the prior pointer before exercising the full-width pointer identity.
    apply(
        &s,
        vec![pointer(21, 3, 190.0, StatePointerPhase::Cancel, 112000)],
    );
    for (offset, kind, phase) in [
        (0, StatePointerKind::Mouse, StatePointerPhase::Down),
        (1, StatePointerKind::Stylus, StatePointerPhase::Cancel),
    ] {
        apply(
            &s,
            vec![StatePhysicalEvent::new(
                u64::MAX - 3 + offset,
                Some(i64::MIN),
                false,
                StatePhysicalInput::pointer(u64::MAX, 0.0, 0.0, phase, kind, u64::MAX),
            )],
        );
    }
    apply(
        &s,
        vec![
            StatePhysicalEvent::new(
                u64::MAX - 1,
                Some(i64::MAX),
                false,
                StatePhysicalInput::wall(i64::MIN),
            ),
            e(u64::MAX, StatePhysicalInput::dispose_input()),
        ],
    );
    assert!(
        s.apply_physical_async(
            snap.session_id(),
            s.snapshot().unwrap().revision(),
            None,
            vec![pump()]
        )
        .is_err()
    );
    let retained = result.snapshot();
    let retained_interactions = result.interactions();
    s.shutdown().unwrap();
    assert!(s.physical_generation().is_err());
    assert_eq!(result.snapshot().revision(), retained.revision());
    close(
        result.snapshot().view(),
        retained.view().zoom,
        [retained.view().pan_x, retained.view().pan_y],
    );
    assert_eq!(result.generation(), expected.generation());
    assert_eq!(result.keys(), expected.keys());
    assert_eq!(result.interactions(), retained_interactions);
}

fn wheel_and_key(dy: f64) -> Vec<StatePhysicalEvent> {
    vec![
        StatePhysicalEvent::new(
            41,
            Some(i64::MIN),
            false,
            StatePhysicalInput::wheel(200.0, 90.0, dy),
        ),
        e(
            42,
            StatePhysicalInput::key(StateKey::Right, StateKeyPhase::Down),
        ),
    ]
}

#[test]
fn lost_reply() {
    use StatePhysicalStatus::*;
    let s = session();
    let before = s.snapshot().unwrap();
    let id = before.session_id();
    let base = before.revision();
    let viewport = Some(StateViewport {
        width: 300.0,
        height: 240.0,
    });
    let submit = || {
        s.submit_physical_async(id, base, viewport.clone(), true, wheel_and_key(-200.0))
            .unwrap()
    };
    let first = submit();
    assert_eq!(first.status(), Applied);
    assert_eq!(first.rejection_reason(), None);
    let result = first.result().unwrap();
    assert_eq!(result.snapshot().revision(), base + 1);
    assert_eq!(result.interactions(), [StateInteraction::Correction]);
    assert_eq!(result.keys(), [StateKeyDisposition::Handled]);
    assert_eq!(
        s.apply_physical_async(id, base, viewport.clone(), wheel_and_key(-200.0))
            .unwrap_err(),
        "StaleRevision"
    );
    let retry = submit();
    assert_eq!(retry.status(), Recovered);
    assert_eq!(retry.result().unwrap(), result);
    assert_eq!(s.snapshot().unwrap().revision(), base + 1);
    assert_eq!(s.physical_generation().unwrap(), result.generation());

    let walk = || {
        s.submit_physical_async(
            id,
            base + 1,
            viewport.clone(),
            false,
            vec![
                e(
                    43,
                    StatePhysicalInput::key(StateKey::Left, StateKeyPhase::Down),
                ),
                e(44, StatePhysicalInput::focus(StateFocus::Control)),
                e(
                    45,
                    StatePhysicalInput::key(StateKey::Left, StateKeyPhase::Down),
                ),
                pointer(46, 1, 100.0, StatePointerPhase::Down, 16000),
                pointer(47, 1, 150.0, StatePointerPhase::Move, 32000),
                e(48, StatePhysicalInput::wheel(200.0, 90.0, 1.0)),
            ],
        )
        .unwrap()
    };
    let walked = walk().result().unwrap();
    assert_eq!(
        walked.keys(),
        [
            StateKeyDisposition::Ignored,
            StateKeyDisposition::ControlHandled
        ]
    );
    assert_eq!(
        walked.interactions(),
        [StateInteraction::Start, StateInteraction::Correction]
    );
    assert_ne!(walked.generation(), result.generation());
    assert_eq!(walk().result().unwrap(), walked);

    let consumed = || {
        s.submit_physical_async(
            id,
            base + 2,
            None,
            false,
            vec![StatePhysicalEvent::new(
                u64::MAX,
                Some(i64::MAX),
                true,
                StatePhysicalInput::wheel(-0.0, 0.0, f64::NAN),
            )],
        )
        .unwrap()
    };
    let accepted = consumed();
    assert_eq!(accepted.status(), Applied);
    let silent = accepted.result().unwrap();
    assert!(silent.interactions().is_empty() && silent.keys().is_empty());
    assert_eq!(silent.snapshot().revision(), base + 3);
    let again = consumed();
    assert_eq!(again.status(), Recovered);
    assert_eq!(again.result().unwrap(), silent);
    s.shutdown().unwrap();
    assert_eq!(
        s.submit_physical_async(id, base, None, true, wheel_and_key(-200.0))
            .unwrap_err(),
        "Rust state session is closed"
    );
    let retained = retry.result().unwrap();
    assert_eq!(retained.snapshot().revision(), base + 1);
    assert_eq!(retained.generation(), result.generation());
    assert_eq!(retained.interactions(), result.interactions());
    assert_eq!(retained.keys(), result.keys());
}

#[test]
fn receipt_conflicts() {
    use StatePhysicalStatus::*;
    let s = session();
    let snap = s.snapshot().unwrap();
    let id = snap.session_id();
    let base = snap.revision();
    let submit = || {
        s.submit_physical_async(id, base, None, true, wheel_and_key(-200.0))
            .unwrap()
    };
    let barrier = std::sync::Barrier::new(2);
    let race = || {
        barrier.wait();
        submit()
    };
    let (a, b) = std::thread::scope(|scope| {
        let worker = scope.spawn(race);
        (race(), worker.join().unwrap())
    });
    assert!(matches!(
        (a.status(), b.status()),
        (Applied, Recovered) | (Recovered, Applied)
    ));
    assert_eq!(a.result().unwrap(), b.result().unwrap());
    assert_eq!(s.snapshot().unwrap().revision(), base + 1);

    for (owner, revision, viewport, enabled, events) in [
        (id + 1, base, None, true, wheel_and_key(-200.0)),
        (id, base, None, false, wheel_and_key(-200.0)),
        (
            id,
            base,
            Some(StateViewport {
                width: 300.0,
                height: 240.0,
            }),
            true,
            wheel_and_key(-200.0),
        ),
        (id, base, None, true, wheel_and_key(-199.0)),
        (id, base, None, true, vec![]),
        (id, base + 2, None, true, wheel_and_key(-200.0)),
    ] {
        let conflict = s
            .submit_physical_async(owner, revision, viewport, enabled, events)
            .unwrap();
        assert_eq!(conflict.status(), Conflict);
        assert!(conflict.result().is_none() && conflict.rejection_reason().is_none());
    }
    assert_eq!(submit().result().unwrap(), a.result().unwrap());
    let advanced = s
        .apply_batch(id, base + 1, vec![StateCommand::zoom(5.0)])
        .unwrap();
    assert_eq!(submit().status(), Conflict);
    assert_eq!(s.snapshot().unwrap().revision(), advanced.revision());
    assert_eq!(s.snapshot().unwrap().view().zoom, 5.0);
}

#[test]
fn atomic_rejection() {
    use StatePhysicalStatus::*;
    let s = session();
    let snap = s.snapshot().unwrap();
    let id = snap.session_id();
    let base = snap.revision();
    let generation = s.physical_generation().unwrap();
    let prior = || {
        s.submit_physical_async(
            id,
            base,
            None,
            true,
            vec![e(
                40,
                StatePhysicalInput::key(StateKey::Left, StateKeyPhase::Down),
            )],
        )
        .unwrap()
    };
    let original = prior().result().unwrap();
    let submit = |events| {
        s.submit_physical_async(id, base + 1, None, true, events)
            .unwrap()
    };
    let empty = submit(vec![]);
    assert_eq!(empty.status(), Applied);
    let read = empty.result().unwrap();
    assert_eq!(read.snapshot().revision(), base + 1);
    assert!(read.interactions().is_empty() && read.keys().is_empty());
    let many = |n: u64| {
        (41..41 + n)
            .map(|seq| e(seq, StatePhysicalInput::wall(0)))
            .collect::<Vec<_>>()
    };
    for (owner, revision) in [(id + 1, base + 1), (id, base)] {
        assert_eq!(
            s.submit_physical_async(owner, revision, None, true, many(65))
                .unwrap()
                .status(),
            Conflict
        );
    }
    let pump = |seq, us| e(seq, StatePhysicalInput::pump(generation, us));
    for (events, reason) in [
        (
            vec![
                e(41, StatePhysicalInput::wheel(200.0, 90.0, -200.0)),
                e(42, StatePhysicalInput::wheel(f64::NAN, 0.0, 1.0)),
            ],
            "Physical(InvalidInput)",
        ),
        (
            vec![pump(41, 1), pump(42, i64::MAX)],
            "Physical(TimeOverflow)",
        ),
        (many(65), "PhysicalBatchTooLarge"),
    ] {
        let rejection = submit(events);
        assert_eq!(rejection.status(), Rejected);
        assert_eq!(rejection.rejection_reason().as_deref(), Some(reason));
        assert!(rejection.result().is_none());
        assert_eq!(s.snapshot().unwrap().revision(), base + 1);
        assert_eq!(s.physical_generation().unwrap(), generation);
        let recovered = prior();
        assert_eq!(recovered.status(), Recovered);
        assert_eq!(recovered.result().unwrap(), original);
    }
    // The whole pump clock and sequence range are still available.
    let mut corrected = wheel_and_key(-200.0);
    corrected.extend((43..104).map(|seq| e(seq, StatePhysicalInput::wall(0))));
    corrected.push(pump(104, i64::MAX));
    assert_eq!(submit(corrected.clone()).status(), Applied);
    assert_eq!(submit(corrected).status(), Recovered);
    assert_eq!(prior().status(), Conflict);
    assert_eq!(s.snapshot().unwrap().revision(), base + 2);
}
