# Economic-cycle checkpoint, 2 December 2026

The developer accepted the provisional Kitchen settings after extended play, confirmed that the compact bunker reduced repetitive travel, and authorized publication of the integrated economy. The constituent systems are substantially implemented. Project-by-Project evidence comes from the tests below. The developer’s report addresses the experience of playing the integrated loop.

## Kitchen and collection

| Baseline | Previous | Accepted for further play |
| --- | ---: | ---: |
| Combined Food and Hydration per new proposal | 60–80 Utility | 45–60 Utility |
| First and subsequent intervals | 180–300 active seconds | 240–360 active seconds |

The developer reported smoother flow and gradual accumulation of both categories while fulfilling Kitchen requests most of the time. They observed no significant snowballing. At the mean draws, 70 × 3,600 / 240 = 1,050 and 52.5 × 3,600 / 300 = 630 proposed Utility per active hour. That is a 40% reduction before Chef, cap clipping and whole-item waste. Actual consumption was not measured.

Food and Hydration retain their feasible integer split. Their balances accumulate to a combined cap of 105. Opening demand starts one 60-second grace period. Overdue demand disables sprint and reduces normal carrying capacity by one percentage point per three outstanding Utility, up to 35%. Partial whole-item contributions relieve the relevant balance. Resourceful Chef reduces new combined proposals by 10%, rounds once, allocates proportionally and then applies the cap. It costs 60 Electronics and 60 Fuel and takes 600 powered seconds.

The developer supplied these HUD figures from `image(20261202-194005).png` at **03:03:43 active time**. The image was unavailable locally. The figures describe qualifying stored Utility at that instant. The displayed `/6` is the fixture goal. This snapshot supplies neither gross acquisition and spending totals nor evidence of reaching 2,000 in each category.

| Category | Stored Utility |
| --- | ---: |
| Electronics | 910 |
| Food | 667 |
| Fuel | 2,009 |
| Hydration | 558 |
| Medical | 1,208 |
| Morale | 740 |
| Protection | 538 |
| Weapons | 500 |
| **Total** | **7,130** |

Fuel accumulated markedly faster. Categories spent on Expedition provisioning tended to accumulate more slowly. Early investment in well-equipped crews, especially Morale, eventually produced enough recruits that awaiting-lift returns outpaced reliable unloading. The player then sent available crews without provisioning and concentrated on unloading and shelving. That change in the limiting activity can reward early investment. The snapshot cannot isolate the effects of catalogue mix, sinks, Bulk or strategy.

## Published gameplay and authoring

The verified Medical starting ref was `60c7952f85dde43fcf6b56dea80e5894f7abfc0e` on local and fetched GitHub main. The integrated gameplay commit is [5f039e2aa699ed4fafc5318107b3bec1006f1088](https://github.com/Navandis/Sorting-apoc-PROTOTYPE/commit/5f039e2aa699ed4fafc5318107b3bec1006f1088). It includes the 13 one-time Projects, funding and cancellation receipts, powered work, permanent benefits, Supply Ledger, HUD and panels, replay/continuation, Kitchen tuning, tests and the authored wing. [Approved Project design](../design_history/2026-11-19-technical-room-projects-decisions.md) · [Implementation brief](../superpowers/plans/2026-11-19-technical-room-projects.md)

At the Technical Room, F opens the paused catalogue and a fresh E funds the inspected Project with the selected eligible item. One commitment can earn work at a time. Ledger Received credits the whole manifest once at its first successful fully OPEN presentation. Hidden freight and starting stock are excluded. Ledger tracks spending and incineration separately. Ordinary collection progress stays visible from New Run. Kitchen stays live while its panel is open.

The saved wing includes the developer’s rack and ladder placements, Receiving lighting and reflection placement, and eastern fill lighting. The four galleries have **11 qualifying units, 44 surfaces and 8,643 cells**, including eight four-level modular racks with eight independent ladders. Four Sorting tables and 44 registered seed hosts remain. The catalogue has 167 active definitions and seven reserved retired IDs. Receiving-private surfaces do not qualify. The Fuel cabinet remains in Receiving and the former Salvager spur remains inactive. The nine-slice drawing records the accepted footprint.

F5 starts the run shell. F6 on the wing opens standalone authoring. **Schema 13 with Kitchen configuration revision 3** continues normally. Earlier schemas and schema-13 slots with the previous Kitchen signature require a confirmed New Run. Cancelling leaves the active pointer intact. Confirming changes the pointer and retains the incompatible file. No save migration was performed.

## Evidence and limits

| Date | Proof used for this checkpoint |
| --- | --- |
| 19 November, reused | 22 affected headless suites and two native resolutions covered Project lifecycle, effects, FIFO, ownership, Ledger and continuation. The installed scene matched its recorded SHA-256. Comparison to the tested gameplay sources found only the later Kitchen configuration change and five dependent test changes across the gameplay and test trees. The older request amounts, schedules and walkthrough save fixtures belong to that earlier configuration. [Technical result](2026-11-19-technical-room-projects-result.md) |
| 28 November, reused | The revised configuration and five test files matched the installed Kitchen checkpoint. All six suites passed serially or in isolation. The first concurrent full-scene attempt exhausted memory during asset loading. The serial reruns completed. Kitchen operations passed 1,825 checks, interaction 23 and continuation 267. Fuel/Receiving passed 44 checks. Project lifecycle returned zero failures and all-Project continuation passed 1,614 checks. Coverage included seeded first and subsequent intervals, Chef activation, contribution, immutable historical debt, rejection of the old signature, pointer preservation and retention of the old bytes after New Run. |
| 2 December, new | Godot 4.7 startup parity passed on the installed scene and launch composition. Native 1280×720 Compatibility input passed for the Technical Room, including walking, F/E/Esc, funding, cancellation, Ledger, pause ownership and exact Save & Continue. A native rack check traversed all eight placed ladders, placed and retrieved the same authored item on each top shelf, toggled all 44 grids, and restored two stored stacks, the carried bundle and goal totals through Save & Continue. Both checks used isolated profiles. |

Fresh logs contained the previously recorded Windows certificate-store and held-material diagnostics. No new assertion failed. The December native checks used Godot input injection and positioned the player at the approaches. The earlier direct-launch UID/46-host geometry assertions, Salvager probe and deferred extreme Receiving packing cases retain their recorded qualifications. The November minimal-engagement observations and roughly 5.3 MB populated schema-11 save with autosave delays remain historical evidence. The private backup, licensed assets, caches, captures and test profiles remain local. The untracked north-up PNG import sidecar is generated metadata for a documentation image and has no gameplay consumer.

## Next decisions

Complete the catalogue before another integrated balance pass. Compare representative provisioning and unloading strategies, examine Fuel surplus and recruitment versus unloading throughput, and define the composition, size and placement of a modest starting stockpile. Uneven sinks remain intentional. Keep the compact footprint. Final furnishing, the inactive spur’s disposition and save/journaling performance remain separate work. This checkpoint introduces no further tuning, recruitment cap or starting-stock change.

The current authorities are GDD v0.16, Systems MVP v0.5 and VDD v0.12. Their DOCX masters and generated reading copies carry the December alignment. Findings v0.14 remains historical. [Authority map](../README.md)
