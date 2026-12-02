extends Node
class_name ReceivingManager

const MAX_QUEUED_BATCHES: int = 2

signal active_batch_changed(batch_id: String)
signal active_batch_drained(batch_id: String)
signal deposit_rejected(batch_id: String)
signal contents_changed

var _active_batch_id: String = ""
var queue_capacity := MAX_QUEUED_BATCHES
var _queued_batch_ids: Array[String] = []
var _deposited_batches: Dictionary = {}


func capture_state() -> Dictionary:
	var batches: Array[Dictionary] = []
	for batch: LootBatch in _deposited_batches.values():
		batches.append(batch.to_snapshot())
	return {"active": _active_batch_id, "queue": _queued_batch_ids.duplicate(), "batches": batches}


func restore_state(state: Dictionary, batches: Dictionary) -> void:
	_active_batch_id = state.active
	_queued_batch_ids.assign(state.queue)
	_deposited_batches.clear()
	for snapshot: Dictionary in state.batches:
		_deposited_batches[snapshot.batch_id] = batches[snapshot.batch_id]


## Read-only distinction for upstream admission. Invalid always wins over full.
enum DepositEligibility { INVALID, CAPACITY_FULL, AVAILABLE }


func get_deposit_eligibility(batch: LootBatch) -> DepositEligibility:
	if (
		batch == null
		or batch.preparation_state != LootBatch.STATE_PREPARED
		or batch.is_drained()
		or batch.batch_id.is_empty()
		or _deposited_batches.has(batch.batch_id)
	):
		return DepositEligibility.INVALID
	return DepositEligibility.AVAILABLE if has_deposit_capacity() else DepositEligibility.CAPACITY_FULL


func has_deposit_capacity() -> bool:
	return _active_batch_id.is_empty() or _queued_batch_ids.size() < queue_capacity


func deposit_batch(batch: LootBatch, commit_handover: Callable = Callable()) -> bool:
	if get_deposit_eligibility(batch) != DepositEligibility.AVAILABLE:
		deposit_rejected.emit("" if batch == null else batch.batch_id)
		return false

	_deposited_batches[batch.batch_id] = batch
	var activates := _active_batch_id.is_empty()
	if activates:
		_active_batch_id = batch.batch_id
	else:
		_queued_batch_ids.append(batch.batch_id)
	# The upstream owner settles the transfer before any observers see the deposit.
	if commit_handover.is_valid():
		commit_handover.call()
	if activates:
		active_batch_changed.emit(_active_batch_id)
	contents_changed.emit()
	return true


func get_active_batch_id() -> String:
	return _active_batch_id


func get_queued_batch_ids() -> PackedStringArray:
	return PackedStringArray(_queued_batch_ids)


func get_active_batch() -> LootBatch:
	return get_deposited_batch(_active_batch_id)


func get_deposited_batch(batch_id: String) -> LootBatch:
	if not _deposited_batches.has(batch_id):
		return null
	return _deposited_batches[batch_id] as LootBatch


func release_entry(batch_id: String, entry_id: String, item_instance_id: String) -> bool:
	if batch_id != _active_batch_id:
		return false
	var active_batch: LootBatch = get_active_batch()
	if active_batch == null:
		return false
	if not active_batch.mark_entry_released(entry_id, item_instance_id):
		return false
	if active_batch.is_drained():
		active_batch_drained.emit(batch_id)
	contents_changed.emit()
	return true


func retire_drained_active_after_close() -> String:
	var active_batch: LootBatch = get_active_batch()
	if active_batch == null or not active_batch.is_drained():
		return ""

	_deposited_batches.erase(_active_batch_id)
	_active_batch_id = ""
	if not _queued_batch_ids.is_empty():
		_active_batch_id = _queued_batch_ids[0]
		_queued_batch_ids.remove_at(0)
	active_batch_changed.emit(_active_batch_id)
	contents_changed.emit()
	return _active_batch_id
