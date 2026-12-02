# Sorting Apocalypse — Technical Room Projects implementation brief

The approved companion is preserved in the [19 November design decisions](../../design_history/2026-11-19-technical-room-projects-decisions.md). The original handoff follows.

**Date:** 19 November 2026. **Status:** Developer-approved design; local implementation handoff. This document makes no implementation, test-pass or human-acceptance claim.

**Goal:** Implement the Technical Room's complete 13-Project catalogue, single-Project funding/work lifecycle, paused interface, persistent effects and run-wide Supply Ledger, ready for the developer's walkthrough.

**Architecture:** Keep one run-owned Project operation and a small run-owned Ledger, using the existing clock, whole-item transactions, service owners and save validation. Apply benefits in their owning systems and preserve the effective rules of already committed events. Avoid a generic research, buff, telemetry or journaling framework.

**Tech stack:** Existing Godot 4.7 Compatibility/GDScript project and its current test harnesses. No new dependency or test-framework migration.

**Approved specification:** `Sorting_Apocalypse_Technical_Room_Projects_Design_19Nov2026.md`, approved by the developer on 19 November, including its implementation interpretations. Read that companion and this brief; the exact catalogue and principal rules are repeated below. Do not reopen the settled design.

**Execution:** One local Codex implementer in the existing Sorting Apocalypse session. Use the current capable coding model with **High reasoning** where selectable; report the actual model/settings available, without guessing. If using the Superpowers workflow, use inline `executing-plans`; the project's proportionate working guidelines govern over generic per-task reviewer or commit ceremony.

**Delivery boundary:** Implement, test, document and install the complete local candidate for human playtesting. Continue through all three internal checkpoints without requesting approval between them. Stop at the walkthrough-ready result. **No commit, merge, push or publication in this task.** Human gameplay acceptance and publication remain later steps.

## 1. Baseline and preservation

Read `docs/AI_WORKING_GUIDELINES.md`, `docs/CURRENT_STATE.md`, `docs/CODEX_BOOTSTRAP.md` and `docs/README.md`, then only the owning GDD/Systems MVP/VDD sections and relevant code. GDD v0.16 is the gameplay master, Systems MVP v0.5 owns implementation/evidence, and VDD v0.12 owns the current spatial/visual direction. DOCX masters are edited first; Markdown companions are generated. Historical prototype, pivot, EAF and ADR records retain their provenance.

Read-only GitHub verification on 19 November found `main` at **`60c7952f85dde43fcf6b56dea80e5894f7abfc0e`**, with Medical published and current schema **12**. This is a source-reference anchor, never a reset target. Inspect the actual local branch, diff, worktrees, remote ancestry and installed engine before editing. Existing local rack-placement/lighting changes and the PNG import sidecar are user work; preserve them. [R1]

| Environment | Expected location; verify locally |
| --- | --- |
| Asset-equipped authoring checkout | `D:/Godot Projects/Sorting-apoc-PROTOTYPE` |
| Engine used by the Medical result | `D:/AI Tools/Godot-4.7-Codex/Godot_v4.7-stable_win64_console.exe` |
| Normal F5 entry | `res://gameplay/run/run_shell.tscn` |
| Standalone authoring F6 | `res://gameplay/logistics_wing/wing_gameplay.tscn` |
| Suggested external evidence directory | An isolated evidence directory outside the project |

Preserve the accepted compact geometry, Receiving/Lift installation and its relative transforms, retained loot tables, racks, ladders, storage registration, authored materials and local lighting. Bind the Technical Room to the existing `Environment/Greybox/Proxies/WorkshopInterface/Mesh` frontage; minimal interaction/signage additions are in scope. Internal legacy node names can remain to avoid needless scene/path changes. The physical Salvager spur and its placeholders stay as-is.

Do not reset, stash, clean, force-push, rewrite history, discard saves, stage all untracked files, or replace ignored commercial assets. Preserve the large-stock backup unchanged. Use isolated test save directories and the established source-isolation approach when useful; do not create duplicate production UIDs/global classes inside Godot-scanned roots. Serialize Godot/import writers against a mutable checkout. A remote clone is not an asset backup.

## 2. Global gameplay constraints

| Concern | Required behaviour |
| --- | --- |
| Identity | Player-facing **Technical Room** and **Projects**. Practical bunker support space; no new furnishing pass. |
| Availability | Every uncompleted Project available from the start. One completion per Project per run. No prerequisites, ranks, unlock tree, equip limit or repeatable upgrades. |
| Baseline | Systems, normal coefficients, lift status and live collection progress remain available without Projects. |
| Selection | Browsing is freely reversible until the first accepted eligible item. That acceptance locks the Project. Browsing other entries cannot redirect funding. |
| Concurrency | One committed Project, including funding or waiting for power. No second prefunded Project or queue. |
| Funding | Separate Electronics and Fuel Utility lanes; partial deliveries persist without expiry or deadline. Both must be full before work begins. |
| Submission | One selected whole item per fresh E. Credit remaining lane need; discard overflow. Reject wrong category, zero Utility, full lane, stale selection, duplicate consumption or invalid access intact. Rejection does not lock selection. |
| Start | Automatic when fully funded and powered. No Start button. Filling a lane alone earns no work. |
| Power | Work allowed at bunker reserve **R ≥ 30**, paused below 30. Work already earned persists; restoration of power resumes/starts automatically. Browsing and funding remain possible while unpowered. |
| Fuel separation | Project Fuel never fills the bunker reserve; bunker refuelling never funds a Project. No Fuel acceleration or new continuous Project drain. Completed benefits remain active at low power. |
| Cancellation | Available during funding/work/power wait; one clear forfeiture confirmation. All supplied items and work are lost. Same or different Project can then start from zero. No withdrawal, refund or transfer. |
| Completion | Benefit applied once, commitment cleared, nothing queued or started next. Completed Projects cannot be cancelled. |
| Catalogue pause | Freeze the whole active game, including run time, work, Expeditions, Medical, Kitchen, Fuel and lift. UI and deliberate Project actions remain usable. Closing alone never cancels. |
| External status | Baseline status outside the panel: current Project, funding or work progress, power pause and completion notification. No Supply Ledger prerequisite. |
| Non-goals | No economy retuning, extra Projects, save-performance/journal overhaul, room rebuilding, survival/ADR work or reopened milestone reviews. |

### Exact initial catalogue

Costs are **Fuel Utility / Electronics Utility**. Durations are active powered work. The cost groups are internal data only; no Small/Medium/Large headings or tier hierarchy in the player catalogue. All figures are provisional.

| Stable Project ID | Display name | Fuel / Electronics | Seconds | Required effect |
| --- | --- | ---: | ---: | --- |
| `fuel_tank_refitting` | Fuel Tank Refitting | 30 / 30 | 300 | Reserve capacity 60 → 80; grant no Fuel; keep absolute thresholds. |
| `minor_injury_care` | Minor Injury Care | 30 / 30 | 300 | New Light admissions: 120 → 96 seconds natural recovery. |
| `trauma_care` | Trauma Care | 30 / 30 | 300 | New Severe admissions: 300 → 240 seconds natural recovery. |
| `supply_ledger` | Supply Ledger | 30 / 30 | 300 | Unlock whole-run Received / Spent / Discarded report. Accounting starts at New Run. |
| `route_planning` | Route Planning | 60 / 60 | 600 | Base Expedition duration × 0.90, then existing Hydration effect. |
| `resourceful_chef` | Resourceful Chef | 60 / 60 | 600 | Newly generated Kitchen demand × 0.90, rounding its combined total once, then normal cap clipping. |
| `local_knowledge` | Local Knowledge | 60 / 60 | 600 | Affinity bonus +10 percentage points: 20% → 30%; selected/other weights 9:7 → 13:9. |
| `packmules` | Packmules | 60 / 60 | 600 | Raw Expedition team capacity × 1.05, rounded once to whole Bulk, before subtracting all provisions. |
| `fieldcraft` | Fieldcraft | 60 / 60 | 600 | Both baseline injury probabilities × 0.90 before Protection. |
| `carry_harness` | Carry Harness | 90 / 90 | 900 | Normal player capacity 22 → 24 Bulk, then existing Kitchen penalty. |
| `expanded_staging` | Expanded Staging | 90 / 90 | 900 | Deposited lift queue 2 → 3 slots; active batch remains additional. |
| `word_of_mouth` | Word of Mouth | 90 / 90 | 900 | Recruitment +0.02 probability per original scavenger, including at zero Morale. |
| `quick_feet` | Quick Feet | 90 / 90 | 900 | Authored base ground movement speed × 1.10 before sprint multiplier. |

Use clear bonus descriptions from the approved specification. Preserve these names, particularly Fuel Tank Refitting and Resourceful Chef. Stable IDs above are implementation choices for this brief, not player-facing labels.

Pin the following arithmetic in tests:

- Packmules raw capacities for 1–4 originals: **24, 48, 72, 97 Bulk**. Do not round per member. All accepted outgoing provision Bulk still reduces return capacity.
- Route Planning base **189–270 seconds**; full Hydration **141.75–202.5**. Multiplicative combined reduction is 32.5%.
- Local Knowledge with all eight categories eligible: each chosen category **16.25%**, each other category **11.25%**. Ordinary fit filtering and normalization remain; bonus acquisition uses the same effective affinity weights without ordinary-capacity filtering.
- Fieldcraft: Light **18%**, Severe **9%**; full Protection **9% / 4.5%**. Preserve one mutually exclusive injury result and existing independent RNG families.
- Word of Mouth: **2%** at no Morale, **7%** at full Morale, per original. Recruits never generate recruitment rolls.
- Resourceful Chef: **35 Food + 35 Hydration → 63 total Utility**. Round the positive combined total to nearest integer, allocate using the existing proportional remainder/tie convention, then cap. Preserve original random draws and schedule. Validate the transformed proposal, not unmodified lane minima/proportion bounds.
- Carry Harness uses the upgraded normal capacity as Kitchen's input; at the current maximum overdue debt its effective pickup capacity is **15**, from `floor(24 × 0.65)`. Preserve already-carried items when penalties later reduce capacity.
- Medical treatment remains **10 seconds per Medical Utility**, shortest deadline first, spillover and terminal waste. Projects alter new natural durations only.
- Quick Feet changes ground movement, including permitted sprint; no ladder speed, reach, acceleration or deceleration change. Fuel Tank Refitting changes 35/60 to **35/80**, not 55/80.

## 3. Owner map and proposed new files

The following existing owners were inspected at the pinned reference. Verify relevant local differences. New file names are proposed; preserve their responsibilities if a small alternative fits the existing code better.

| Files | Responsibility |
| --- | --- |
| New `gameplay/technical_room/project_catalog.gd` | Finite catalogue, stable IDs, provisional costs/durations and effect data. |
| New `gameplay/technical_room/technical_room_operations.gd` | Current Project attempt, contribution receipts, work/cancel/complete lifecycle, completion history and change notification. |
| New `gameplay/technical_room/technical_room_panel.gd` | Catalogue/details, selected consumable, preview, cancellation and Ledger view. No authoritative work timer or item ownership. |
| New `gameplay/technical_room/technical_room_snapshot.gd` | Focused Project-history/receipt validation; use the run's existing save flow. |
| New `gameplay/run/supply_ledger.gd` | Small run-wide aggregates and first-presentation evidence, independent of report unlock. |
| `gameplay/logistics_wing/wing_gameplay.gd` | Run construction/restore wiring, cross-consumer checks, frontage binding, panels and notices. |
| `gameplay/run/collection_timeline.gd`, `run_shell.gd`, `collection_goal_hud.gd` | Powered work boundaries, existing pause ownership, external status and close-stack behaviour. |
| Root `player_controller.gd`, `carried_items.gd` | Reach/fresh-input integration, effective ground speed/carry capacity, existing atomic selected-item consumption. |
| `gameplay/fuel/fuel_operations.gd`, `fuel_snapshot.gd`, `fuel_panel.gd`, `fuel_test_config.gd` | Capacity and historical receipt headroom; existing power permission; current-facing terminology. |
| `receiving/receiving_manager.gd`, `gameplay/logistics_wing/receiving/receiving_lift_cycle.gd`, `receiving_lift_phosphor_display.gd` | Effective queue limit/FIFO, first successful OPEN accounting, accurate capacity display. |
| `gameplay/expeditions/expedition_operations.gd`, `expedition_outcomes.gd`, `expedition_loadout.gd`, `expedition_acquisition.gd`, `expedition_config.gd`, `dispatch_panel.gd`, `expedition_snapshot.gd` | Effective draft/departure rules, deterministic acquisition/outcomes, saved commitments and previews. |
| `gameplay/medical/medical_recovery.gd`; `gameplay/kitchen/kitchen_operations.gd`, `kitchen_snapshot.gd`, `kitchen_test_config.gd` | New-admission recovery durations and newly issued Kitchen demand; historical validation. |
| `gameplay/disposal/incinerator_operations.gd`; `gameplay/run/run_snapshot.gd`, `run_save_service.gd` | Actual disposal Utility evidence, shared terminal ownership and versioned capture/validation/restore. |

### Interface contracts

Use the existing service conventions. The proposed Project owner surface is `preview(project_id: String, item: ItemInstance) -> Dictionary`, `contribute(project_id: String, carry: CarriedItems, expected: ItemInstance, has_access: Callable) -> Dictionary`, `cancel_current() -> Dictionary`, `has_completed(project_id: String) -> bool`, `has_spent_item(item_id: String) -> bool`, plus capture/restore, a `changed` signal and timeline boundary/progress methods. Match the local patterns if names differ; there must be one authoritative operation behind UI and tests.

The owner consumes the shared clock, bunker-power facts and cross-consumer identity checks. It produces durable accepted receipts, one current attempt, completion evidence and effective rules for consumers. A preview must carry no mutation. A contribution revalidates selection/access/Project identity at commit, including after an inspected catalogue entry changes.

Consumers obtain effective rules for their actual commitment boundary; completed flags alone are not sufficient historical evidence. Supply Ledger consumes successful presentation/consumption/disposal commits and exposes aggregates; opening a UI never owns accounting. Do not mutate global baseline constants or ItemDefinition Utility/Bulk to simulate upgrades.

## 4. Internal checkpoint A — Project operation, paused frontage and immediate benefits

**Deliverable:** A usable, persistent Project lifecycle with Fuel Tank Refitting, Carry Harness, Expanded Staging and Quick Feet functional. Remaining catalogue definitions are in place; the complete candidate is delivered only after B and C.

- [ ] Add focused lifecycle checks, then implement catalogue/Project ownership, whole-item funding, automatic start, forfeiture cancellation and completion. Each cancelled/restarted attempt must remain distinguishable so historical contributions keep their correct allocation and terminal identity.
- [ ] Add the Project owner to every existing cross-consumer `has_spent_item` guard. Use `CarriedItems.commit_selected_consumption`; publish receipt and accepted state before ordinary carrying notifications. Retain receipts after cancellation/completion.
- [ ] Integrate powered work into `CollectionTimeline` boundary splitting. Accumulate only the eligible active interval; preserve exact remaining work across outages. Include completion in next-boundary selection and no-progress detection. Test reserve exactly 30, just below 30, repeated refuelling and a single large time step crossing multiple boundaries.
- [ ] Bind the existing frontage, F open/close and fresh-E contribution. Add the catalogue, visible commitment/funding state, costs/time, selected-item credit/waste preview, cancellation warning and completion state. Use an existing-style layout readable at 1280×720 and 1920×1080, with scrollable catalogue/details as needed.
- [ ] Register a distinct Technical Room pause owner through `RunShell.request_pause`; let only the necessary UI input process during its pause. Close through the existing service layer. Release only this owner; preserve menu, zoning, loading or fault pauses and existing lift audio pause handling.
- [ ] Permit Project contributions/cancellation while this panel owns its pause and the frontage is valid. Require the appropriate topmost interaction: a cancellation confirmation or another blocking menu must not allow an E contribution through to the catalogue behind it. The existing Fuel/Medical `_has_access()` rejects `get_tree().paused`; do not copy that guard unchanged or globally enable all service transactions while paused. No positive game time advances inside the transaction.
- [ ] Make scrolling unambiguous: scrolling the catalogue/report must not also change the selected carried item. Keep numbered selection and a visible previous/next item control available; wheel selection may retain its usual behaviour outside UI scroll regions. Do not add a Start button or make ordinary catalogue selection a paid commitment.
- [ ] Add concise external HUD status and completion notice. Funding and power wait must be distinguishable from active work. All 13 entries remain inspectable; a stable alphabetical list is a suitable default. No visible cost-tier grouping.
- [ ] Apply immediate effects once at completion and restore them without multiplying twice. Derive capacity/speed from preserved base values. Update both the queue owner and its CRT/status/continuation limits; filling the new slot still admits the oldest eligible waiter.
- [ ] Establish versioned persistence with the new Project/Ledger fields. From unchanged schema 12 use **schema 13**; if the actual checkout has advanced, select the next coherent version and record why. Old save migration is unnecessary; retain incompatible snapshots and the normal New Run confirmation. Do not fabricate older Ledger history.

**Proof:** exercise first accepted versus rejected item, locked selection while browsing, 35/30 and 40/30 overflow, full-lane rejection, partial funding across Continue, cancellation and re-selection, exact automatic start, power pause/resume, paused clocks, fresh-key guards, and one-time immediate effects. Demonstrate a funded Project remains at zero work while the panel stays open. Save/Continue with 24 normal carrying capacity, Fuel above 60 and three deposited batches must validate legally. Continue restores service panels closed, without stale UI pause owners; New Run resets Projects, effects and Ledger history.

## 5. Internal checkpoint B — Benefits for future commitments

**Deliverable:** All eight remaining gameplay modifiers work through the existing systems and survive mixed pre-/post-completion history.

- [ ] Thread effective Expedition rules through loadout capacity, current/projected Dispatch preview, outcome resolution and ordinary/bonus acquisition. Apply them at successful departure. Preserve RNG rollback when staging fails, immutable committed manifests/outcomes and stale-dispatch revision checks.
- [ ] Refresh an already formed but undispatched paid draft when a relevant Project completes. Keep its accepted items/receipts and provision Bulk. Restoring a draft must not silently recreate its old `members × 23` capacity.
- [ ] Apply Minor Injury Care and Trauma Care when Medical creates a new patient at actual handover. Existing patients retain deadlines. An expedition dispatched before completion can legitimately receive the improved duration when admitted afterward. Preserve treatment receipts and exactly-once Ready release.
- [ ] Transform each newly drawn Kitchen proposal before ordinary cap clipping. Existing debt, grace, timing, cap and penalty remain. One obligation may contain additions from before and after Chef completion; preserve that distinction in validation.
- [ ] Extend deterministic replay and bounds checks using validated Project activation history/effective-rule evidence. Add mixed-history Continue fixtures with an old away expedition, an old patient, a newly admitted patient, an existing Kitchen obligation and new upgraded events.

**Commitment order:** at a shared active timestamp, settle earned Project completion before creating new departure/admission/request commitments at that boundary. Use the same ordering in runtime and validation. Already committed records are immutable, including any committed earlier in that timestamp; persist the effective rule identity/order needed to make that distinction deterministic. No elapsed-time epsilon or whole-frame drift should decide benefits.

### Concrete continuation hazards to address

The inspected source contains fixed baseline assumptions; a schema-number bump alone does not resolve them:

1. `ExpeditionSnapshot._valid_outcome()` re-runs `Outcomes.resolve()` with fixed coefficients. `_validate_loadout()` and journey return capacity independently assume `members × 23`. Replay each departure with its validated effective rules, including fit-filtered cargo. Dispatch preview also calls `Outcomes.effects()` directly. [R3]
2. `ExpeditionSnapshot._validate_medical()` reconstructs admissions through baseline `Medical.admit_injured()`, replays treatment and validates Ready chronology. Reconstruct each admission under its then-applicable duration, without rewriting earlier patient records or accepting arbitrary shorter deadlines. [R3]
3. Kitchen validation uses baseline 60–80 proposal bounds and unmodified first-event/lane limits; legitimate reduced totals can be 54–72. Validate the approved rounded transformation and mixed history, without merely weakening all bounds or reducing current debt. [R4]
4. Fuel validation replays every top-up against `Config.CAPACITY = 60`. Use capacity effective at that top-up, preserving 60-unit historical headroom and 80-unit later headroom. Project completion grants no reserve quantity. [R5]
5. `RunSnapshot` currently requires normal carrying capacity 22 and queue size at most 2. Derive their legal current limits from validated Projects; Kitchen penalties do not invalidate items already carried. [R2]

Validate Project identity, costs, funding history, completion uniqueness and earned powered time. Validate saved modifiers against lawful completion history; never trust arbitrary numeric bonuses from a snapshot. If Fuel-capacity history and Project work validation depend on each other, validate in explicit phases against the same candidate history and reconcile both before accepting the snapshot. Keep this a bounded extension of existing validation, not a new general replay engine.

**Proof:** use the exact examples in section 2, preserve baseline assertions with no Projects, and prove both old and new commitments survive Continue. Include an upgraded paid draft, an early Medical release used for another dispatch, a Kitchen obligation spanning completion, and full Protection/Hydration interactions. Preserve independent outcome streams and rejection/rollback semantics.

## 6. Internal checkpoint C — Supply Ledger and complete integration

**Deliverable:** The full catalogue and report work together in a normal New Run and Continue, with focused native evidence and aligned documentation.

### Ledger contract and source mapping

Accounting is active from **New Run**, before Supply Ledger completion. The Project unlocks a compact report in the Technical Room; it does not create/reset counters. Show eight category rows for **Received, Spent, Discarded**, with spending by destination accessible in the report. No charts, per-item browser, forecasting, export system or new journal is required.

| Ledger event/source | Required accounting |
| --- | --- |
| First successful fully OPEN lift presentation | Whole original batch, ordinary plus bonus, once by durable batch ID. Commit marker and totals after reveal succeeds and before ordinary observers can capture the new state. |
| Away, returned awaiting admission, deposited queue, active emergency wait/arrival/sealed/revealing cargo | Zero Received. Admission/handover is not presentation. |
| TAKE, shelving, partial unloading, batch retirement or restoration | No new Received. Retain full historical batch totals, including items already removed. |
| Fuel acceptance | `receipt.raw` Utility. Subsequent bunker burn is not another expense. |
| Expedition loadout acceptance | `receipt.raw`; count immediately. Moving receipts from draft to journey/dispatch must not add it again. |
| Medical acceptance | `receipt.raw` Medical Utility. Its `applied` and `wasted` fields are **seconds**, not Utility. |
| Kitchen acceptance | Existing receipt has Utility `applied + wasted`; it currently has no `raw` field. |
| Project acceptance | Full raw Utility, including partial funding and overflow. Cancellation/completion adds no second expense and no refund. |
| Incinerator destruction | Discarded only, using actual instance Utility. Current receipt needs a narrow addition of raw Utility and necessary instance evidence, including contamination. Zero-Utility disposal remains legal and still retains ownership evidence. |

Service waste is a subset of raw Spent. Consuming 12 Utility and applying 7 means **Spent 12, including 5 waste**, not 17 and not 5 Incinerator disposal. Rejected transactions add nothing. Authored starting stock is excluded from Received but can be spent/discarded. Do not label `Received − Spent − Discarded` as current stock; live collection-goal accounting remains authoritative.

`ReceivingLiftCycle._set_state(OPEN)` only succeeds after `reveal_active_batch()`; restore can reveal an already-OPEN batch separately. Use a deliberate successful-presentation hook with durable deduplication, not generic readout/carry notifications. `ReceivingManager` erases retired physical batches, while Expedition `journeys` retains the full manifests. Keep a small presentation marker in that surviving history or a batch-ID map; no second per-item Ledger history. A journey marked COMPLETE may still have hidden queued cargo because COMPLETE begins at handover. [R6]

- [ ] Wire accepted commit hooks and run construction/restore independent of unlock. Retain raw per-instance Utility where needed, including the narrow Incinerator receipt extension. Do not recompute all world stock every frame or duplicate the large item snapshot.
- [ ] Add Project receipts to the run's shared terminal-disposition map **before** `terminal.make_read_only()`. Reuse validated consumer receipts to check Spent and Discarded aggregates; validate Received against full presented manifests and presentation consistency. Preserve live/consumed exclusivity and duplicate/cross-service-spend rejection. [R2]
- [ ] Ensure OPEN/closing/retired presented batches retain evidence; away/waiting/queued/pre-OPEN batches cannot be marked as presented. Restore assigns history without replaying accounting callbacks. New Run clears it. Failed reveal leaves Received unchanged.
- [ ] Implement the report unlock/view and verify a late purchase exposes earlier activity. The view must not read hidden cargo totals or infer victory from future deliveries. Baseline goal totals, lift information and external Project status stay accessible without this Project.
- [ ] Complete normal F5 integration and F6 startup parity. Update current-facing Workshop/Salvager labels: Technical Room is now real; remove obsolete Salvager service promises and the misleading `Salvager offline` band label, while keeping the 45/30/15 thresholds and lighting values. Leave physical spur geometry, legacy node IDs and historical records intact; no broad `salvage_yield` catalogue cleanup.
- [ ] Run the agreed final affected checks, one consolidated contextual review and a native walkthrough; correct concrete feature regressions and rerun only affected proof. Then finish documentation and the local delivery described below.

**Proof:** accumulate history before unlock, then purchase late. Test a 40-Utility presented batch plus 60 hidden queued Utility: Received is 40. Repeat observations, partial TAKE, retirement and Continue must retain 40. Present the next batch to reach 100. Check each consumer, raw/waste units, cancellation, starting stock, contaminated/zero-Utility disposal and live goal independence.

## 7. Verification plan and review focus

Add focused tests in `tools/asset_pipeline/tests/` using existing harnesses. Suitable new names are `technical_room_operations_tests.gd`, `technical_room_continuation_tests.gd`, `technical_room_interaction_tests.gd` and `supply_ledger_tests.gd`; place assertions in an existing owner suite instead where that gives clearer coverage. Do not create parallel harness infrastructure or tests that merely mirror getter implementation.

### Five cross-cutting conditions to prove

| Condition | Expected outcome and owning checkpoint |
| --- | --- |
| Final payment while catalogue-paused; another pause owner exists | Project can become funded but earns no time; closing releases only its own pause. Fresh E cannot repeat or leak to world actions. A. |
| Project completes with a paid draft, away expedition and existing patient | Draft refreshes; old commitments remain exact; new departures/admissions use bonuses. B. |
| Completion/Fuel crossing/request/admission share a boundary | Deterministic ordering, correct powered interval and no zero-length loop; Continue reconstructs it. A/B. |
| Late Ledger unlock with partially unloaded or retired cargo | Full original presented manifest counted once; concealed cargo excluded and starting stock handled correctly. C. |
| Cancellation and several consuming services use item receipts | No live-plus-consumed item, duplicate spending, lost cancelled receipts, unit confusion or duplicate restoration. A/C. |

Retain no-Project baseline assertions and extend relevant existing suites:

- `expedition_outcomes_tests.gd`, `expedition_acquisition_tests.gd`, `expedition_operations_tests.gd`, `expedition_outcomes_continuation_tests.gd` for modifiers, draft state, exact commitments and Medical/personnel history.
- `medical_recovery_tests.gd`, `kitchen_operations_tests.gd`, `kitchen_continuation_tests.gd`, `fuel_operations_tests.gd`, `fuel_continuation_tests.gd` for affected math/transactions/history.
- `receiving_lift_cycle_tests.gd`, `collection_continuation_tests.gd`, `incinerator_operations_tests.gd`, `incinerator_continuation_tests.gd` for new capacity, presentation and disposal evidence.
- `collection_goal_tests.gd` and `wing_startup_parity_tests.gd` for unchanged victory accounting and playable entry parity. Run existing Medical interaction coverage if shared panel/input changes affect it.

Use focused subsets while editing and one final affected sweep. Capture logs and exit codes on the useful run; inspect diagnostics as well as PASS text. A confirmed new failure is actionable. Inherited failures remain attributed rather than suppressed or made a reason to reopen unrelated work.

Established invocation pattern, with the actual verified executable/checkout and isolated saves:

```powershell
$projectPath = 'D:/Godot Projects/Sorting-apoc-PROTOTYPE'
$godotExe = 'D:/AI Tools/Godot-4.7-Codex/Godot_v4.7-stable_win64_console.exe'
& $godotExe --headless --path $projectPath --script res://tools/asset_pipeline/tests/technical_room_operations_tests.gd
& $godotExe --headless --path $projectPath --script res://tools/asset_pipeline/tests/technical_room_continuation_tests.gd
& $godotExe --headless --path $projectPath --script res://tools/asset_pipeline/tests/supply_ledger_tests.gd
& $godotExe --path $projectPath --resolution 1280x720 --audio-driver WASAPI --script res://tools/asset_pipeline/tests/technical_room_interaction_tests.gd
```

These new test paths are planned outputs, not existing commands already executed. Reuse the current `--m1-save-dir` isolation pattern where applicable, checking how each harness accepts arguments. Keep logs/fixtures outside scanned production roots.

### Native proof and human walkthrough

Verify the actual Technical Room approach and reach, F/E/ESC behaviour, readable catalogue at both resolutions, normal lighting, visible material selection and non-overlapping scroll input. Confirm run/Expedition/Medical/Kitchen/Fuel/lift progress and audio pause while the catalogue is open, and resume coherently afterward. Confirm movement/ladder/service access after closing.

Exercise representative funding, overflow, cancellation, automatic work, power loss/restoration, completion, external status and Save & Exit/Continue using real carried-item pickups and native input. Use owner-level tests for exact probability/rounding coverage; distinguish that evidence from effects exercised natively.

Provide one isolated walkthrough launcher and a short checklist. Prepare legal test history using existing owners/test-clock facilities so the developer can inspect representative near-completion states and a late Ledger unlock without waiting through all 130 catalogue minutes. Never shorten production prices/times, award hidden free Projects in normal New Run, or hand-edit an invalid snapshot and call it continuation proof. A small fixture choice is acceptable if genuinely needed; no launcher per Project.

The existing certificate-store and Compatibility held-material messages, old launch-UID/46-host geometry assertions, Salvager travel probe and deferred Receiving 157-Bulk area/long-object cases retain their recorded limitations. Do not silently repair or erase them in this feature. Report any changed impact honestly. Large-stock save performance remains a separate future task. [R7]

## 8. Documentation and delivery

Fold documentation into this implementation, not a separate review milestone:

- Preserve the approved design as `docs/design_history/2026-11-19-technical-room-projects-decisions.md`, with its 19 November approval and rationale. Retain the approved companion's original status as dated provenance; the new entry records approval.
- Record the execution plan at `docs/superpowers/plans/2026-11-19-technical-room-projects.md` and maintain one result record at `docs/testing/2026-11-19-technical-room-projects-result.md`.
- Update the owning sections of GDD v0.16 and Systems MVP v0.5 DOCX masters with Project rules, provisional coefficients, Ledger cutoff, actual schema and implemented scope. Make the focused VDD v0.12 name/room-identity update and explicitly retain the undecided physical Salvager spur. Regenerate their Markdown companions and check affected rendered pages, references and pagination using established document tooling.
- Align current handoffs/indexes narrowly. Status at delivery is **implemented locally / awaiting developer walkthrough**, not human-promoted, published or closed. Preserve earlier accepted milestones, historical notes and deferred limitations. Do not fabricate a clean checkout or live GitHub publication.

Before delivery, perform one contextual review of the combined changed owners/callers against the approved contract. Resolve concrete correctness issues; limit any follow-up review to corrections. Documentation QA does not justify another unchanged-game sweep. Stop optional cleanup once the feature and relevant checks are sufficient.

The final Codex response should lead with the local playable result and provide:

1. Walkthrough launcher, selected fixture/start instructions and a concise human checklist.
2. Actual build/schema/branch state, all 13 Project dispositions, and whether the normal F5 build includes the feature.
3. Result record with commands, logs, representative panel/status/report screenshots, check outcomes and honest limits of native versus headless evidence.
4. Changed-file summary and confirmation that unrelated local placements, lighting, assets, historical backups and the Salvager spur were preserved.
5. Any unresolved blocker or inherited diagnostic, and the clear statement that publication awaits human acceptance.

Do not stop after adding the catalogue or writing another plan. Complete the authorized local feature. Escalate only a real access blocker, conflicting authoring change or design conflict that materially prevents the approved behaviour; choose ordinary helper names, layout details and safe local execution arrangements autonomously.

## Source references

All repository references below are pinned to the inspected publication. They establish existing owners, not results of this implementation task.

- **R1 — Current execution and preservation:** [Codex bootstrap](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/docs/CODEX_BOOTSTRAP.md), [working guidelines](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/docs/AI_WORKING_GUIDELINES.md).
- **R2 — Schema, carry/queue bounds and terminal ownership:** [run_snapshot.gd](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/gameplay/run/run_snapshot.gd).
- **R3 — Expedition replay and Medical reconstruction:** [expedition_snapshot.gd](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/gameplay/expeditions/expedition_snapshot.gd), [expedition_operations.gd](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/gameplay/expeditions/expedition_operations.gd).
- **R4 — Kitchen issuance and receipts:** [kitchen_snapshot.gd](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/gameplay/kitchen/kitchen_snapshot.gd), [kitchen_operations.gd](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/gameplay/kitchen/kitchen_operations.gd).
- **R5 — Fuel historical capacity:** [fuel_snapshot.gd](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/gameplay/fuel/fuel_snapshot.gd).
- **R6 — Presentation and surviving batch history:** [receiving_lift_cycle.gd](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/gameplay/logistics_wing/receiving/receiving_lift_cycle.gd), [receiving_manager.gd](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/receiving/receiving_manager.gd).
- **R7 — Existing execution pattern and inherited limitations:** [Medical result](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/docs/testing/2026-11-18-reactive-medical-treatment-result.md).

The approved companion supplies the complete design rationale. This brief supplies implementation ownership, checkpoint order, concrete integration risks and sufficient proof for the next human walkthrough.
