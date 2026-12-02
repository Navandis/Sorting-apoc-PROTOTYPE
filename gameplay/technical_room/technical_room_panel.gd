extends CanvasLayer

const Catalog = preload("res://gameplay/technical_room/project_catalog.gd")
const ACCENT := Color("#a7e3cc")

signal panel_toggled

var operations: RefCounted
var ledger: RefCounted
var carry: CarriedItems
var station_reachable: Callable
var pause_owner: Node
var selected := "carry_harness"
var _view := ColorRect.new()
var _body := HBoxContainer.new()
var _details := VBoxContainer.new()
var _confirm := VBoxContainer.new()
var _report := VBoxContainer.new()
var _entries := {}
var _ledger_button: Button
var _title: Label
var _bonus: Label
var _price: Label
var _status: Label
var _material: Label
var _quote: Label
var _result: Label
var _warning: Label
var _cancel: Button
var _report_grid := GridContainer.new()
var _destinations: Label
var _e_down := false
var _f_down := false

func _ready() -> void:
	layer = 56
	process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(_view)
	_view.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_view.color = Color(0.01, 0.018, 0.02, 0.86)
	var card := PanelContainer.new()
	_view.add_child(card)
	card.anchor_left = 0.08
	card.anchor_right = 0.92
	card.anchor_top = 0.07
	card.anchor_bottom = 0.90
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#162225")
	style.border_color = Color("#557d72")
	style.set_border_width_all(1)
	style.set_content_margin_all(24)
	card.add_theme_stylebox_override("panel", style)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 12)
	card.add_child(column)
	var header := HBoxContainer.new()
	column.add_child(header)
	_label(header, "TECHNICAL ROOM", 27).size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_label(header, "Run paused", 16).modulate = ACCENT
	_button(header, "[F] Close", close_top)
	_status = _label(column, "", 18)
	_status.modulate = ACCENT
	column.add_child(HSeparator.new())
	column.add_child(_body)
	_body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_body.add_theme_constant_override("separation", 30)
	var list := _scroll_column(_body)
	list.get_parent().size_flags_horizontal = Control.SIZE_FILL
	list.get_parent().custom_minimum_size.x = 356
	for id: String in Catalog.ENTRIES:
		var button := _button(list, Catalog.title(id), _browse.bind(id))
		button.alignment = HORIZONTAL_ALIGNMENT_LEFT
		button.custom_minimum_size.y = 46
		button.toggle_mode = true
		_entries[id] = button
	var detail_column := _scroll_column(_body)
	detail_column.add_child(_details)
	_details.add_theme_constant_override("separation", 12)
	_title = _label(_details, "", 26)
	_bonus = _label(_details, "", 18, true)
	_price = _label(_details, "", 18, true)
	_details.add_child(HSeparator.new())
	_material = _label(_details, "", 19, true)
	var controls := HBoxContainer.new()
	_details.add_child(controls)
	_button(controls, "‹ Previous item", carry.select_previous)
	_button(controls, "Next item ›", carry.select_next)
	_label(controls, "  [1–0]", 15)
	_quote = _label(_details, "", 18, true)
	_result = _label(_details, "", 16, true)
	_result.modulate = ACCENT
	_cancel = _button(_details, "Cancel committed Project…", _ask_cancel)
	_ledger_button = _button(column, "Open Supply Ledger", _open_report)
	column.add_child(_confirm)
	_confirm.add_theme_constant_override("separation", 12)
	_warning = _label(_confirm, "", 21, true)
	var decisions := HBoxContainer.new()
	_confirm.add_child(decisions)
	_button(decisions, "Keep Project", close_top)
	_button(decisions, "Forfeit materials and work", _forfeit)
	column.add_child(_report)
	_report.size_flags_vertical = Control.SIZE_EXPAND_FILL
	var report_column := _scroll_column(_report)
	report_column.add_theme_constant_override("separation", 14)
	_label(report_column, "Supply Ledger", 25)
	_label(report_column, "Utility since New Run", 17)
	var report_body := HBoxContainer.new()
	report_body.add_theme_constant_override("separation", 68)
	report_column.add_child(report_body)
	report_body.add_child(_report_grid)
	_report_grid.columns = 4
	_report_grid.add_theme_constant_override("v_separation", 10)
	_report_grid.add_theme_constant_override("h_separation", 30)
	for heading: String in ["Category", "Received", "Spent", "Discarded"]:
		_label(_report_grid, heading, 18).modulate = ACCENT
	for category: String in ledger.CATEGORIES:
		_label(_report_grid, category, 17)
		for field: String in ["received", "spent", "discarded"]:
			_label(_report_grid, "", 17).name = category + field
	_destinations = _label(report_body, "", 18, true)
	_destinations.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_button(_report, "Back to Projects", close_top)
	_view.hide()
	_confirm.hide()
	_report.hide()
	carry.selection_changed.connect(func(_i): _refresh())
	operations.changed.connect(_refresh)

func _scroll_column(parent: Control) -> VBoxContainer:
	var scroll := ScrollContainer.new()
	scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	parent.add_child(scroll)
	var column := VBoxContainer.new()
	column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(column)
	return column

func _button(parent: Control, caption: String, action: Callable) -> Button:
	var button := Button.new()
	button.text = caption
	button.add_theme_font_size_override("font_size", 20)
	button.focus_mode = Control.FOCUS_NONE
	button.pressed.connect(action)
	parent.add_child(button)
	return button

func _label(parent: Control, caption: String, size_px: int, wrap := false) -> Label:
	var label := Label.new()
	label.text = caption
	label.add_theme_font_size_override("font_size", maxi(20, size_px))
	if wrap:
		label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	parent.add_child(label)
	return label

func is_open() -> bool:
	return _view.visible

func open_panel() -> void:
	if is_open() or not station_reachable.call() or get_tree().paused:
		return
	if operations.current_id() != "":
		selected = operations.current_id()
	_e_down = Input.is_key_pressed(KEY_E)
	_f_down = true
	_view.show()
	_body.show()
	_result.text = ""
	pause_owner.request_pause("technical_room", true)
	_refresh()
	panel_toggled.emit()

func _topmost() -> bool:
	return is_open() and pause_owner.pause_owners.size() == 1 and pause_owner.pause_owners.has("technical_room")

func _can_contribute(id: String) -> bool:
	return _topmost() and _body.visible and selected == id and station_reachable.call()

func _browse(id: String) -> void:
	if not _topmost() or not _body.visible:
		return
	selected = id
	_result.text = ""
	_refresh()

func _refresh() -> void:
	if not is_open():
		return
	var committed: String = operations.current_id()
	_status.text = operations.status_text()
	for id: String in _entries:
		var button: Button = _entries[id]
		button.text = Catalog.title(id) + ("  ✓" if operations.has_completed(id) else "  •" if id == committed else "")
		button.set_pressed_no_signal(id == selected)
	_title.text = Catalog.title(selected)
	_bonus.text = Catalog.description(selected)
	var cost := Catalog.cost(selected)
	_price.text = "%d Fuel  /  %d Electronics\n%d min powered work" % [cost, cost, roundi(Catalog.duration(selected) / 60.0)]
	var item: ItemInstance = carry.get_selected_item()
	_material.text = "No carried item selected" if item == null else "%s   •   %s" % [item.get_display_name(), item.utility_text()]
	var preview: Dictionary = operations.preview(selected, item)
	_quote.text = "[E] Supply whole item   •   Credit %d   •   Waste %d" % [preview.applied, preview.wasted] if preview.ok else ("Project complete" if operations.has_completed(selected) else preview.reason)
	_cancel.visible = committed == selected
	_ledger_button.visible = _body.visible and operations.has_completed("supply_ledger")

func _ask_cancel() -> void:
	if not _can_contribute(selected) or selected != operations.current_id():
		return
	_body.hide()
	_ledger_button.hide()
	_warning.text = "Cancel %s? All supplied materials and earned work will be lost." % Catalog.title(selected)
	_confirm.show()

func _forfeit() -> void:
	if _topmost() and _confirm.visible and station_reachable.call() and operations.current_id() == selected:
		operations.cancel_current()
		close_top()
		_result.text = "Project cancelled. Supplied materials were forfeited."

func _open_report() -> void:
	if not _topmost() or not _body.visible or not operations.has_completed("supply_ledger"):
		return
	var totals: Dictionary = ledger.summary()
	var lines := PackedStringArray()
	for category: String in ledger.CATEGORIES:
		for field: String in ["received", "spent", "discarded"]:
			_report_grid.get_node(category + field).text = str(totals[category][field])
		var detail := PackedStringArray()
		for destination: String in totals[category].destinations:
			detail.append("%s %d" % [destination, totals[category].destinations[destination]])
		if not detail.is_empty():
			lines.append(category + "   •   " + ", ".join(detail))
	_destinations.text = "Spent by destination\n" + ("No spending yet." if lines.is_empty() else "\n".join(lines))
	_body.hide()
	_ledger_button.hide()
	_report.show()

func close_top() -> bool:
	if not is_open():
		return false
	if _confirm.visible or _report.visible:
		_confirm.hide()
		_report.hide()
		_body.show()
		_refresh()
	else:
		_view.hide()
		pause_owner.request_pause("technical_room", false)
		panel_toggled.emit()
	return true

func _input(event: InputEvent) -> void:
	if not is_open() or not event is InputEventKey:
		return
	if event.keycode == KEY_ESCAPE:
		return # RunShell owns the close stack and fresh Escape guard.
	if not _topmost():
		if event.keycode == KEY_E:
			_e_down = event.pressed
		if event.keycode == KEY_F:
			_f_down = event.pressed
		return
	match event.keycode:
		KEY_E:
			var fresh: bool = event.pressed and not event.echo and not _e_down
			_e_down = event.pressed
			if fresh and _can_contribute(selected):
				var id := selected
				var quote: Dictionary = operations.contribute(id, carry, carry.get_selected_item(), _can_contribute.bind(id))
				_result.text = "Credited %d %s   •   Waste %d" % [quote.applied, quote.lane, quote.wasted] if quote.ok else quote.reason
		KEY_F:
			var fresh: bool = event.pressed and not event.echo and not _f_down
			_f_down = event.pressed
			if fresh:
				close_top()
		_:
			if _body.visible:
				carry._unhandled_input(event)
	get_viewport().set_input_as_handled()
