extends RefCounted

## Alphabetical in the player catalogue. Each price is due in both material lanes.
const ENTRIES := {
	"carry_harness": ["Carry Harness", 90, 900, "Increase normal carrying capacity from 22 to 24 Bulk before Kitchen penalties."],
	"expanded_staging": ["Expanded Staging", 90, 900, "Add a third deposited lift slot. The active delivery stays separate."],
	"fieldcraft": ["Fieldcraft", 60, 600, "Reduce both base Expedition injury chances by 10% before Protection."],
	"fuel_tank_refitting": ["Fuel Tank Refitting", 30, 300, "Increase bunker Fuel capacity from 60 to 80 Utility."],
	"local_knowledge": ["Local Knowledge", 60, 600, "Increase the destination affinity bonus from 20% to 30%."],
	"minor_injury_care": ["Minor Injury Care", 30, 300, "New Light injuries recover naturally in 96 seconds instead of 120."],
	"packmules": ["Packmules", 60, 600, "Increase total Expedition team capacity by 5%, rounded to whole Bulk."],
	"quick_feet": ["Quick Feet", 90, 900, "Increase ground movement speed by 10%, including permitted sprint."],
	"resourceful_chef": ["Resourceful Chef", 60, 600, "Reduce the total Utility of new Kitchen requests by 10%."],
	"route_planning": ["Route Planning", 60, 600, "Reduce base Expedition travel time by 10% before Hydration."],
	"supply_ledger": ["Supply Ledger", 30, 300, "View supplies received, spent and discarded since the start of this run."],
	"trauma_care": ["Trauma Care", 30, 300, "New Severe injuries recover naturally in 240 seconds instead of 300."],
	"word_of_mouth": ["Word of Mouth", 90, 900, "Add 2 percentage points to each original scavenger’s recruitment chance."],
}

static func title(id: String) -> String:
	return ENTRIES[id][0]

static func cost(id: String) -> int:
	return ENTRIES[id][1]

static func duration(id: String) -> float:
	return ENTRIES[id][2]

static func description(id: String) -> String:
	return ENTRIES[id][3]
