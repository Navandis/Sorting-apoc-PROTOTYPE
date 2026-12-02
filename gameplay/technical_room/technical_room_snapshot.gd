extends RefCounted

const Catalog = preload("res://gameplay/technical_room/project_catalog.gd")
const FuelConfig = preload("res://gameplay/fuel/fuel_test_config.gd")

## Insertion order is the activation revision saved by each later commitment.
var activations := {}
var receipts := {}

func valid_revision(revision: Variant, at: float) -> bool:
	if not revision is int or revision < 0 or revision > activations.size():
		return false
	var index := 0
	for ended: float in activations.values():
		if (index < revision and ended > at) or (index >= revision and ended < at):
			return false
		index += 1
	return true

func rules(revision: int) -> Array:
	return activations.keys().slice(0, revision)

func validate(state: Dictionary, elapsed: float, items: Dictionary, prefix: String, seed_definition: Callable) -> String:
	if not state.get("attempts") is Array:
		return "Missing Project history"
	var previous := 0.0
	for index in state.attempts.size():
		var attempt: Variant = state.attempts[index]
		if not attempt is Dictionary or not Catalog.ENTRIES.has(attempt.get("project")) or activations.has(attempt.project) \
				or not attempt.get("receipts") is Array or attempt.receipts.is_empty() \
				or not attempt.get("funded_at") is float or not attempt.get("power_start") is float \
				or not attempt.get("work") is float or not is_finite(attempt.work) or not attempt.get("end_at") is float:
			return "Invalid Project attempt"
		var id: String = attempt.project
		var cost := Catalog.cost(id)
		var credit := {"Electronics": 0, "Fuel": 0}
		var funded_at := -1.0
		for receipt: Variant in attempt.receipts:
			if not receipt is Dictionary or not receipt.get("item_id") is String or receipt.item_id.is_empty() \
					or not receipt.get("definition_id") is String or not receipt.get("contaminated") is bool \
					or not credit.has(receipt.get("lane")) or not receipt.get("raw") is int \
					or not receipt.get("at") is float or not is_finite(receipt.at) or receipt.at < previous or receipt.at > elapsed \
					or not receipt.get("applied") is int or not receipt.get("wasted") is int:
				return "Invalid Project receipt"
			var key: String = receipt.item_id
			if items.has(key) or receipts.has(key) or (key.begins_with(prefix) and receipt.definition_id != seed_definition.call(key.trim_prefix(prefix))):
				return "Invalid Project item ownership: " + key
			var def := PrototypeItemCatalog.get_definition_by_id(StringName(receipt.definition_id))
			if def == null or def.storage_category != receipt.lane or String(def.utility_id) != receipt.lane or def.bulk <= 0:
				return "Invalid Project material"
			var item := ItemInstance.new(def, key)
			item.contaminated = receipt.contaminated
			var raw := item.get_utility_value()
			var applied := mini(cost - int(credit[receipt.lane]), raw)
			if applied <= 0 or receipt.raw != raw or receipt.applied != applied or receipt.wasted != raw - applied:
				return "Invalid Project material credit or overflow"
			previous = receipt.at
			credit[receipt.lane] += applied
			receipts[key] = receipt
			if credit.Fuel == cost and credit.Electronics == cost:
				funded_at = previous
		if attempt.get("credit") != credit or attempt.funded_at != funded_at:
			return "Project funding disagrees with contributions"
		match attempt.get("state"):
			"current":
				if index != state.attempts.size() - 1 or attempt.end_at != -1.0:
					return "Only the last Project may be current"
			"completed", "cancelled":
				if not is_finite(attempt.end_at) or attempt.end_at < previous or attempt.end_at > elapsed:
					return "Invalid Project terminal time"
				previous = attempt.end_at
				if attempt.state == "completed":
					activations[id] = previous
			_:
				return "Unknown Project state"
	return ""

## Use only the Fuel validator's replayed reserve segments. Reconcile the
## tentative activation order before any candidate state is installed.
func validate_work(attempts: Array, elapsed: float, spans: Array) -> String:
	for attempt: Dictionary in attempts:
		if attempt.funded_at < 0:
			if attempt.power_start != -1.0 or attempt.work != 0.0 or attempt.state == "completed":
				return "Unfunded Project earned work"
			continue
		var end: float = elapsed if attempt.state == "current" else attempt.end_at
		var start_power := _powered_at(spans, attempt.funded_at)
		var work := _powered_at(spans, end) - start_power
		var duration := Catalog.duration(attempt.project)
		if attempt.power_start != start_power or absf(work - attempt.work) > 0.0000001:
			return "Project work disagrees with Fuel history"
		var target := start_power + duration
		var finish := INF
		for span: Dictionary in spans:
			if span.at > end:
				break
			if span.total + FuelConfig.powered_interval(span.reserve, span.at, minf(end, span.until)) >= target \
					or (target - span.total <= maxf(0.0, (span.reserve - FuelConfig.PROJECT_MINIMUM) * FuelConfig.SECONDS_PER_UTILITY) \
					and span.at + (target - span.total) <= minf(end, span.until)):
				finish = span.at + (target - span.total)
				break
		if (attempt.state == "completed" and (finish != end or attempt.work != duration)) \
				or (attempt.state != "completed" and finish != INF):
			return "Project completion disagrees with powered deadline"
	return ""

func _powered_at(spans: Array, at: float) -> float:
	for span: Dictionary in spans:
		if at <= span.until:
			return span.total + FuelConfig.powered_interval(span.reserve, span.at, at)
	return 0.0
