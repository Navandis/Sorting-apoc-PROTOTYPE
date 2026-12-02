# Sorting Apocalypse — current development state

**2 December 2026. Economic-cycle publication.** The developer accepted the provisional Kitchen settings and confirmed shorter travel in the compact wing. The published gameplay includes 13 Technical Room Projects and Supply Ledger. F pauses the Project catalogue. The Kitchen panel stays live. Schema 13 uses Kitchen configuration revision 3. Older settings require a confirmed New Run, which retains the incompatible file. [Economic-cycle checkpoint and playtest](testing/2026-12-02-economic-cycle-checkpoint.md)

**15 November 2026. Compact bunker layout — HUMAN-ACCEPTED / PUBLISHED / CLOSED IN ITS BOUNDED SCOPE.** GDD v0.16 remains the intended-gameplay authority. [Acceptance and main verification](design_history/2026-11-15-compact-bunker-layout-acceptance-and-publication.md) · [Roof-off north-up overview](design_history/media/2026-11-15-compact-bunker-layout-north-up.png)

The developer promoted the Expedition iteration after more than two hours of play and subsequently published it on 14 November. The accepted scope includes full-catalogue acquisition, five provision effects, injury, recruitment, Medical-owned natural recovery and schema 11 with provisional settings. Read-only GitHub verification found `main` at `d242de49441b410c4abb88ab4f7b61971b6424d1` with the real Expedition configuration. [Publication and handoff alignment](design_history/2026-11-14-publication-and-layout-handoff.md) qualifies older dated local/pending notices. [Decision record](design_history/2026-11-13-expedition-outcomes-and-provisioning-decisions.md) · [Technical result](testing/2026-11-13-expedition-outcomes-and-provisioning-result.md)

**18 November 2026. Reactive Medical treatment — HUMAN-PROMOTED / PUBLISHED / CLOSED IN ITS BOUNDED SCOPE.** Medical established schema 12. [Reactive Medical treatment result](testing/2026-11-18-reactive-medical-treatment-result.md)

## 1. At a glance: approval is not implementation

| Area | Current disposition |
| --- | --- |
| GDD v0.16 | **APPROVED IN ITS ENTIRETY** by the developer. Single current authority for intended gameplay, with its provisional and open classifications retained. |
| Technical Room Projects | Published with the economic cycle. Project-specific verification is recorded in the [19 November result](testing/2026-11-19-technical-room-projects-result.md). |
| Collection foundation | **HUMAN-ACCEPTED / PUBLISHED / CLOSED IN ITS BOUNDED SCOPE.** [Result and developer acceptance](testing/2026-11-07-continuous-run-collection-goal-result.md). |
| M1 / M2 / M3 / M4 | **HUMAN-PROMOTED / PUBLISHED / CLOSED**, each in its accepted bounded scope. No acceptance, publication or re-review backlog is reopened. |
| Expedition-to-Storage Loop | **HUMAN-ACCEPTED / PUBLISHED / CLOSED IN ITS BOUNDED SCOPE.** [Technical result and developer acceptance](testing/2026-11-08-expedition-to-storage-loop-result.md). M5’s former combined daily scenario is historical. |
| Expedition outcomes and provisioning | **HUMAN-PROMOTED / PUBLISHED / CLOSED IN ITS BOUNDED SCOPE.** Established schema 11. Iteration values remain provisional. [Developer acceptance](testing/2026-11-13-expedition-outcomes-and-provisioning-result.md) |
| Reactive Medical treatment | Promoted and published on 18 November. Whole-item treatment and receipt-backed continuation established schema 12. The rate remains provisional. [Reactive Medical treatment result](testing/2026-11-18-reactive-medical-treatment-result.md) |
| Compact bunker layout | All nine geometry slices are human-accepted. The four-gallery layout, service access and unchanged functional storage are the working baseline. [Acceptance and main verification](design_history/2026-11-15-compact-bunker-layout-acceptance-and-publication.md) · [Nine-slice technical result](testing/2026-11-14-compact-bunker-layout-result.md) |
| Incinerator and Deliberate Disposal | **HUMAN-PROMOTED / PUBLISHED / CLOSED IN ITS BOUNDED SCOPE.** [Technical result and developer acceptance](testing/2026-11-08-incinerator-deliberate-disposal-result.md) |
| Continuous Kitchen | **HUMAN-PROMOTED / PUBLISHED / CLOSED IN ITS BOUNDED SCOPE.** Introduced schema 8. [Developer acceptance and close-out](testing/2026-11-09-continuous-kitchen-service-result.md) |
| Fuel Reserve and Emergency Freight | **HUMAN-PROMOTED / PUBLISHED / CLOSED IN ITS BOUNDED SCOPE.** Introduced schema 9. [Fuel technical result and developer acceptance](testing/2026-11-11-fuel-reserve-emergency-freight-result.md) · [Fuel decisions](design_history/2026-11-11-fuel-reserve-and-emergency-freight-decisions.md) · [Implementation plan](superpowers/plans/2026-11-11-fuel-reserve-emergency-freight.md) |
| Receiving mixed stacking | **HUMAN-APPROVED / PUBLISHED / CLOSED IN ITS BOUNDED SCOPE.** Introduced schema 10. Includes the approved Fedora revision. [Technical result, acceptance and publication](testing/2026-11-13-receiving-mixed-stacking-result.md). |
| ADR cycle | Parked historical design, preserved for deliberate reuse or a possible survival mode. Not the current economy or immediate design priority. |
| Implementation checkpoints | Foundation `a1d1db4494347e0dfb4dfb653ed71b2abaf76ce5`, expedition implementation `66a7f863e5cf6f2f2c9e8f7f34de99885fa76612` and technical verification `11f95354119058fe2ec90796d09e2c28c046a885`. [Foundation closure](testing/2026-11-07-continuous-run-collection-goal-closure.md). |
| Publication | M4 acceptance is pinned at `c9f9417a97cf65ef416c58189ca1f741b6a90406`. The collection foundation, expedition loop, furniture collision repair, Incinerator and Continuous Kitchen are published on main. On 8 November 2026, `git ls-remote` verified `origin/main` at the repair acceptance commit `de6b9bd7102e555b46a45f6733d9e7669db5d3b5`. On 11 November 2026, GitHub main was verified at `a19636df5df5169cd4c2e41b80f0986c78f7a83b` for Fuel and the Dispatch repair. On 13 November 2026, `git ls-remote` verified the Receiving and Fedora code publication at `ed521a2a0cea5ba829430bf04c8046eed1e79f0a`. On 14 November, ChatGPT read-only GitHub verification found Expedition publication at `d242de49441b410c4abb88ab4f7b61971b6424d1`; the developer separately reports local/remote alignment. |

This file replaces current-facing routing, not historical evidence. The later [MVP/VDD compatibility completion](testing/2026-11-07-mvp-vdd-compatibility-consistency.md) records both targeted master edits and their checks; it does not change the implemented checkpoint. The [approval record](design_history/2026-11-07-gdd-v0.16-approval-and-authority-transition.md) records this task. The complete [pre-adoption CURRENT_STATE snapshot](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/c9f9417a97cf65ef416c58189ca1f741b6a90406/docs/CURRENT_STATE.md), dated validation reports and prior masters remain available. Their then-pending statements do not undo later promotions.

The verified 2 December gameplay commit is [5f039e2aa699ed4fafc5318107b3bec1006f1088](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/commit/5f039e2aa699ed4fafc5318107b3bec1006f1088). The repository may advance after manual provision. Verify its actual ref and relevant changes before execution; the SHAs above are evidence anchors, never reset targets. Do not create a housekeeping commit merely to remove a time-local pre-publication qualification.

## 2. Authorities and source roles

Read [AI_WORKING_GUIDELINES](AI_WORKING_GUIDELINES.md), this record, [README](README.md), then targeted owning sections. [CODEX_BOOTSTRAP](CODEX_BOOTSTRAP.md) supplies execution safeguards; the [current conversation bootstrap, revised 14 November](Sorting_Apocalypse_Bootstrap_Prompt_Next_Session_07Nov2026.md) replaces the 25 October handoff for new ChatGPT sessions.

| Source | Authority and limit |
| --- | --- |
| [GDD v0.16 DOCX](Sorting_Apocalypse_Preliminary_GDD_v0.16.docx) / [generated reading copy](readable/Sorting_Apocalypse_Preliminary_GDD_v0.16.md) | Current intended collection-and-organization game. Governs replacements and explicit open mechanics. |
| [Systems MVP v0.5](Sorting_Apocalypse_Systems_MVP_Foundation_Design_and_Progress_v0.5.md) | Accepted implementation/contracts/progress and CF-01–CF-24 evidence. Its obsolete forward gameplay instructions are superseded where v0.16 changes them. The dated 7 November compatibility update now reconciles its current direction and future-work wording; implementation, milestones and attributed evidence are preserved. |
| [VDD v0.12](readable/Sorting_Apocalypse_Visual_Design_Direction_v0.12.md) | Visual/material authority and accepted compact layout. VDD v0.11 retains its historical compatibility record. |
| [Findings v0.14](readable/Sorting_Apocalypse_Prototype_Findings_v0.14.md) | Historical prototype evidence, not active progress tracking. |
| [Approved pivot record](design_history/Sorting_Apocalypse_Design_Pivot_Record_05Nov2026.md) | Rationale/provenance. Its team-tabs passage is superseded by the approved single-current-team addendum in v0.16. |
| [Approved ADR archive](design_history/Sorting_Apocalypse_ADR_Design_Archive_05Nov2026.md) / [GDD v0.15](readable/Sorting_Apocalypse_Preliminary_GDD_v0.15.md) | Historical survival design; not parallel current requirements. |

DOCX masters govern; Markdown is generated. Approval of the whole document does not convert DIRECTION, PROVISIONAL, OPEN or HISTORICAL entries into fully specified mechanics. Undefined post-pivot behavior must not be supplied from old survival rules. Code establishes actual behavior, not automatic design intent.

## 3. Target design changes that affect further work

The purpose is to restore collecting, hoarding and organizing as the main experience. Supporting services and expeditions should make physical sorting more meaningful, not replace it with a survival simulator. The old day-count goal repeatedly demanded enough consumption to keep survival challenging, undermining resident stock and storage pressure. The approved pivot changes that objective rather than extending the parked ADR repair.

| Subject | Approved v0.16 rule or explicitly qualified direction |
| --- | --- |
| Victory | Eight simultaneous **live** qualifying stored-Utility totals; immediate success, no hold interval or permanently banked category. 2,000/category is illustrative. |
| Eligible stock | Valid player storage only. Sorting table, carried items, lift/deposited/waiting cargo and expedition commitments do not count. No requirement to clear requests or other inventory before winning. |
| Storage experience | Substantial hoard, uneven category accumulation and useful disposal choices. Roughly 80% occupancy is an aspiration, not a second objective or verified balance. Preserve maneuvering room and assisted placement. |
| Run/time | Active real-world completion time, no calendar/day cycle, no completion deadline or designed terminal failure. Continue after victory or begin an independent run. |
| Pause | ESC, launch, offline, zoning and the Technical Room catalogue pause the shared clock. Kitchen, Dispatch, Fuel and the Incinerator panel and warning stay live. Time acceleration is set aside. Platform timing and modal edges remain open. |
| Incinerator | Available from the start at every Fuel reserve tier. F opens the local panel. A distinct E destroys one eligible carried item without output. The live first-use warning is consumed when shown. See GDD §15.3. |
| Items | Eight shared categories, no first-release dual/multi-use category profiles. Definitions stay stable; buffs affect composition or systems, not silent item Utility/Bulk rewrites. |
| Preparation | One current team: choose 1–4 Ready scavengers, equip/select destination, explicitly dispatch; optionally repeat consecutively. No prebuilt roster, preparation tabs, parallel prepared loadouts or full-loadout auto-send. |
| Destinations | Twenty-eight unordered pairs. Dispatch requires two affinities and an available pair. A destination is occupied only while its expedition is away. |
| Receiving | One exact ordinary-plus-bonus manifest moves through oldest-first admission to one active and two baseline deposited slots (three with Expanded Staging). Healthy originals and recruits become Ready on admission. Injured originals enter Medical. Empty returns hand over outside the lift. |
| Requests | Kitchen §12 specifies cumulative bounded Food and Hydration demand, active-time grace, proportional carrying relief and sprint restoration on clearance. Fuel uses the separately approved reserve and emergency freight rules in GDD §14. Victory has no service requirement. |
| Medical | Light and Severe patients recover independently in 120 and 300 active seconds from handover. A selected Medical item shortens current deadlines shortest-first, with spillover and terminal waste. The starting conversion is 10 active seconds per Medical Utility. |
| Progression/layout | Four-gallery working layout accepted. All installed storage from the beginning remains favored. The thirteen optional Projects are installed locally. Release capacity, population pacing and Training retain separate scope. |
| Information | Goal progress is baseline, never upgrade-gated or disabled by penalties/events. Journal/notification/overview roles survive; a daily report does not. |

Read the GDD for the actual detail and source distinctions. This table is routing, not a substitute specification. No code change follows from it without an agreed task.

## 4. Playable expedition loop

Normal F5 entry is `res://gameplay/run/run_shell.tscn`. New Run starts with the authored loose stock and eight Ready scavengers. Aim at Dispatch and press F to prepare a crew with 23 ordinary Bulk per member. Food, Hydration, Protection, Weapons and Morale change that crew's outcome. The HUD tracks six authored primary Utility per category and records the first simultaneous completion. The run continues afterward.

Open Medical with F at the Supply Anteroom frontage. Select a carried item with the wheel or number keys and press a fresh E to spend it. The preview shows applied seconds, waste and how many patients would become Ready. The result stays visible when the Ward empties. ESC closes Medical first.

In the local build, aim at the Incinerator at the end of the utility spur and press F to inspect the selected carried item. Press E to attempt destruction. On first valid use, choose Back or Continue in the live warning.

Aim at the Kitchen frontage off Gallery B and press F. Use the wheel or number keys to inspect a carried item, then a distinct E to supply it. Kitchen opens on its own active-time schedule. At the 105-Utility cap the 35% loss leaves 14 of 22 normal Bulk. Overdue demand stops sprint until both lanes clear.

Aim at the existing electrical cabinet right of the Receiving shutter. F inspects and a distinct E supplies the selected carried Fuel. The reserve starts at 55/60 and consumes one Utility per 30 active seconds. Below 15, each eligible delivery waits 60 active seconds before ARRIVAL. [Fuel technical result and developer acceptance](testing/2026-11-11-fuel-reserve-emergency-freight-result.md)

The published Technical Room build uses schema 13 under `user://saves/collection/`. Ordered treatment receipts preserve consumed items and reconstruct effective recovery and Ready availability from handover. Continue starts with service panels closed. Confirmed New Run repoints the slot and keeps incompatible snapshots, including schemas 11 and 12. Save & Exit, 60-active-second attempts and first victory use the existing service. [Reactive Medical treatment result](testing/2026-11-18-reactive-medical-treatment-result.md)

Standalone F6 retains the authoring palette and canonical UID `uid://bljf1nlhijej`. The [original expedition result](testing/2026-11-08-expedition-to-storage-loop-result.md) preserves the superseded mechanical pool and its original acceptance; the [current outcome result](testing/2026-11-13-expedition-outcomes-and-provisioning-result.md) records full-catalogue behavior and the later human acceptance. The [accepted foundation result](testing/2026-11-07-continuous-run-collection-goal-result.md) preserves the exact two-haul fixture evidence.

Stage A catalogue reuse and Stage B geometry-measurement reuse remain part of the accepted historical evidence.

## 5. Retained physical and continuation contracts

Physical items retain one durable `ItemInstance` identity and one authoritative owner. Definitions supply authored data; WorldItem/held/HUD representations do not create extra ownership. Accepted submission, TAKE, storage placement and conversion boundaries must be atomic, including rejected and stale interactions. Carrying mutation notifications alone are not a successful consumption receipt.

Collection Continue restores exact stock, player/camera/ladder pose, selected carried item, zones and disabled cells, stacks, reserved cells, orientations, Receiving state, expedition commitments, active time and completion. It restores committed ownership and placement before play resumes. Stored orientation is restored rather than recomputed from changed unit Front. A failed load does not create a new run; failed Save & Exit does not abandon the active state.

One coherent logical time source remains useful even though calendar days are removed from target gameplay. Presentation may reconstruct approximately without changing logical deadlines or accumulating load drift. Nested pause ownership must not release another active pause. M4’s midnight/report semantics remain evidence of its fixture, not successor requirements.

The inherited 2–3 second durability aspiration remains future work. The collection foundation used ordinary schema-5 continuation. Warning display and destruction are preserved by the next successful ordinary save. M4 saves stay in their existing namespace for historical preservation.

## 6. Storage, catalogue and developer authoring

Promoted foundations include representative carrying/storage/retrieval, zoning, support stacking, canonical pose and unit orientation, the shelf-empty ModularRack grammar, selected fixed ladders and the Gallery B rack/ladder bridge. They are not pending milestones.

Automatic storage searches matching category then General, preferring compatible stacks within each tier; erased cells are disabled. Manual placement may ignore category mismatch but not disabled cells. Zoning does not move existing objects. Unit-owned Front and ItemDefinition canonical +Z Front are distinct from the separate 90-degree packing turn. Stack headroom is 95%; singletons use full physical clearance. No arbitrary floor dropping, general rigid-body piles, multi-column support packing or automatic global repacking is introduced.

The saved `DevelopmentSetup/SeedItems` palette in `wing_gameplay.tscn` remains the authoring authority, distinct from the frozen M4 starting manifest and fixed twelve-host regression fixture. The wing has 44 ordinary functional storage surfaces, including eight temporary four-level modular racks with independent ladders across Galleries A–D. Receiving-private surfaces do not add ordinary player storage.

Developer authoring owns furniture, placement, dimensions, per-edge insets, level distribution, Front and ladder access. Judge visibility, reach, lighting, obstruction and approach together. Open modular shelves are the backbone; deep wall storage and opaque units have context-specific limits. The 1.80 m camera and 2.8 m ceiling observations were trials, not production changes. Fixed ladders do not authorize jumping, general climbing, sliding ladders, fall systems or shelf-top traversal. Full 0/90/180/270 display rotation and crouch remain separate questions.

Current physical approvals cover scale, pose/+Z Front, Footprint and support roles for 167 active definitions. Exactly twelve later additions, `loot_000163`–`loot_000174`, retain saved Auto Stack Group None with separate review approval pending. Do not call the whole physical-metadata gate closed. Approved groups are `boxed_food`, `flat_media`, `medical_boxes`, `round_cans` and `folded_clothing`; the latter applies exactly to 152–155 without bypassing fit/support/clearance.

Retired IDs stay reserved and excluded: `loot_000005`, `000023`, `000024`, `000034`, `000036`, `000037`, `000042`. Old Gloves 034/Pants 036 are retired, not repaired; active Leather Gloves 173 and Rubber Wellies 174 are distinct. `loot_000019` is Cola Can, Hydration +3. Preserve source-confirmation history for 008/009/010/043/044 and accepted scale factors 025 = 1.50, 027/075/129/141 = 1.20. Intentional Footprints 027 = 1×1, 154/155 = 3×4, plus top-up overrides 163 = 13×5, 166 = 3×2 and 168 = 3×3 retain their accepted overhangs and warnings.

The approved Fedora Hat (`loot_000172`) uses absolute visual scale 0.897, Footprint 3×3×1 and Bulk 2 on main. The 12 November catalogue and loadout workbook preserve their original extraction. The v0.2 loadout revision uses the approved Fedora and the same now-implemented provisional 23 Bulk per scavenger and lane targets. [Fedora adoption and evidence](testing/2026-11-13-receiving-mixed-stacking-result.md#13-november-2026-developer-acceptance-and-fedora-adoption)

Use the existing workbench `res://gameplay/dev/item_storage_pose/item_storage_pose_authoring.tscn` and recorded dependency chain Scale → Pose → Footprint → Stack Role → Auto Group. Review metadata is evidence, not runtime loot eligibility. Preserve saved human `.tres` fields; do not derive new values or Footprints from mesh size just because the goal changes. P01 remains historical/proposed; no formula regenerates the accepted 167 rows automatically.

## 7. Receiving: baseline machinery versus changed policy

The stationary deck/bay/permanent barrier and moving shutter remain accepted. Only fully OPEN enables targeting and TAKE. The cycle is:

```text
SEALED_EMPTY → ARRIVAL → SEALED_READY → REVEALING → OPEN → CLOSING → SEALED_EMPTY
```

OPEN waits for every active item to be successfully removed. Last TAKE starts closing, approximately 3.40-second contact, reverberation/latch and the full cue. Retirement, FIFO promotion and resulting new admission follow complete outbound turnaround. IDLE during outbound is not a free lift. There is no call button, player close/confirmation or automatic unload timer.

Exact outcome content belongs upstream. Receiving may arrange/present but may not add filler, omit awkward items, replace, reroll or bias a haul. Content and accepted placement commitment remain distinct. Repeated seeds do not reuse item identity. Private surfaces are TAKE-only: no PUT, zoning, labels, manual placement, ordinary storage registration, grid or fixture prompt. Front crates/rear pallets and legal stack TAKE/compression remain; no fixture starts empty and emptied fixtures remain through retirement.

The published implementation uses the exact BARE production route. Receiving tries legal same-group appends first, then legal mixed top-appends, then empty placement within the applicable surface routing. The saved commitment records which removed items served as bases so Continue can restore the same compacted position. Schema 10 introduced this removal history and the revised physical-content fingerprint. Schema 13 retains these contracts and prior incompatible save files.

The developer deferred the canonical 157-Bulk meat-and-mice area overrun and the long-object failure at the planner's attempt limit. The exact witnesses remain available for later targeted work. Keep exact cargo and safe rejection when preparation fails. Any player-facing fallback needs its own decision.

**Published collection/Receiving foundation:** one active plus two deposited FIFO batches and oldest-first upstream admission through `AwaitingLiftAdmission`. Waiting commitments persist across play and continuation.

**Expedition handover.** Destination occupancy ends on return. On admission or empty return, healthy originals and recruits become Ready and injured originals begin natural recovery. [Expedition decisions](design_history/2026-11-13-expedition-outcomes-and-provisioning-decisions.md)

The curved CRT is live and read-only with STATUS, DECK and QUEUE. It shows normal green and emergency orange mode text, plus WAITING and a countdown for an admitted load before ARRIVAL. QUEUE 00–02 counts deposited waiting batches. The separate expedition display lists Away and Awaiting Lift crews. The 704×400 viewport, Surface 1 binding, fonts, mounting and subdued bezel are accepted. W1 is amber during arrival, staging and reveal, green when OPEN, and off during closing and idle. The emergency-stop control remains decorative.

## 8. Spatial, art and source safeguards

The accepted builder and saved scene govern current geometry. The compact layout translated Receiving and Dispatch 6.75 m east as one installation. The table records current world coordinates and the retained room and lift contracts. C1/Stage C and EAF1–EAF5 remain promoted in their recorded scopes; C1A remains parked/unpromoted, and irregular frozen piles remain rejected production research.

| Current authored reference | Value / preservation boundary |
| --- | --- |
| Receiving | 8.00 × 7.50 m / 60 m² nominal; clear 7.70 × 7.20 m; floor Y 0; height 4.20 m; thickness .30 m. World nominal X −29.25…−21.75, Z ±4. |
| Dispatch | 6.50 × 3.50 m nominal, clear about 6.20 × 3.20 m; 2.40 m doorway. Furnishing not finalized. |
| Backlog opening | X −21.75, centered Z ±1.42; 2.84 × 3.40 m. Geometry resolved; walking material remains adjacent work. |
| Lift transforms | ReceivingLiftInstallation root (9.75, 0, 0). ReceivingRuntime root (−30.66487, 0.82, 0) retains the authored nonuniform basis. Preserve manual installation nodes, cage/shaft overrides and barriers. |
| Shutter | Closed Y .086, open marker 3.1416707; art collisionless, actual TAKE gated separately. |
| MainDeck | 3.30 × 2.00 m / 33×20 cells at .10 m; revision 4, layout_version 3. Support about 3.441×2.100 m; side margins .0705 m, front/rear about .05 m. |
| Reaches | Receiving fixture TAKE 3.4 m; loose 1.4 m; ordinary storage/manual 2.3 m. No proof-only 3.5 m override. |
| Materials | Active P05_C02; reinforced-concrete shaft `eaf3b_1beac3a311a480af8844ea89`, 3 m/repeat. P01_C02/P05_C03 and Dirty Concrete wall/shaft directions are historical. |

`wing_environment.tscn` disables ambient and hides KeyLight; `receiving_lighting.tscn` owns practicals and ceiling bounce, with saved `wing_gameplay.tscn` human overrides taking precedence. Reviewed G1/G2 values 2.60/(1,.84,.68), T1/T2 .75/.85/(1,.91,.77), bounce .45/(1,.88,.75), five shadowed sources plus non-shadowed W1 and one .30 UPDATE_ONCE reflection probe remain adjustable baselines. The probe center is now (−28.075, 2.10, 0) in world space. W1’s saved range 2.5 m versus coordinator 1.8 m and retained attenuation −.5 is disclosed, not automatic permission to retune.

Preserve coalesced batch/TAKE/settled-shutter reflection refresh ownership, current emitter/lens states and authored audio. Human art at `9ede796` has eleven scalar instances plus one conventional OilStain; the original 18-layer snapshot is not a restoration quota. Removed monitors, `ReceivingInfrastructure`, seven Codex Road Dust placements and `receiving_finish_pass.tscn` remain retired. Retained hidden alternatives stay collisionless. Move/refit mapped movement proxies deliberately when authorized visuals change; visibility alone does not control collision. The independent emergency-stop plaque is retained.

Use the promoted structural/material/wear/lighting owners, UV-default workflow and guarded EAF3/EAF4 sources. EAF3 uses the configured `D:\AssetPipeline\KitBash_repository`; EAF4 uses `D:\AssetPipeline\EAF4_repository`, verified locally before use. No alternate-root searches, licensed-binary staging or new redistribution assumptions. EAF4’s eleven conventional presets and sixteen scalar patterns (eleven opacity.red/five roughness.red) have separate scopes; scalar roughness inputs do not authorize substrate roughness/normal changes. Modulation remains limited to approved soft Leakage effects. Source approval is not room placement approval.

Ordinary appropriate light/wear/furnishing tuning needs version control and focused review, not automatic reopening of C1/Stage C or a new three-master cycle. Major spatial or policy changes require their own scope. Dispatch spill, neighboring room lighting and the sill material remain unimplemented/unfinished where recorded.

## 9. Known debt and carry-forward interpretation

Systems MVP §16 remains the full CF-01–CF-24 register. This entry-point update does not erase technical debt or approve every obsolete future mechanic listed there.

| Scope | Current interpretation |
| --- | --- |
| CF-01–CF-04 | Preserve bounded lifetime repair, ordinary continuation, durable run identity and transaction-boundary evidence. Broader delivery limits remain. |
| CF-05 | Admission/fairness/ownership survive. The archived M4 evidence includes the old midnight rule. |
| CF-06–CF-12 | Retain current interfaces/art evidence and renderer/content/ergonomics debt. No fresh fixes or approvals are claimed. |
| CF-13 | Continuous durability remains future and must use coherent existing ownership. |
| CF-14–CF-15 | Real Expedition outcomes and Medical-owned natural recovery are human-promoted, published and closed in their bounded scope. The developer accepted reactive treatment on 18 November. Release tuning and long-run population pacing remain open. |
| CF-16–CF-17 | Single-item Incinerator disposal is accepted. Continuous Kitchen is human-promoted, published and closed. GDD §14 governs the Fuel slice. All 13 Technical Room Projects and Supply Ledger are implemented and published. Other conversions, labels and release progression retain separate scope. [Developer acceptance and close-out](testing/2026-11-09-continuous-kitchen-service-result.md) |
| CF-18–CF-19 | Preserve explicit interaction deferrals; economy, loot bounds and routes now serve the collection objective. |
| CF-20–CF-24 | Retain adjacent art work, measured limitations, saved/runtime distinctions, authoring and source/license safeguards. |

Known remaining items include CF-07 held-material diagnostics, Windows certificate-store diagnostics, Pickaxe 108 co-located LOD, twelve pending Auto Stack Group approvals, loading investigation, baseline cross-wing awareness, final furnishing/interface work and continuous durability. Historical reflection costs (~3.56 s cold addition, 125–132 ms first cargo, 8–10 ms later on the measured machine), unrelated `gallery_a_fixture_front` failure, tolerated residual shadow and unexplained .30/.40 comparison retain their original evidence limits. Unrun editor captures remain unrun. No universal error-free or release-performance claim is made.

**Dispatch repair.** **HUMAN-ACCEPTED / PUBLISHED / CLOSED IN ITS BOUNDED SCOPE.** [Dispatch repair result](testing/2026-11-11-dispatch-no-ready-repair-result.md)

The old Fuel/locker maintenance, EAF1 WallGrazing repair, R-01–R-03 and bounded M1 R-04 repair are completed, not recurring work orders. New credible defects can receive focused repair without repeating the entire engineering audit.

## 10. Execution and next-work boundary

The developer accepted all nine compact-layout slices on 15 November 2026. The asset-equipped authoring checkout is `D:/Godot Projects/Sorting-apoc-PROTOTYPE`. F5 starts the continuing run with schema 13.

The accepted wing runs from Receiving and Dispatch through shortened Backlog and Sorting into Main Storage. A–D remain, including the shared A/B circulation and C–D link. Medical and Kitchen have separate approaches, the Technical Room leads west to the retained Salvager spur, Incinerator branches directly south from Main Storage, and the straight 3 m eastern link reaches Bunker Ops. The working Fuel cabinet is in Receiving.

The current roster is 11 qualifying units, 44 surfaces, 8,643 cells, eight independent ladders, four Sorting tables and 44 seed hosts and registrations. [Nine-slice technical result](testing/2026-11-14-compact-bunker-layout-result.md) · [Roof-off north-up overview](design_history/media/2026-11-15-compact-bunker-layout-north-up.png)

Use the accepted scene as the baseline for later materials, lighting, furnishing and focused playtest adjustments. Starting stock, final capacity, progression, integrated economy and remaining service mechanics retain separate scope. Further work begins with an agreed brief.

The earlier Expedition retest used a separate local copy. The layout authoring and accepted scene are at the asset-equipped path above on `main`. Verify the branch, editor state, asset/import links and Godot executable before later work. The approved engine baseline is Godot 4.7 Compatibility with Jolt.

No reset, stash, clean, force-push, rebase/squash, branch/worktree deletion, untracked staging sweep or ignored-asset cleanup is authorized. Preserve local evidence and human `.tres`/scene edits. A remote clone is not a runnable licensed-art backup. Git ignore is not Godot scan exclusion: keep checkpoint scenes with production UIDs and duplicate global classes outside scanned paths. Preserve startup parity checks and avoid concurrent Godot/import writers on one mutable checkout.

The developer accepted the [expedition loop](testing/2026-11-08-expedition-to-storage-loop-result.md) in its bounded scope. The [furniture movement collision repair](testing/2026-11-08-furniture-collision-repair-result.md) was accepted by the developer after an in-game retest on 8 November 2026 and is closed in its bounded scope. GDD §14 resolves first-slice Fuel rules under O-06. GDD §13 and O-07 record independent natural recovery and the accepted treatment rule. Treatment balance remains provisional.

## 11. Focused evidence navigation

| Topic | Existing record |
| --- | --- |
| M1 / M2 / M3 | [M1 Medical](testing/m1-persistent-medical-validation-2026-10-16.md), [M2 clock/midnight](testing/m2-day-clock-midnight-validation-2026-10-17.md), [M3 Kitchen](testing/m3-kitchen-meal-service-validation-2026-10-17.md). |
| M4 and publication | [Loadout acceptance](testing/m4-expedition-loadout-validation-2026-10-24.md), [publication](testing/m4-publication-2026-10-25.md), [document semantic reconciliation](testing/m4-documentation-semantic-reconciliation-2026-10-25.md). |
| Catalogue | [155-item close-out](testing/pre-m4-catalogue-expansion-validation-2026-10-20.md), [twelve-item top-up](testing/pre-m4-catalogue-topup-validation-2026-10-24.md). |
| Performance / UI | [Stage A](testing/m4-startup-catalogue-reuse-validation-2026-10-25.md), [Stage B](testing/m4-geometry-measurement-reuse-validation-2026-10-25.md), [final UI](testing/m4-ui-refinements-validation-2026-10-25.md). |
| Storage / ladder | [Orientation](testing/storage-unit-orientation-zoning-validation.md), [canonical pose](testing/canonical-item-storage-pose-validation.md), [fixed ladder](testing/fixed-ladder-proof-validation.md), [wing integration](testing/wing-modular-rack-ladder-integration-validation.md), [ergonomics](testing/shelf-ceiling-ergonomics-comparison.md). |
| Receiving | [Deterministic presenter](testing/receiving-deterministic-deck-presenter-validation.md), [freight fixtures](testing/receiving-functional-freight-fixtures-validation.md), [single-cycle](testing/receiving-stage-c-single-cycle-validation-2026-10-12.md), [two-batch](testing/receiving-stage-c-queued-deliveries-validation-2026-10-14.md), [Awaiting Lift closure](testing/receiving-stage-c-awaiting-lift-validation-2026-10-14.md). |
| Current physical envelope / art | [Lift/deck](testing/receiving-c1-lift-enclosure-deck-closeout-2026-10-01.md), [compact retrofit](testing/receiving-c1-compact-retrofit-closeout-2026-10-03.md), [dressing/proxies](testing/receiving-c1-set-dressing-collision-closeout-2026-10-09.md), [C1 closure](testing/receiving-c1-human-promotion-documentation-closeout-2026-10-11.md), [intentional lighting](testing/receiving-intentional-lighting-candidate-2026-10-13.md). |
| Deliberate disposal | [Incinerator technical result and developer acceptance](testing/2026-11-08-incinerator-deliberate-disposal-result.md). |
| EAF authoring | [Wear guide](environment-authoring/eaf4-wear-authoring-guide.md), [imperfection guide](environment-authoring/eaf4-imperfection-audition-guide.md), [EAF4 closure](testing/environment-authoring-eaf4-imperfection-authoring-milestone-closeout-2026-10-10.md). |

Read relevant dated records through their later human dispositions. The complete older evidence index remains in the pinned pre-adoption snapshot and the historical masters. These links reuse prior evidence; no linked gameplay test was rerun for this update.
