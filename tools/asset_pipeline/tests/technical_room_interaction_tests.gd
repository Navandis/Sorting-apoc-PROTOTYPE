extends "res://tools/asset_pipeline/tests/medical_interaction_tests.gd"

const Snapshot = preload("res://gameplay/run/run_snapshot.gd")
var evidence := ""
var fixture_dir := ""

func run() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--evidence-dir="):
			evidence = arg.trim_prefix("--evidence-dir=")
		if arg.begins_with("--fixtures="):
			fixture_dir = arg.trim_prefix("--fixtures=")
	shell = Shell.instantiate()
	shell.save_service = SaveService.new("user://project-interaction-%d" % OS.get_process_id())
	root.add_child(shell)
	shell.set_process(false)
	if check(shell.start_new_run(), "start isolated F5 run"):
		bind_wing()
		await exercise_projects()
	shell.free()
	print("technical_room_interaction_tests: ", "PASS" if failures == 0 else "FAIL", " failures=", failures)
	quit(int(failures != 0))

func bind_wing() -> void:
	super()
	panel = wing.technical_panel

func aim_room(extra := 0.0) -> void:
	var anchor := wing.get_node("Environment/Greybox/Anchors/WorkshopSafeSide") as Marker3D
	player.global_position = anchor.global_position + Vector3.LEFT * extra
	player.rotation.y = -PI / 2
	player.camera.look_at(player.technical_room_station.global_position + Vector3.UP * 0.32)
	player._pitch = player.camera.rotation.x
	await physics_frame
	await physics_frame

func open_room() -> void:
	if DisplayServer.get_name() == "headless":
		player.technical_room_requested.emit()
		await key_event(KEY_F, false)
	else:
		await key_tap(KEY_F)

func exercise_projects() -> void:
	await aim_room(4.0)
	await open_room()
	check(not panel.is_open(), "reach guard outside frontage")
	var mouse := take_authored("Electronics_ComputerMouse")
	var tower := take_authored("Electronics_ComputerTower")
	var device := take_authored("Electronics_Device")
	var cylinder := take_authored("Fuel_GasCylinder")
	if not check(mouse != null and tower != null and device != null and cylinder != null, "carry four physical authored objects"):
		return
	var runtime: ReceivingRuntime = wing.get_node("ReceivingRuntime")
	for pair: Array in [["Electronics", "Food"], ["Fuel", "Medical"]]:
		ops.toggle_affinity(pair[0])
		ops.toggle_affinity(pair[1])
		ops.rng.seed = TestSeeds.find_seed(ops, runtime, TestSeeds.all_healthy)
		if not check(ops.dispatch(ops.revision).ok, "commit genuine cargo"):
			return
	timeline.advance(735.0)
	await aim_room()
	if not check(player.can_reach_technical_room(), "real Technical Room frontage ray"):
		return
	save_fixture("funding")
	await shot("frontage")
	await open_room()
	if not check(paused and panel.is_open(), "F opens catalogue and owns global pause"):
		return
	var before_wheel: ItemInstance = carry.get_selected_item()
	var wheel_on_list := InputEventMouseButton.new()
	wheel_on_list.button_index = MOUSE_BUTTON_WHEEL_DOWN
	wheel_on_list.pressed = true
	wheel_on_list.position = panel._entries.fieldcraft.get_global_rect().get_center()
	root.push_input(wheel_on_list, true)
	wheel_on_list.pressed = false
	root.push_input(wheel_on_list, true)
	await process_frame
	check(carry.get_item_count() == 4 and carry.get_selected_item() == before_wheel, "catalogue scrolling preserves one of four carried selections")
	click(panel._entries.supply_ledger)
	await key_tap(KEY_E)
	if not check(wing.projects.current_id() == "supply_ledger" and wing.projects.credit("Electronics") == 1, "first E commits inspected Supply Ledger (selected " + panel.selected + ")"): return
	click(panel._entries.quick_feet)
	await key_tap(KEY_E)
	check(carry.get_items().has(tower) and wing.projects.current_id() == "supply_ledger", "browsing cannot redirect funding")
	click(panel._entries.supply_ledger)
	click(panel._cancel)
	await key_tap(KEY_E)
	check(panel._confirm.visible and carry.get_items().has(tower), "confirmation blocks E")
	click(panel._confirm.get_child(1).get_child(1))
	check(wing.projects.current_id() == "" and wing.projects.has_spent_item(mouse.instance_id), "forfeit retains the spent item")
	await key_tap(KEY_2)
	await key_event(KEY_E, true)
	await key_event(KEY_E, true, true)
	await key_event(KEY_E, true)
	check(wing.projects.credit("Electronics") == 28 and carry.get_items().has(device), "repeated E consumes one item")
	await key_event(KEY_E, false)
	var shell_time: float = timeline.clock.elapsed
	var lift_before: Dictionary = runtime.lift_cycle.capture_state()
	var kitchen_before: Dictionary = wing.kitchen.capture_state()
	var expeditions_before: Dictionary = ops.capture_state()
	timeline.advance(50.0)
	check(timeline.clock.elapsed == shell_time and runtime.lift_cycle.capture_state() == lift_before and wing.kitchen.capture_state() == kitchen_before and ops.capture_state() == expeditions_before, "all owners share paused time")
	await shot("partial-funding")
	await key_tap(KEY_ESCAPE)
	if not roundtrip("partial funding"):
		return
	runtime = wing.get_node("ReceivingRuntime")
	cylinder = carry.get_slots()[3]
	await open_room()
	await key_tap(KEY_3)
	await key_tap(KEY_E)
	check(wing.projects.credit("Electronics") == 30 and panel._result.text.contains("Waste 10"), "whole Electronic Device overflows")
	await key_tap(KEY_4)
	shell.set_menu_open(true)
	await key_tap(KEY_E)
	check(carry.get_items().has(cylinder), "menu over catalogue blocks payment")
	shell.set_menu_open(false)
	await key_tap(KEY_E)
	timeline.advance(100)
	check(wing.projects.work_seconds() == 0 and wing.projects.next_boundary_at() == INF and wing.fuel.reserve() == 30.5, "final whole Fuel item starts automatically with zero paused work")
	shell.request_pause("test_other", true)
	panel.close_top()
	check(paused and shell.pause_owners.keys() == ["test_other"], "closing releases only the Technical Room pause")
	shell.request_pause("test_other", false)
	timeline.advance(35.0)
	check(wing.projects.work_seconds() == 15 and wing.projects.status_text().contains("Waiting for power"), "power loss preserves 15 earned seconds")
	await shot("external-power-wait")
	var stock := take_authored("Fuel_Canister")
	player.global_position = player.fuel_station.global_position + Vector3(0, 0, 1.3)
	player.global_position.y = 0.05
	player.camera.look_at(player.fuel_station.global_position)
	await physics_frame
	await physics_frame
	if not check(stock != null and player.can_reach_fuel(), "refuel from the authored cabinet approach"):
		return
	if DisplayServer.get_name() == "headless":
		player.fuel_requested.emit()
	else:
		await key_tap(KEY_F)
	await key_tap(KEY_E)
	await key_tap(KEY_ESCAPE)
	if not check(wing.fuel.has_spent_item(stock.instance_id) and is_finite(wing.projects.next_boundary_at()), "native cabinet transaction resumes work"):
		return
	var first_received: Dictionary = wing.ledger.summary()
	var partial_take := false
	for world: WorldItem in runtime.deck_presenter.get_materialized_world_items():
		if world.pickup_into(carry):
			partial_take = true
			break
	check(partial_take and runtime.lift_cycle.can_take_receiving() and wing.ledger.summary() == first_received, "partially unload presented batch without recount")
	timeline.advance(wing.projects.next_boundary_at() - timeline.clock.elapsed - 5.0)
	await aim_room()
	save_fixture("late-ledger")
	if not roundtrip("five powered seconds left"):
		return
	var invalid := Snapshot.new().capture(wing)
	invalid.receiving.cycle.shutter_y -= 0.5
	check(not Snapshot.new().validate(invalid).is_empty(), "a partially raised shutter cannot claim OPEN presentation")
	var before_purchase: Dictionary = wing.ledger.summary()
	timeline.advance(5.0)
	check(wing.projects.has_completed("supply_ledger") and wing.ledger.summary() == before_purchase and wing.projects.current_id() == "", "late unlock retains the full prior run")
	check(wing._collection_hud._project_notice.visible, "external completion notice")
	await shot("completion")
	await open_room()
	click(panel._ledger_button)
	check(panel._report.visible and panel._destinations.text.contains("Technical Room") and panel._destinations.text.contains("Bunker Fuel"), "report lists accepted destinations")
	await shot("supply-ledger")
	var selection: ItemInstance = carry.get_selected_item()
	var wheel := InputEventMouseButton.new()
	wheel.button_index = MOUSE_BUTTON_WHEEL_DOWN
	wheel.pressed = true
	wheel.position = panel._report_grid.global_position + Vector2(32, 32)
	Input.parse_input_event(wheel)
	Input.flush_buffered_events()
	await process_frame
	check(carry.get_selected_item() == selection, "report scrolling preserves carried selection")
	await key_tap(KEY_ESCAPE)
	await key_tap(KEY_F)
	check(not paused and not player.world_input_blocked and not panel.is_open(), "ESC returns to Projects and F restores world controls")
	if not roundtrip("late report with partial OPEN cargo"):
		return
	check(wing.ledger.summary() == before_purchase, "Continue never recounts the same OPEN batch")
	await movement_after_close()
	check(shell.start_new_run() and shell.wing.projects.rules().is_empty() and shell.wing.ledger.summary().Fuel.spent == 0, "New Run resets all Project and Ledger state")
	bind_wing()
	await active_cue_pause()

func movement_after_close() -> void:
	player.set_physics_process(true)
	var from := player.global_position
	await key_event(KEY_S, true)
	for frame in 10: await physics_frame
	await key_event(KEY_S, false)
	check(player.global_position.distance_to(from) > 0.1, "ground movement resumes")
	var ladder: FixedLadder = get_nodes_in_group("fixed_ladders").filter(wing.is_ancestor_of)[0]
	player.global_position = ladder.get_climb_anchor_world_position() + ladder.get_ladder_forward_world() * 0.04
	player.rotation.y = ladder.get_ladder_yaw_world()
	await physics_frame
	await physics_frame
	var start_y := player.global_position.y
	await key_event(KEY_W, true)
	for frame in 14: await physics_frame
	await key_event(KEY_W, false)
	check(player.is_ladder_attached() and player.global_position.y > start_y, "native forward input attaches and climbs the authored ladder")
	player.set_physics_process(false)

func active_cue_pause() -> void:
	var runtime: ReceivingRuntime = wing.get_node("ReceivingRuntime")
	ops.toggle_affinity("Medical")
	ops.toggle_affinity("Food")
	ops.rng.seed = TestSeeds.find_seed(ops, runtime, func(outcome: Dictionary): return outcome.originals[0].health == "light")
	var first: Dictionary = ops.dispatch(ops.revision)
	if not check(first.ok, "dispatch an injured original for pause proof"): return
	timeline.advance(100.0)
	ops.toggle_affinity("Morale")
	ops.toggle_affinity("Fuel")
	ops.rng.seed = TestSeeds.find_seed(ops, runtime, TestSeeds.all_healthy)
	var away: Dictionary = ops.dispatch(ops.revision)
	if not check(away.ok, "commit another crew still away"): return
	timeline.advance(ops.journeys[first.id].return_at - timeline.clock.elapsed)
	await aim_room()
	var cue: AudioStreamPlayer3D = runtime.lift_cycle.get_node("Arrival")
	if not check(ops.medical.active_count() == 1 and cue.playing and ops.journeys[away.id].status == "away", "active arrival, patient and away crew at panel open"): return
	await open_room()
	var before := Snapshot.new().capture(wing)
	wing.set_process(true)
	await create_timer(0.25).timeout
	timeline.advance(650.0)
	check(cue.stream_paused and Snapshot.new().capture(wing) == before, "paused cue and exact Fuel, Kitchen, Medical, journey, lift and clock state")
	await key_tap(KEY_F)
	await create_timer(0.16).timeout
	check(not cue.stream_paused and timeline.clock.elapsed > before.timeline.elapsed, "cue and shared clock resume on F")
	wing.set_process(false)

func click(button: Button) -> void:
	if DisplayServer.get_name() == "headless":
		button.pressed.emit()
		return
	var rect := button.get_global_rect()
	var scroll := button.get_parent().get_parent() as ScrollContainer
	if scroll != null:
		scroll.ensure_control_visible(button)
		rect = button.get_global_rect()
	var position := rect.get_center()
	var motion := InputEventMouseMotion.new()
	motion.position = position
	motion.global_position = position
	root.push_input(motion, true)
	for down: bool in [true, false]:
		var event := InputEventMouseButton.new()
		event.button_index = MOUSE_BUTTON_LEFT
		event.position = position
		event.global_position = position
		event.pressed = down
		root.push_input(event, true)
	if button in panel._entries.values() and not button.button_pressed:
		var hovered := root.gui_get_hovered_control()
		printerr("Catalogue click missed ", button.text, " at ", position, " hovered ", hovered)

func roundtrip(label: String) -> bool:
	var snapshot := Snapshot.new().capture(wing)
	if not check(shell.save_and_exit() and shell.continue_run(), "Save & Exit / Continue " + label + " " + shell.status_label.text):
		return false
	bind_wing()
	return check(not panel.is_open() and not paused and Snapshot.new().capture(wing) == snapshot, "exact closed-panel restoration " + label)

func save_fixture(label: String) -> void:
	if fixture_dir.is_empty():
		return
	var service := SaveService.new(fixture_dir.path_join(label))
	var result := service.save_snapshot(Snapshot.new().capture(wing))
	check(result.ok and service.load_snapshot().ok, "validated walkthrough fixture " + label)

func shot(label: String) -> void:
	if evidence.is_empty() or DisplayServer.get_name() == "headless":
		return
	await process_frame
	await RenderingServer.frame_post_draw
	var picture := root.get_texture().get_image()
	var width := picture.get_width()
	var path := evidence.path_join("screenshots/%d-%s.png" % [width, label])
	check(picture.save_png(path) == OK, "capture " + label)
