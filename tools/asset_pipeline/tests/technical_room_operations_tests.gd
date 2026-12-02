extends SceneTree

const Clock = preload("res://gameplay/run/run_clock.gd")
const Fuel = preload("res://gameplay/fuel/fuel_operations.gd")
var failures := 0

func _initialize() -> void:
	call_deferred("_run")

func check(value: bool, message: String) -> void:
	if not value:
		failures += 1
		printerr("FAIL ", message)

func item(lane: String, raw: int, id: String) -> ItemInstance:
	var def := ItemDefinition.new()
	def.item_id = StringName(id)
	def.storage_category = lane
	def.utility_id = StringName(lane)
	def.utility_value = raw
	def.bulk = 1
	return ItemInstance.new(def, id)

func _run() -> void:
	var script = load("res://gameplay/technical_room/technical_room_operations.gd")
	if script == null:
		printerr("FAIL missing Project owner")
		quit(1)
		return
	var clock := Clock.new()
	var fuel := Fuel.new(clock)
	fuel.initialize()
	var op = script.new(clock, fuel)
	var carry := CarriedItems.new()
	var ok := func(): return true
	var first := item("Electronics", 35, "first")
	var second := item("Fuel", 40, "second")
	var spare := item("Electronics", 3, "spare")
	var wrong := item("Food", 3, "wrong")
	carry.add_item(wrong)
	check(not op.contribute("supply_ledger", carry, wrong, ok).ok and op.current_id() == "", "wrong item locks nothing")
	carry.add_item(first)
	carry.select_index(1)
	check(not op.contribute("supply_ledger", carry, first, func(): return false).ok, "invalid access")
	var receipt: Dictionary = op.contribute("supply_ledger", carry, first, ok)
	check(receipt.get("applied") == 30 and receipt.get("wasted") == 5, "whole item overflow")
	carry.add_item(spare)
	carry.select_index(carry.get_slots().find(spare))
	check(not op.contribute("quick_feet", carry, spare, ok).ok and not op.contribute("supply_ledger", carry, spare, ok).ok, "locked and full lane")
	carry.add_item(second)
	carry.select_index(carry.get_slots().find(second))
	clock.elapsed = 740.0
	receipt = op.contribute("supply_ledger", carry, second, ok)
	check(receipt.get("wasted") == 10 and op.work_seconds() == 0.0 and fuel.reserve() < 31, "automatic funding separate from reserve")
	clock.elapsed = 750.0
	check(fuel.reserve() == 30 and op.work_seconds() == 10.0, "eligible through 30")
	clock.elapsed = 790.0
	check(op.work_seconds() == 10.0 and op.next_boundary_at() == INF, "power outage preserves work")
	var topup := item("Fuel", 20, "reserve")
	carry.add_item(topup)
	carry.select_index(carry.get_slots().find(topup))
	check(fuel.contribute(carry, topup, ok).ok, "refuel bunker")
	check(op.next_boundary_at() == 1080.0, "resume remaining interval")
	clock.elapsed = 1080.0
	op.settle_due()
	check(op.has_completed("supply_ledger") and op.current_id() == "" and not op.cancel_current().ok, "unique completion")
	carry.select_index(carry.get_slots().find(spare))
	check(op.contribute("route_planning", carry, spare, ok).ok and op.cancel_current().ok, "cancel partial funding")
	check(op.has_spent_item("spare") and op.current_id() == "", "cancellation retains terminal identity")
	print("Project lifecycle failures=", failures)
	carry.free()
	quit(int(failures != 0))
