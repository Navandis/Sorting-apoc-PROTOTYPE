extends SceneTree

const Shell = preload("res://gameplay/run/run_shell.tscn")
const Snapshot = preload("res://gameplay/run/run_snapshot.gd")
const SaveService = preload("res://gameplay/run/run_save_service.gd")
const Seeds = preload("res://tools/asset_pipeline/tests/expedition_test_support.gd")
const Catalog = preload("res://gameplay/technical_room/project_catalog.gd")
const Kitchen = preload("res://gameplay/kitchen/kitchen_operations.gd")

var shell: Node
var wing: Node
var ops: RefCounted
var clock: RefCounted
var projects: RefCounted
var carry: CarriedItems
var runtime: ReceivingRuntime
var failures := 0
var checks := 0
var old_trip := ""
var paid_draft := {}
var waiting_batch := ""
var fixture_dir := ""

func _initialize() -> void:
	create_timer(480).timeout.connect(func(): quit(3))
	run.call_deferred()

func check(ok: bool, description: String) -> bool:
	checks += 1
	if not ok:
		failures += 1
		printerr("FAIL ", description)
	return ok

func run() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--fixtures="):
			fixture_dir = arg.trim_prefix("--fixtures=")
	shell = Shell.instantiate()
	shell.save_service = SaveService.new("user://project-continuation-%d" % OS.get_process_id())
	root.add_child(shell)
	shell.set_process(false)
	if check(shell.start_new_run(), "start legal run"):
		bind()
		if aligned_boundary() and check(shell.start_new_run(), "reset into catalogue run"):
			bind()
			prove_catalogue()
	shell.free()
	print("technical_room_continuation_tests: ", checks, " checks, ", failures, " failures")
	quit(int(failures != 0))

func bind() -> void:
	wing = shell.wing
	wing.set_process(false)
	wing.get_node("Player").set_physics_process(false)
	carry = wing.get_node("Player/CarriedItems")
	ops = wing.expeditions
	clock = wing.run_timeline.clock
	projects = wing.projects
	runtime = wing.get_node("ReceivingRuntime")

func advance_to(at: float) -> void:
	wing.run_timeline.advance(at - clock.elapsed)

func roundtrip(label: String) -> bool:
	var before := Snapshot.new().capture(wing)
	var error := Snapshot.new().validate(before)
	if not check(error.is_empty(), label + " • " + error):
		return false
	if not check(shell.save_and_exit() and shell.continue_run(), "ordinary Continue " + label):
		return false
	bind()
	return check(before == Snapshot.new().capture(wing), "exact snapshot roundtrip " + label)

func seed_item(host: String) -> ItemInstance:
	var world := wing.get_node_or_null("DevelopmentSetup/SeedItems/" + host + "/WorldItem") as WorldItem
	if world == null or not world.can_pickup_into(carry):
		return null
	var item := world.get_item_instance()
	if not world.pickup_into(carry):
		return null
	carry.select_index(carry.get_slots().find(item))
	return item

func pay(id: String, item: ItemInstance) -> bool:
	return projects.contribute(id, carry, item, func(): return true).ok

func dispatch(pair: Array, count: int, matches: Callable) -> String:
	if not ops.is_formed():
		ops.set_members(count)
	for lane: String in pair:
		if lane not in ops.affinities:
			ops.toggle_affinity(lane)
	var seed_value := Seeds.find_seed(ops, runtime, matches)
	if not check(seed_value >= 0, "find legal cargo for " + str(pair)):
		return ""
	ops.rng.seed = seed_value
	var result: Dictionary = ops.dispatch(ops.revision)
	return result.id if check(result.ok, "commit expedition") else ""

func aligned_boundary() -> bool:
	# Pick an ordinary Kitchen RNG stream whose third request is exactly at 750.
	var rng := RandomNumberGenerator.new()
	var interval := Kitchen.Config.INTERVAL
	var seed_value := 0
	while seed_value < 20000:
		rng.seed = seed_value
		var third_at := 0
		for request in 3:
			third_at += rng.randi_range(interval.x, interval.y)
		if third_at == 750:
			break
		seed_value += 1
	if not check(seed_value < 20000, "find a legal third Kitchen request at the shared boundary"):
		return false
	var initial := Kitchen.new(clock)
	initial.initialize(seed_value, 18)
	wing.kitchen.restore_state(initial.capture_state())
	advance_to(450.0)
	var id := "minor_injury_care"
	for host: String in ["Electronics_ComputerTower", "Electronics_Device", "Fuel_GasCylinder"]:
		if not check(pay(id, seed_item(host)), "fund at timestamp 450"):
			return false
	var light := func(outcome: Dictionary): return outcome.originals[0].health == "light"
	var first := dispatch(["Medical", "Morale"], 1, light)
	if first.is_empty(): return false
	ops.toggle_affinity("Medical")
	ops.toggle_affinity("Food")
	var seed2 := Seeds.find_seed(ops, runtime, light)
	var prediction := Seeds.seeded_outcome(ops, ops._pool, seed2)
	advance_to(750.0 - prediction.duration)
	ops.rng.seed = seed2
	var sent: Dictionary = ops.dispatch(ops.revision)
	if not check(sent.ok and ops.journeys[sent.id].return_at == 750.0, "align second actual return with deadline"):
		return false
	advance_to(750.0)
	var patients: Dictionary = ops.medical.capture_state()
	var a: Dictionary = patients[ops.medical.patient_id(first, 0)]
	var b: Dictionary = patients[ops.medical.patient_id(sent.id, 0)]
	check(a.recovery_at == a.admitted_at + 120.0 and b.recovery_at == 846.0 and b.admitted_at == 750.0, "existing Light deadline and improved admission at boundary")
	check(wing.fuel.reserve() == 30.0 and projects.has_completed(id) and wing.kitchen.capture_state().last_at == 750, "Fuel crossing, request, admission and Project settle together")
	advance_to(771.0)
	var medicine := seed_item("Medical_Antibiotics")
	var treated: Dictionary = wing.run_timeline.contribute_medical(carry, medicine, func(): return true)
	check(wing.ledger.summary().Medical.destinations.get("Medical") == 8, "Medical records eight Utility for an 80-second treatment budget")
	check(treated.ok and treated.recovered >= 1, "historical natural deadline drives shortest-first treatment")
	if dispatch(["Protection", "Weapons"], 2, Seeds.all_healthy).is_empty(): return false
	return roundtrip("old and new patients, early release and exact boundary")

func prove_catalogue() -> void:
	wing.incinerator.mark_warning_displayed()
	var zero := seed_item("Electronics_ComputerMouse")
	zero.contaminated = true
	check(wing.incinerator.incinerate(carry, zero, func(): return true) and wing.ledger.summary().Electronics.discarded == 0, "zero-Utility physical disposal is legal")
	var spoiled := seed_item("Food_Bread")
	spoiled.contaminated = true
	check(wing.incinerator.incinerate(carry, spoiled, func(): return true) and wing.ledger.summary().Food.discarded == 5,
		"contaminated starting Bread contributes five Discarded and zero Received")
	var initial_fuel := seed_item("Fuel_FirewoodPile")
	check(wing.fuel.contribute(carry, initial_fuel, func(): return true).wasted == 13, "baseline Fuel headroom applies to early receipt")
	check(wing.ledger.summary().Fuel.destinations.get("Bunker Fuel") == 18, "Fuel spends all 18 Utility including 13 overflow")
	var order := ["fuel_tank_refitting", "packmules", "resourceful_chef", "expanded_staging", "carry_harness",
		"route_planning", "local_knowledge", "fieldcraft", "minor_injury_care", "trauma_care", "word_of_mouth", "quick_feet", "supply_ledger"]
	for id: String in order:
		if not fund_and_power(id):
			return
		var due: float = projects.next_boundary_at()
		if id == "expanded_staging":
			for pair: Array in [["Food", "Fuel"], ["Medical", "Morale"], ["Fuel", "Weapons"], ["Protection", "Food"]]:
				if dispatch(pair, 1, Seeds.all_healthy).is_empty(): return
			advance_to(ops.next_return_at())
			while is_finite(ops.next_return_at()):
				advance_to(ops.next_return_at())
			if not check(runtime.lift_cycle.get_queued_batch_count() == 2 and not runtime.return_admission.capture_state().pending.is_empty(), "third waiter held until expansion"): return
			waiting_batch = runtime.return_admission.capture_state().pending[0].batch.batch_id
		advance_to(due - 1.0)
		if id == "packmules":
			old_trip = dispatch(["Electronics", "Fuel"], 1, Seeds.all_healthy)
			ops.set_members(4)
			var provision := seed_item("Morale_Ball")
			if not check(provision != null and ops.contribute(carry).ok, "real four-person paid draft before Packmules"): return
			paid_draft = ops.loadout.capture_state()
			check(wing.ledger.summary().Morale.destinations.Expedition == provision.get_utility_value(), "provision is Spent on draft acceptance")
		if id == "resourceful_chef":
			var food := seed_item("Food_PigCarcass")
			if food != null:
				check(wing.kitchen.contribute(carry, food, func(): return true).ok and wing.ledger.summary().Food.destinations.Kitchen == food.get_utility_value(), "Kitchen counts full raw supply before Chef changes subsequent issuance")
		var before: Dictionary = wing.ledger.summary()
		var old_reserve: float = wing.fuel.reserve()
		advance_to(due)
		if not check(projects.has_completed(id) and projects.current_id() == "", "completed " + id): return
		check(wing.ledger.summary() == before and is_equal_approx(wing.fuel.reserve(), old_reserve - 1.0/30.0), "completion has no second expense or fuel award")
		print("PROJECT_COMPLETE ", id, " at ", clock.elapsed)
		match id:
			"fuel_tank_refitting":
				var topup := seed_item("Fuel_PropaneTank")
				check(wing.fuel.capacity == 80 and topup != null and wing.fuel.contribute(carry, topup, func(): return true).ok and wing.fuel.reserve() > 60, "later top-up uses new headroom")
				if not roundtrip("reserve above 60"): return
			"packmules":
				check(ops.journeys[old_trip].status == "away" and ops.loadout.capture_state() == paid_draft and ops.loadout.raw_capacity == 97, "away expedition and refreshed paid draft")
				if not roundtrip("upgraded four-person draft"): return
				check(ops.return_capacity() == 97 - ops.loadout.submitted_bulk(), "restored provisions still subtract Bulk")
				if dispatch(["Medical","Food"], 4, Seeds.all_healthy).is_empty(): return
			"expanded_staging":
				var queue := runtime.receiving_manager.get_queued_batch_ids()
				check(queue.size() == 3 and queue[2] == waiting_batch and not wing.ledger.capture_state().presented.has(waiting_batch), "oldest waiter enters hidden third slot")
				if not roundtrip("three deposited batches plus active"): return
			"carry_harness":
				check(carry.max_bulk == 24 and carry.get_effective_bulk_limit() == 15, "Kitchen uses normal 24 at maximum overdue debt")
			"quick_feet":
				check(wing.get_node("Player").ground_speed_scale == 1.10, "ground speed applied once")
			"supply_ledger":
				check(before.Electronics.spent > 650 and before.Fuel.received > 0 and before.Fuel.destinations.has("Bunker Fuel"), "late unlock shows previous deliveries and service spending")
		if not flush_cargo(): return
	if not check(projects.rules().size() == 13 and roundtrip("complete catalogue and mixed Kitchen history"), "all 13 permanent benefits restored"): return
	var player := wing.get_node("Player")
	player.global_position = wing.get_node("Environment/Greybox/Anchors/WorkshopSafeSide").global_position
	player.rotation.y = -PI / 2
	player.camera.look_at(player.technical_room_station.global_position + Vector3.UP * 0.32)
	player._pitch = player.camera.rotation.x
	var valid := Snapshot.new().capture(wing)
	var changed := valid.duplicate(true)
	changed.projects.attempts[0].work -= 1.0
	check(not Snapshot.new().validate(changed).is_empty(), "reject unearned Project work")
	changed = valid.duplicate(true)
	changed.projects.attempts[0].receipts[0].applied += 1
	check(not Snapshot.new().validate(changed).is_empty(), "reject misallocated receipt")
	changed = valid.duplicate(true)
	changed.ledger.totals.Food.received += 1
	check(not Snapshot.new().validate(changed).is_empty(), "reject fabricated Received")
	changed = valid.duplicate(true)
	changed.kitchen.chef_from_event = 1
	check(not Snapshot.new().validate(changed).is_empty(), "reject retroactive Chef")
	if not fixture_dir.is_empty():
		var service := SaveService.new(fixture_dir.path_join("completed"))
		check(service.save_snapshot(valid).ok and service.load_snapshot().ok, "validated complete catalogue fixture")

func fund_and_power(id: String) -> bool:
	var hosts := wing.get_node("DevelopmentSetup/SeedItems")
	for node: Node in hosts.get_children():
		var world := node.get_node_or_null("WorldItem") as WorldItem
		if world == null or not projects.preview(id, world.get_item_instance()).ok:
			continue
		var item := seed_item(String(node.name))
		if item != null and not pay(id, item):
			return check(false, "seed contribution")
	for attempt in 20:
		if is_finite(projects.next_boundary_at()):
			return true
		var cost := Catalog.cost(id)
		var lane := "Electronics" if projects.credit("Electronics") < cost else "Fuel"
		var outstanding: int = cost - projects.credit(lane)
		if outstanding == 0:
			# Funded but insufficient future powered time. Use the bunker service.
			for node: Node in hosts.get_children():
				var world := node.get_node_or_null("WorldItem") as WorldItem
				if world != null and wing.fuel.preview(world.get_item_instance()).ok:
					var item := seed_item(String(node.name))
					if item != null: wing.fuel.contribute(carry, item, func(): return true)
					if is_finite(projects.next_boundary_at()): return true
		var target := mini(40, outstanding) if outstanding > 0 else 36
		var expedition := dispatch(["Electronics", "Fuel"], 2, func(outcome: Dictionary):
			var utility := 0
			for entry: String in outcome.manifest:
				var def := PrototypeItemCatalog.get_definition_by_id(StringName(entry))
				if def.storage_category == lane: utility += def.utility_value
			return utility >= target and Seeds.all_healthy(outcome))
		if expedition.is_empty() or not flush_cargo(id): return false
	return check(false, "could not fund and power " + id)

func flush_cargo(id := "") -> bool:
	for boundary in 250:
		if not is_finite(ops.next_return_at()) and runtime.receiving_manager.get_active_batch() == null:
			return true
		var cycle := runtime.lift_cycle
		if cycle.can_take_receiving():
			var took := false
			for world: WorldItem in runtime.deck_presenter.get_materialized_world_items():
				var item := world.get_item_instance()
				if not world.pickup_into(carry): continue
				carry.select_index(carry.get_slots().find(item))
				if id != "" and projects.preview(id, item).ok:
					if not check(pay(id, item), "returned item funds Project"): return false
				elif wing.fuel.preview(item).ok:
					if not check(wing.fuel.contribute(carry, item, func(): return true).ok, "returned Fuel refuels bunker"): return false
				else:
					if not check(wing.incinerator.incinerate(carry, item, func(): return true), "consume surplus through Incinerator"): return false
				took = true
				break
			if not check(took, "open deck has an accessible whole item"): return false
		else:
			var step := minf(cycle.seconds_to_boundary(), ops.next_return_at() - clock.elapsed)
			if not check(is_finite(step), "freight has a legal next boundary"): return false
			wing.run_timeline.advance(maxf(step, 0.000001))
			if not check(wing.get_run_error() == "", "freight clock " + wing.get_run_error()): return false
	return check(false, "freight did not drain")
