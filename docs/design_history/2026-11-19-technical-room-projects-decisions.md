# Sorting Apocalypse — Technical Room and Projects design

**Approval record.** The developer approved this design and its implementation interpretations on 19 November 2026. The following text preserves the dated design handoff.

**19 November 2026 — consolidated design decisions and implementation interpretations**

The Technical Room offers optional, finite Projects that improve the player's logistics and supporting services. It builds on the accepted collection game, compact bunker, Expedition outcomes and reactive Medical treatment. Baseline capabilities and information remain available without completing a Project.

The gameplay choices below consolidate the developer's decisions in this conversation. Numerical costs and coefficients remain provisional. Sections explicitly headed **Implementation interpretation** make a decision concrete without presenting that detail as a separate developer approval. This is a design record, not an implementation result or an instruction to publish changes.

The published reference used for source checks is `60c7952f85dde43fcf6b56dea80e5894f7abfc0e`, with schema 12 and Medical human-promoted, published and closed. It is an evidence anchor, not a reset target. The developer's newer local rack-placement and lighting edits remain part of the authoring checkout. [S1]

## 1. Purpose and boundaries

Projects are investments intended to be generally attractive while supporting different strategies. Their usefulness may vary substantially with a player's habits, priorities and purchase timing. Equal usefulness within a price group is not a design requirement.

Every Project is available from the beginning of a run. There is no prerequisite tree, minimum prior-purchase count, tier progression, repeatable upgrade, equip limit or mutually exclusive branch. Each Project can be completed once per run. Completion is not carried into a new run.

The three cost groups are internal authoring and balancing conveniences. The player sees each Project's price, duration and effect; the catalogue does not label or group them as Small, Medium or Large.

The Technical Room does not unlock baseline systems, normal coefficients or standard operational information. In particular, normal carrying capacity starts at 22 Bulk, Severe natural recovery starts at 300 active seconds, and lift status and live collection-goal progress remain freely available. Projects can improve any subsystem; their effects are not limited to mechanical or electronic equipment. [S1]

This iteration does not reopen the survival/ADR design, accepted layout or Medical acceptance. It does not retune loot supply, the collection target or other services. The large-stock playtest and save-performance evidence remain historical inputs for later work; they do not authorize a save/journaling redesign here.

## 2. Room identity and terminology

**Technical Room** replaces Workshop as the current player-facing room/service name. **Projects** replaces upgrades/research as the primary catalogue terminology. Ordinary explanatory text can describe work or progress without suggesting a laboratory or a research tree.

The name supports a practical bunker space furnished with a workbench, plans, manuals, tools, a project board and a material handoff point. These are visual directions, not a furnishing task or a fixed asset list. Preserve the accepted compact footprint and service frontage; the room can represent work undertaken beyond the accessible frontage without adding visible staff.

Current-facing signs, panels, progress labels and documentation should use the new name when implementation is authorized. Historical documents retain the names used at the time.

## 3. Project catalogue

All costs below are **Utility**, paid with physical items of the corresponding category. Times are minutes of active, sufficiently powered work. There is no Fuel-based acceleration.

| Internal cost group | Fuel Utility | Electronics Utility | Work time |
| --- | ---: | ---: | ---: |
| Small | 30 | 30 | 5 minutes |
| Medium | 60 | 60 | 10 minutes |
| Large | 90 | 90 | 15 minutes |

### Small Projects

| Project | Player-facing bonus description | Exact effect |
| --- | --- | --- |
| **Fuel Tank Refitting** | Increase the bunker Fuel reserve capacity by 20 Utility. | Capacity 60 → 80. No Fuel is granted. Existing operating thresholds remain unchanged. |
| **Minor Injury Care** | Reduce natural recovery time for newly admitted Light injuries by 20%. | 120 → 96 active seconds. Existing patients keep their deadlines. |
| **Trauma Care** | Reduce natural recovery time for newly admitted Severe injuries by 20%. | 300 → 240 active seconds. Existing patients keep their deadlines. |
| **Supply Ledger** | View category totals for supplies received, spent and discarded since the start of this run. | Unlocks the aggregated report defined in section 7, including activity before completion of this Project. |

### Medium Projects

| Project | Player-facing bonus description | Exact effect |
| --- | --- | --- |
| **Route Planning** | Reduce base Expedition travel time by 10%. | Multiply the sampled base duration by 0.90 before the existing Hydration modifier. |
| **Resourceful Chef** | Reduce the Utility required by new Kitchen requests by 10%. | Reduce each newly generated demand addition, with one combined-total rounding step. Existing debt is unchanged. |
| **Local Knowledge** | Increase the destination affinity bonus by 10 percentage points, from 20% to 30%. | The bonus remains relative to the equal-category baseline. It does not add 10 percentage points to a category's final draw probability. |
| **Packmules** | Increase Expedition team carrying capacity by 5%, rounded to the nearest whole Bulk. | Apply to the team's total raw capacity, round once, then subtract all outgoing provision Bulk. |
| **Fieldcraft** | Reduce the base chances of Light and Severe Expedition injuries by 10%. | Relative reduction: Light 20% → 18%; Severe 10% → 9%, before existing Protection effects. |

### Large Projects

| Project | Player-facing bonus description | Exact effect |
| --- | --- | --- |
| **Carry Harness** | Increase your normal carrying capacity by 2 Bulk. | 22 → 24 before the existing Kitchen penalty. |
| **Expanded Staging** | Add one slot to the elevator delivery queue. | Deposited queue capacity 2 → 3, in addition to the existing active lift batch. |
| **Word of Mouth** | Increase recruitment chance by 2 percentage points per returning original scavenger. | Add 0.02 to each original scavenger's recruitment probability, including at zero Morale provisioning. |
| **Quick Feet** | Increase your base movement speed by 10%. | Normal ground movement × 1.10, before the existing sprint multiplier. |

The initial catalogue has **13 Projects**. Completing all of them requires **780 Fuel Utility, 780 Electronics Utility and 130 active powered minutes**, before contribution overflow, cancellations, time spent funding and power interruptions. These are arithmetic totals, not a balance assessment.

## 4. Numerical meanings and rounding

### Expedition effects

Current base configuration is 23 Bulk per original member, 210–300 seconds base travel, up to 25% Hydration travel reduction, 20% Light and 10% Severe injury probabilities, up to 50% Protection injury reduction, and up to 5% recruitment probability from Morale. Preserve the existing item, destination and outcome rules while applying the Project modifiers. [S3]

**Route Planning:** new base duration is 189–270 seconds. Fully provisioned Hydration then produces 141.75–202.5 seconds. The combined reduction is 32.5%; the two reductions are multiplied, not added.

**Packmules:** calculate `round(23 × original member count × 1.05)` once for the whole team, then subtract the Bulk of every accepted outgoing provision item. For teams of one through four originals, upgraded raw capacities are **24, 48, 72 and 97 Bulk**. Rounding each member separately would incorrectly produce 96 Bulk for a four-person team.

**Fieldcraft:** with full Protection, upgraded probabilities become 9% Light and 4.5% Severe. Preserve the existing mutually exclusive injury outcome roll; the Project does not introduce another injury roll or alter injury severity after commitment.

**Word of Mouth:** recruitment probability is 2% at zero Morale and 7% at full Morale. The flat increase applies to each original scavenger's independent roll. Newly recruited scavengers do not recursively generate more recruitment rolls.

**Local Knowledge:** with all eight categories eligible, equal-category probability is 12.5%. The existing 20% affinity bonus makes each selected category 15%; the Project's 30% bonus makes each selected category **16.25%**. The six other categories then each have **11.25%** probability. Equivalent relative weights are **13 for selected categories and 9 for others**, replacing the existing 9:7 weights. Preserve ordinary cargo's exclusion of categories without a fitting item and renormalization among eligible categories. Apply the corresponding affinity weighting to bonus acquisition as well. [S3, S4]

### Kitchen and Medical effects

**Resourceful Chef** reduces the total of each ordinary generated Food/Hydration proposal by 10%, rounded once to a whole Utility, before applying the existing total-debt cap. Allocate the reduced total coherently between the two lanes. Do not independently round both lanes and accidentally change the intended total: an ordinary 35 Food + 35 Hydration proposal becomes **63 Utility total**, not 32 + 32 = 64.

**Implementation interpretation:** retain the ordinary proposal's proportions and use the existing deterministic remainder-allocation convention for integer shares. The current Kitchen code already has proportional clipping and alternating exact-tie allocation. Reuse that approach where suitable. Request timing, grace, debt cap, penalty strength and debt already issued remain unchanged. [S5]

Medical Projects change only the natural recovery duration assigned at a patient's admission. They do not change the **10 seconds per Medical Utility** reactive-treatment rate, treatment order, spillover or waste. Treatment continues to target the shortest current deadline first. A patient admitted after completion receives the relevant improved natural duration even if the expedition departed earlier; the expedition's committed injury outcome is unchanged. [S1]

### Player and Fuel effects

**Carry Harness** increases normal capacity to 24; the existing Kitchen calculation then applies. It does not grant an unconditional two additional Bulk after penalties.

**Quick Feet** increases ground walking and permitted sprinting through the base speed multiplier. Kitchen may still disable sprint. Ladder climbing, interaction reach, acceleration and deceleration are unchanged by this Project.

**Fuel Tank Refitting** changes only tank capacity. A reserve of 35/60 becomes 35/80, not 55/80. Existing absolute Fuel thresholds remain in place. It does not lower the Technical Room's operating threshold or increase the effectiveness of Fuel contributed to a Project.

## 5. Selection, funding, work and cancellation

### One committed Project

One Project may be committed at a time. This includes partial funding, fully funded waiting for power, active work and power-paused work. There is no second funding slot and no queue of future Projects.

Before any material is accepted, selecting a catalogue entry is freely reversible. The **first accepted eligible item locks that Project**. The player can still read other entries without switching the commitment.

### Partial deliveries and automatic start

Electronics and Fuel have separate funding lanes. Partial contributions persist indefinitely and have no expiry or supply deadline. Both lanes must reach their full costs before any work time is earned.

Use the established selected-item interaction: inspect/select, then a fresh **E** accepts one eligible physical item. The entire item is consumed. Credit only the remaining need for its lane; excess is wasted. There is no reserve, credit bank, withdrawal, transfer or returned remainder.

An ineligible item, stale contribution attempt or item for an already-full lane is rejected intact. A rejected attempt does not lock an otherwise uncommitted Project.

For a Project costing 30 Electronics and 30 Fuel, supplying items worth 35 Electronics and 40 Fuel consumes 75 Utility, applies 60 and wastes 15. Neither excess carries to another Project nor does the Fuel portion fill the bunker reserve.

Work **starts automatically** as soon as the Project is fully funded and bunker power permits it. There is no separate Start button. If the final contribution is made while the catalogue is open, the Project may enter the ready/researching state immediately, but elapsed work stays frozen with the paused game until the panel closes.

### Bunker power

Bunker reserve Fuel and Project Fuel are separate uses of the same item category. Supplying either destination has no direct crediting effect on the other.

Preserve the existing Technical Room/Workshop power permission: **reserve at least 30 Utility permits work; below 30 pauses it**. Equality belongs to the permitted band. Work already earned survives the pause. A fully funded Project waits for sufficient power, then starts automatically; an interrupted Project resumes automatically. [S6]

**Implementation interpretation:** allow browsing and material deliveries below the power threshold. Only work start/progression is power-gated. Completed benefits remain active during low-power conditions. Project Fuel cannot accelerate work, and no additional continuous Project-specific Fuel drain is introduced.

### Cancellation and completion

Cancellation forfeits contributed materials and all elapsed work. No contribution can be transferred or withdrawn. The player may subsequently select the same Project again or a different one, starting with zero contributions and zero work.

**Implementation interpretation:** cancellation is available while funding, researching or waiting for power, with one clear confirmation stating the forfeiture. Ordinary closing of the panel never cancels work. Completed Projects are permanent for the run and cannot be cancelled.

Completion applies the benefit once and clears the current commitment. It does not select, fund or start another Project.

| Current state | What advances it | Player-facing meaning |
| --- | --- | --- |
| No committed Project | First accepted material for a selected uncompleted entry | Browse and choose freely. |
| Funding | Eligible deliveries until both lanes are full | Show each supplied/required amount. No work progress yet. |
| Fully funded, insufficient power | Bunker reserve returns to the permitted band | Waiting for power; no materials missing. |
| Working | Active play while sufficiently powered | Show time remaining or progress. |
| Work paused by power | Bunker reserve returns to the permitted band | Retain elapsed work and explain the pause. |
| Completed | Work reaches its full duration | Benefit active; no next Project starts. |

## 6. Interface, time and activation boundaries

### Paused catalogue and live status

Opening the Technical Room catalogue pauses the game so the player can read the full list and compare investments. The pause covers active run time, Project work, Expeditions, Medical recovery, Kitchen timing, bunker Fuel consumption and the lift cycle. It must respect existing nested pause ownership; closing this panel must not release another active pause.

The catalogue displays Project names, descriptions, prices, work times and completion state. Selecting an entry for inspection must not silently switch the funded Project. Distinguish material funding from work progress and power interruption.

A concise **external Project status** is available without opening the catalogue or buying Supply Ledger. It should name the current Project and distinguish funding, working, waiting for power and completion. Reuse an appropriate existing status surface where practical. Exact screen layout, placement and notification styling remain ordinary implementation choices; no new universal dashboard is required.

### Completed Projects do not rewrite committed outcomes

| Effect | When the new benefit first applies | What remains unchanged |
| --- | --- | --- |
| Expedition duration, capacity, affinity, injury and recruitment | Successful departures after completion | Already dispatched outcomes, manifests and return times, including returned/waiting cargo. |
| Resourceful Chef | Demand additions generated after completion | Existing Kitchen debt, deadlines, grace and request schedule. |
| Minor Injury Care / Trauma Care | Patient admissions after completion | Already admitted patients' deadlines and past treatments. |
| Fuel Tank Refitting | Completion | Current reserve quantity and absolute thresholds. |
| Carry Harness / Quick Feet | Completion, with current penalties still applied | Existing penalty conditions and unrelated movement rules. |
| Expanded Staging | Completion | Existing batch identity, FIFO order, active delivery and lift turnaround. |
| Supply Ledger | Completion reveals the report | Prior run history is retained; acquisition does not reset counters. |

An undispatched Expedition draft should show the effective parameters before its eventual departure. Keep its accepted physical-item receipts and outgoing Bulk accurate. Do not change immutable item definitions to simulate Project effects.

## 7. Supply Ledger

### Report scope

The first version is a compact per-category summary of **Received, Spent and Discarded**, with spending attributable to its existing service/destination. It covers Electronics, Food, Fuel, Hydration, Medical, Morale, Protection and Weapons. There is no daily reset or report ceremony.

The history covers **the beginning of the current run through the current moment**, regardless of how late Supply Ledger is completed. Accounting therefore operates from New Run; the Project unlocks the compiled view. Purchasing early confers no advantage in the amount of history retained.

Live qualifying stored totals, victory progress, lift status and ordinary service information remain baseline information. This report does not introduce a new victory metric.

### Received means presented by the elevator

The developer's definition is: **all loot the elevator has presented, whether or not the player picks it up or places it on a shelf**.

Exclude all hidden future cargo: expeditions still away, their committed manifests, returning loot waiting for admission, deposited queue entries and active cargo not yet presented. Neither return, admission, handover nor internal item generation is the reporting cutoff.

**Implementation interpretation:** record a batch at its first successful transition to **fully OPEN**, when the shutter is fully raised and the active batch has successfully been revealed for ordinary inspection and TAKE. Count the entire presented batch once, by its durable batch identity. The player need not be standing at the lift or looking at each item.

This corresponds to an existing physical boundary. `ReceivingLiftCycle._settle_boundary()` attempts OPEN after shutter movement finishes; `_set_state(OPEN)` must successfully reveal the active batch before emitting its state change. The existing restore path can reveal an already-open batch again, so a presentation callback alone is not an exactly-once accounting rule. [S2]

| Cargo or action | Effect on Received |
| --- | --- |
| Expedition away, including already generated/committed cargo | None. |
| Returned but awaiting lift admission | None. |
| Deposited queue, including additional capacity from Expanded Staging | None. |
| Active cargo waiting for power, arriving, sealed or still revealing | None. |
| First successful fully OPEN presentation | Add the whole batch's Utility by category once. |
| Player takes some or all of that batch | None; it was already received. |
| Player shelves, carries, contributes or incinerates a presented item | No change to historical Received. |
| Save and Continue with the same batch still OPEN or partially unloaded | Restore history without counting it again. |
| Completed turnaround retires the batch | Keep its contribution in the cumulative totals. |

Example: a presented batch contains 40 Food Utility. Received increases by 40 immediately at presentation, even if none is picked up. Another 60 Food Utility waiting in the deposited queue contributes zero until its own presentation. Taking or shelving 12 of the first 40 changes neither figure.

The purpose of this boundary is informational: the report summarizes supplies already exposed by delivery. It cannot reveal that unseen queued or in-progress cargo would complete a category or win the run. It does not need an additional loot-generation commitment boundary or camera-based observation tracking.

### Spent, Discarded and waste

**Spent** records the full raw Utility of physical items irreversibly accepted by service or provisioning transactions: bunker Fuel, Kitchen, Medical, Expedition loadout and Technical Room funding. Attribute each transaction to its destination. Count it when accepted, not again when research completes, an expedition departs, or reserve Fuel subsequently burns down.

Project contributions count as Spent as soon as accepted, including partial funding. Cancelling a Project does not refund that history or create a second expenditure. A rejected item contributes nothing to the report.

**Discarded** records items destroyed by the Incinerator. It is separate from service spending and does not award any substitute resource.

Where a transaction records overflow or unused treatment, that **waste is part of the raw amount already Spent**. It may be shown as explanatory detail, but must never be added again as a separate outflow. For example, consuming an item worth 12 Utility and applying 7 means Spent 12, with 5 of those 12 wasted—not Spent 17 and not Discarded 5. Cancellation likewise must not double-count previously consumed contributions.

### Starting stock and interpretation

Authored loose starting stock is not delivered by the elevator, so it is excluded from Received under this definition. Spending or incinerating it can still increase Spent or Discarded.

Consequently **Received − Spent − Discarded is not an exact current-stock total**. The report must not label that subtraction as remaining stock. Actual stored progress continues to come from the existing live storage accounting, which also distinguishes shelves from carried, loose and lift items.

### Durable history without a new journaling project

Keep cumulative run-wide totals and sufficient durable evidence to prevent duplicate presentation accounting. Use existing authoritative batch identities and consumption/disposal receipts where suitable. Exact owner/class placement is an implementation choice; neither UI open/refresh nor the purchase of Supply Ledger owns accumulation.

Continue preserves the totals, Project unlock and whether an existing batch has already been presented. Reconstruction must not replay contributions or presentation as new activity. New Run starts new totals. Historical backups remain untouched; there is no requirement to invent missing presentation history for old schemas.

The initial report does not require per-item browsing, graphs, future-cargo forecasts, export tooling, an unbounded duplicate item history or a general-purpose event journal. Implement only the durable accounting necessary for the agreed summary. The separate large-stock save-performance investigation remains deferred.

## 8. Integration and continuation constraints

The current published continuation is schema 12. Implementing durable Project state and Ledger history will require a deliberate versioned continuation decision. Do not label this design as a completed schema change or weaken existing validators to accept unexplained state. Preserving older saves' compatibility is not a project goal; preserving the developer's historical backup files is.

Project continuation must retain the current commitment, both funding lanes, work earned, power-wait status, completed Project identities and relevant activation history. Completion or restoration must not apply a benefit twice. Preserve whole-item identity, single ownership and accepted-consumption atomicity. Failed contributions must leave both the item and Project unchanged. [S1]

Existing committed Expeditions and Medical treatment receipts must remain reconstructible under the effective rules at their commitment/admission times. Keep new modifiers in the owning subsystem's calculations and saved evidence rather than rewriting completed history or scattering special cases through UI code.

Use the established active clock and pause system. Active-time progress stops during menus, offline time and other supported pauses. Save/Continue does not provide free work, reset the Project, shorten patient deadlines or reroll committed outcomes.

## 9. Salvage retirement and spatial preservation

Salvage is no longer a required material in the active Technical Room design. Projects use Electronics and Fuel. The design direction is to retire the Salvager gameplay concept rather than invent a new resource sink to justify it.

**The existing physical Salvager spur stays as-is.** No deletion, sealing, shortening, rebuilding or rubble furnishing is part of this design. Its eventual use as a decorative collapsed or dead-end nook remains undecided until a future furnishing pass.

Later implementation should align current-facing labels and obsolete service expectations as needed. Preserve historical design, EAF and acceptance records. Do not bulk-delete authored `salvage_yield` fields or catalogue content merely because an active gameplay concept has been retired; remove actual dependencies only through a scoped implementation decision.

The manually assembled Receiving/Lift installation, accepted storage surfaces, retained loot tables, racks, ladders, local placement/lighting edits and other accepted room geometry remain outside this feature's rebuild scope.

## 10. Focused acceptance outcomes for later implementation

These are the material behaviours to prove when the feature is built, not claims that tests have already run:

1. A first accepted contribution locks one Project; rejected items do not. Partial funding survives closing the panel and Continue. Both lanes must be full before work starts, with no Start button or second queued Project.
2. Whole-item acceptance, overflow and cancellation consume exactly the intended items once. Full lanes and unrelated categories reject intact. Project Fuel and bunker reserve remain separate.
3. Catalogue pause stops the shared gameplay clocks. External status remains usable without opening it. Insufficient power preserves work, and restored power resumes automatically.
4. Each completed Project applies exactly once with the documented percentage, rounding and activation boundary. Include the four-member Packmules result, combined Kitchen rounding, 30% affinity bonus, zero-Morale recruitment and existing-versus-new Medical patients.
5. Expanded Staging admits one additional deposited batch while preserving FIFO and full lift turnaround. It does not expose hidden cargo to Supply Ledger.
6. A late Supply Ledger purchase shows prior presented deliveries and accepted expenditures. Queued and in-progress cargo remain absent; first OPEN adds a whole batch once; TAKE, shelving, retirement and Continue do not recount it.
7. Starting stock can be spent/discarded without entering Received. Service waste and Project cancellation do not duplicate outflows. Existing stored-Utility victory accounting remains unchanged.
8. New Run and Continue preserve the feature's actual state and the existing committed gameplay contracts. Use the current accepted baseline evidence for unchanged systems and investigate only relevant new failures.

Follow the project's proportionate working guidelines: one coherent implementation effort, focused proof of changed contracts and appropriate human walkthrough. Do not reopen closed reviews or add a general test, telemetry or publication framework. The next execution brief can split work around genuine integration boundaries without fragmenting administrative preparation into separate milestones. [S7]

## Source anchors

The developer's decisions in the current conversation are the authority for the new design. The following pinned repository sources establish the accepted implementation it extends; they do not claim that Technical Room Projects are already implemented.

- **S1 — Current state, authority map, schema 12 and retained contracts:** [docs/CURRENT_STATE.md](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/docs/CURRENT_STATE.md).
- **S2 — Physical presentation and restore boundary:** [receiving_lift_cycle.gd](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/gameplay/logistics_wing/receiving/receiving_lift_cycle.gd), especially `_settle_boundary`, `_set_state`, `can_take_receiving` and `restore_state`.
- **S3 — Current Expedition coefficients:** [expedition_config.gd](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/gameplay/expeditions/expedition_config.gd).
- **S4 — Approved affinity meaning and commitment rationale:** [Expedition outcomes and provisioning decisions](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/docs/design_history/2026-11-13-expedition-outcomes-and-provisioning-decisions.md).
- **S5 — Kitchen proposal and proportional clipping:** [kitchen_test_config.gd](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/gameplay/kitchen/kitchen_test_config.gd).
- **S6 — Fuel permission owner and thresholds:** [fuel_operations.gd](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/gameplay/fuel/fuel_operations.gd) and [Fuel decision record](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/docs/design_history/2026-11-11-fuel-reserve-and-emergency-freight-decisions.md).
- **S7 — Proportionate execution and review:** [AI_WORKING_GUIDELINES.md](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/blob/60c7952f85dde43fcf6b56dea80e5894f7abfc0e/docs/AI_WORKING_GUIDELINES.md).

The GDD v0.16 DOCX remains the intended-gameplay master, Systems MVP v0.5 the implementation/evidence master, and VDD v0.12 the current visual/layout authority. Their generated Markdown companions are reading copies. Aligning those masters and current handoffs belongs to the authorized implementation/documentation work; creating this conversation design record does not change them.
