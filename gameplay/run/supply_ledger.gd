extends RefCounted

const Config = preload("res://gameplay/expeditions/expedition_config.gd")
const CATEGORIES := Config.CATEGORIES

var _rows := {}
var _presented := {}

func _init() -> void:
	for category: String in CATEGORIES:
		_rows[category] = {"received": 0, "spent": 0, "discarded": 0, "destinations": {}}

func present(batch: LootBatch) -> void:
	if _presented.has(batch.batch_id):
		return
	var manifest := []
	for entry: LootBatchEntry in batch.entries:
		manifest.append(entry.definition_id)
	record_manifest(batch.batch_id, manifest)

func record_manifest(id: String, manifest: Array) -> void:
	if _presented.has(id):
		return
	for definition_id: StringName in manifest:
		var definition := PrototypeItemCatalog.get_definition_by_id(definition_id)
		_rows[definition.storage_category].received += definition.utility_value
	_presented[id] = true

func record_spent(lane: String, raw: int, destination: String) -> void:
	var row: Dictionary = _rows[lane]
	row.spent += raw
	row.destinations[destination] = row.destinations.get(destination, 0) + raw

func record_discarded(lane: String, raw: int) -> void:
	_rows[lane].discarded += raw

func summary() -> Dictionary:
	return _rows.duplicate(true)

func capture_state() -> Dictionary:
	return {"totals": summary(), "presented": _presented.duplicate()}

func restore_state(state: Dictionary) -> void:
	_rows = state.totals.duplicate(true)
	_presented = state.presented.duplicate()

## Called on a fresh ledger after the owners have validated receipts, cargo,
## mechanical state and FIFO. Retired physical batches still have full journeys.
func validate(state: Dictionary) -> String:
	var cargo: Dictionary = state.receiving.manager
	var cycle: Dictionary = state.receiving.cycle
	var opened: bool = cycle.state in [ReceivingLiftCycle.State.OPEN, ReceivingLiftCycle.State.CLOSING] or bool(cycle.departing)
	for trip: Dictionary in state.expeditions.journeys.values():
		if trip.status == "complete" and not trip.batch_id.is_empty() and trip.batch_id not in cargo.queue \
				and (trip.batch_id != cargo.active or opened):
			record_manifest(trip.batch_id, trip.manifest)
		_record_provisions(trip.loadout.spent)
	for batch: Dictionary in cargo.batches:
		if not _presented.has(batch.batch_id):
			for entry: Dictionary in batch.entries:
				if not entry.remaining_in_batch:
					return "Unpresented lift cargo was released"
	_record_provisions(state.expeditions.draft.loadout.spent)
	for receipt: Dictionary in state.expeditions.medical_receipts:
		record_spent("Medical", receipt.raw, "Medical")
	for receipt: Dictionary in state.kitchen.receipts:
		record_spent(receipt.lane, receipt.applied + receipt.wasted, "Kitchen")
	for receipt: Dictionary in state.fuel.receipts:
		record_spent("Fuel", receipt.raw, "Bunker Fuel")
	for attempt: Dictionary in state.projects.attempts:
		for receipt: Dictionary in attempt.receipts:
			record_spent(receipt.lane, receipt.raw, "Technical Room")
	for receipt: Dictionary in state.incinerator.receipts:
		var definition := PrototypeItemCatalog.get_definition_by_id(StringName(receipt.definition_id))
		record_discarded(definition.storage_category, receipt.raw)
	return "" if capture_state() == state.ledger else "Supply Ledger disagrees with presentation or service history"

func _record_provisions(receipts: Array) -> void:
	for receipt: Dictionary in receipts:
		record_spent(receipt.lane, receipt.raw, "Expedition")
