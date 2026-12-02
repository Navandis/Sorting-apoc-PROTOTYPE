extends RefCounted

const Config = preload("res://gameplay/kitchen/kitchen_test_config.gd")
const Kitchen = preload("res://gameplay/kitchen/kitchen_operations.gd")
const Clock = preload("res://gameplay/run/run_clock.gd")

func validate(state: Dictionary, elapsed: float, items: Dictionary, terminal: Dictionary,
		seed_prefix: String, seed_definition: Callable, projects: RefCounted = null) -> String:
	if not _shape(state, {"config": TYPE_DICTIONARY, "first_at": TYPE_INT, "last_at": TYPE_INT, "next_at": TYPE_INT,
			"event_index": TYPE_INT, "timing_seed": TYPE_INT, "amount_seed": TYPE_INT, "chef_from_event": TYPE_INT,
			"timing_state": TYPE_INT, "amount_state": TYPE_INT, "obligation": TYPE_DICTIONARY, "receipts": TYPE_ARRAY}):
		return "Invalid Kitchen state"
	if state.config != Config.capture() or state.next_at <= elapsed or state.event_index < 0 \
			or state.event_index > elapsed / Config.INTERVAL.x or state.next_at > elapsed + Config.INTERVAL.y or elapsed >= (float(state.event_index) + 1.0) * Config.INTERVAL.y:
		return "Invalid Kitchen schedule"
	var chef_at: float = projects.activations.get("resourceful_chef", INF) if projects != null else INF
	if (chef_at == INF and state.chef_from_event != 0) or (chef_at != INF and (state.chef_from_event < 1 or state.chef_from_event > state.event_index + 1)):
		return "Invalid Kitchen Project activation"
	var clock := Clock.new()
	var replay := Kitchen.new(clock)
	replay.initialize(state.timing_seed, state.amount_seed)
	replay.chef_from_event = state.chef_from_event
	var previous := 0.0
	for receipt: Variant in state.receipts:
		if not _shape(receipt, {"item_id": TYPE_STRING, "definition_id": TYPE_STRING, "lane": TYPE_STRING,
				"contaminated": TYPE_BOOL, "applied": TYPE_INT, "wasted": TYPE_INT, "at": TYPE_FLOAT,
				"opening_event": TYPE_INT, "opened_at": TYPE_INT, "event_index": TYPE_INT, "issued": TYPE_VECTOR2I}):
			return "Invalid Kitchen receipt shape"
		var id: String = receipt.item_id
		if id.is_empty() or items.has(id) or terminal.has(id) or not is_finite(receipt.at) or receipt.at < previous or receipt.at > elapsed:
			return "Invalid Kitchen receipt identity or chronology"
		if id.begins_with(seed_prefix) and receipt.definition_id != seed_definition.call(id.trim_prefix(seed_prefix)):
			return "Kitchen receipt differs from its authored seed: " + id
		if not _advance(replay, clock, receipt.at, chef_at):
			return "Kitchen proposal preceded its Project rules"
		var definition := PrototypeItemCatalog.get_definition_by_id(StringName(receipt.definition_id))
		var item := ItemInstance.new(definition, id)
		item.contaminated = receipt.contaminated
		var quote := replay.preview(item)
		if not quote.ok:
			return "Invalid Kitchen contribution: " + id
		replay._commit(item, quote)
		if replay._receipts[id] != receipt:
			return "Kitchen receipt disagrees with issued demand or actual Utility"
		terminal[id] = receipt
		previous = receipt.at
	if not _advance(replay, clock, elapsed, chef_at):
		return "Kitchen proposal preceded its Project rules"
	return "" if replay.capture_state() == state else "Kitchen balances, demand or schedule differ from the committed draws"

func _advance(replay: RefCounted, clock: RefCounted, until: float, chef_at: float) -> bool:
	while replay._next_at <= until:
		var next: int = replay._event_index + 1
		var at: int = replay._next_at
		# A recorded event exactly at activation can already have been issued.
		if (replay.chef_from_event > 0 and next >= replay.chef_from_event and at < chef_at) \
				or ((replay.chef_from_event == 0 or next < replay.chef_from_event) and at > chef_at):
			return false
		clock.elapsed = at
		replay.settle_due()
	clock.elapsed = until
	replay.settle_due()
	return true

func _shape(value: Variant, fields: Dictionary) -> bool:
	if not value is Dictionary:
		return false
	for key: String in fields:
		if typeof(value.get(key)) != fields[key]:
			return false
	return true
