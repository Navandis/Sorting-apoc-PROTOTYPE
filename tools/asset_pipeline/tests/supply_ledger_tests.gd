extends SceneTree

var failures := 0

func _initialize() -> void:
	call_deferred("run")

func check(ok: bool, message: String) -> void:
	if not ok:
		failures += 1
		printerr("FAIL ", message)

func run() -> void:
	var script = load("res://gameplay/run/supply_ledger.gd")
	if script == null:
		printerr("FAIL missing run ledger")
		quit(1)
		return
	var ledger = script.new()
	var first := ["loot_000006", "loot_000006", "loot_000006", "loot_000006"]
	var second := first.duplicate()
	second.append_array(["loot_000006", "loot_000006"])
	ledger.record_manifest("lift-1", first)
	ledger.record_spent("Food", 12, "Kitchen")
	ledger.record_discarded("Food", 5)
	check(ledger.summary().Food == {"received": 40, "spent": 12, "discarded": 5, "destinations": {"Kitchen": 12}}, "40 presented, 60 hidden, raw spend and separate disposal")
	var continued = script.new()
	continued.restore_state(ledger.capture_state())
	continued.record_manifest("lift-1", first.slice(1))
	check(continued.summary().Food.received == 40, "revisiting a partial batch does not recount")
	continued.record_manifest("lift-2", second)
	check(continued.summary().Food.received == 100, "second presentation releases entire remaining history")
	print("supply_ledger_tests: failures=", failures)
	quit(int(failures != 0))
