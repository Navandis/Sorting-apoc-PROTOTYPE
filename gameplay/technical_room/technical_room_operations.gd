extends RefCounted

const Catalog = preload("res://gameplay/technical_room/project_catalog.gd")

signal changed
signal completed(project_id: String)
signal material_spent(lane: String, raw: int)

var _clock: RefCounted
var _fuel: RefCounted
var _other_spent: Callable
var _attempts: Array = []
var _current: Dictionary = {}
var _completed: Dictionary = {}
var _spent: Dictionary = {}
var _transacting := false

func _init(clock: RefCounted, fuel: RefCounted, other_spent: Callable = Callable()) -> void:
	_clock = clock
	_fuel = fuel
	_other_spent = other_spent

func current_id() -> String:
	return _current.get("project", "")

func has_completed(id: String) -> bool:
	return _completed.has(id)

func has_spent_item(id: String) -> bool:
	return _spent.has(id)

func rules() -> Array:
	return _completed.keys()

func credit(lane: String) -> int:
	return 0 if _current.is_empty() else _current.credit[lane]

func preview(id: String, item: ItemInstance) -> Dictionary:
	if not Catalog.ENTRIES.has(id) or has_completed(id):
		return {"ok": false, "reason": "This Project is unavailable."}
	if not _current.is_empty() and id != current_id():
		return {"ok": false, "reason": "Materials are committed to " + Catalog.title(current_id()) + "."}
	if item == null:
		return {"ok": false, "reason": "Select a carried item."}
	var lane := item.get_storage_category()
	var raw := item.get_utility_value()
	if lane not in ["Fuel", "Electronics"] or String(item.get_utility_id()) != lane or raw <= 0 or item.get_bulk() <= 0:
		return {"ok": false, "reason": "Select Electronics or Fuel with positive Utility."}
	if item.instance_id.is_empty() or item.definition.item_id.is_empty() or has_spent_item(item.instance_id) \
			or (_other_spent.is_valid() and _other_spent.call(item.instance_id)):
		return {"ok": false, "reason": "This item is unavailable."}
	var applied := mini(raw, Catalog.cost(id) - credit(lane))
	if applied == 0:
		return {"ok": false, "reason": lane + " is fully funded."}
	return {"ok": true, "lane": lane, "raw": raw, "applied": applied, "wasted": raw - applied}

func contribute(id: String, carry: CarriedItems, expected: ItemInstance, access: Callable) -> Dictionary:
	var quote := {}
	if _transacting or not is_instance_valid(carry):
		return {"ok": false, "reason": "Contribution unavailable."}
	_transacting = true
	var accepted := carry.commit_selected_consumption(expected,
		func(): _commit(id, expected, quote),
		func():
			if not access.is_valid() or not access.call():
				return false
			var matches := 0
			for item: ItemInstance in carry.get_items():
				matches += int(item.instance_id == expected.instance_id)
			quote.assign(preview(id, expected))
			return matches == 1 and quote.ok)
	_transacting = false
	if not accepted:
		return {"ok": false, "reason": quote.get("reason", "The selection or frontage changed.")}
	changed.emit()
	return quote

func _commit(id: String, item: ItemInstance, quote: Dictionary) -> void:
	if _current.is_empty():
		_current = {"project": id, "credit": {"Fuel": 0, "Electronics": 0}, "receipts": [],
			"funded_at": -1.0, "power_start": -1.0, "work": 0.0, "end_at": -1.0, "state": "current"}
		_attempts.append(_current)
	var receipt := {"item_id": item.instance_id, "definition_id": String(item.definition.item_id),
		"contaminated": item.contaminated, "at": _clock.elapsed, "lane": quote.lane,
		"raw": quote.raw, "applied": quote.applied, "wasted": quote.wasted}
	_current.receipts.append(receipt)
	_spent[item.instance_id] = true
	_current.credit[quote.lane] += quote.applied
	var cost := Catalog.cost(id)
	if credit("Fuel") == cost and credit("Electronics") == cost:
		_current.funded_at = _clock.elapsed
		_current.power_start = _fuel.powered_seconds()
	material_spent.emit(quote.lane, quote.raw)

func work_seconds() -> float:
	if _current.is_empty() or _current.funded_at < 0:
		return 0.0
	return clampf(_fuel.powered_seconds() - _current.power_start, 0.0, Catalog.duration(current_id()))

func next_boundary_at() -> float:
	if _current.is_empty() or _current.funded_at < 0:
		return INF
	return _fuel.powered_deadline(_current.power_start + Catalog.duration(current_id()))

func settle_due() -> void:
	if next_boundary_at() > _clock.elapsed:
		return
	var id := current_id()
	_current.work = Catalog.duration(id)
	_current.end_at = _clock.elapsed
	_current.state = "completed"
	_completed[id] = _clock.elapsed
	_current = {}
	completed.emit(id)
	changed.emit()

func cancel_current() -> Dictionary:
	if _current.is_empty() or _transacting:
		return {"ok": false}
	_current.work = work_seconds()
	_current.end_at = _clock.elapsed
	_current.state = "cancelled"
	_current = {}
	changed.emit()
	return {"ok": true}

func status_text() -> String:
	if _current.is_empty():
		return "No Project committed"
	var id := current_id()
	var name := Catalog.title(id)
	if _current.funded_at < 0:
		return "%s • Fuel %d/%d • Electronics %d/%d" % [name, credit("Fuel"), Catalog.cost(id), credit("Electronics"), Catalog.cost(id)]
	var remaining := ceili(Catalog.duration(id) - work_seconds())
	return "%s • %s • %d:%02d left" % [name, "Working" if _fuel.workshop_available() else "Waiting for power", floori(remaining / 60.0), remaining % 60]

func capture_state() -> Dictionary:
	var attempts := _attempts.duplicate(true)
	if not _current.is_empty():
		attempts.back().work = work_seconds()
	return {"attempts": attempts}

func restore_state(state: Dictionary) -> void:
	_attempts = state.attempts.duplicate(true)
	_current = {}
	_completed.clear()
	_spent.clear()
	for attempt: Dictionary in _attempts:
		for receipt: Dictionary in attempt.receipts:
			_spent[receipt.item_id] = true
		if attempt.state == "completed":
			_completed[attempt.project] = attempt.end_at
		elif attempt.state == "current":
			_current = attempt
