class_name IntWrapper
extends RefCounted

## stores int, and if value changes, emits signals (ex for UI)


signal changed()
signal changed_to(new:int)
signal increased_by(abs_diff:int)
signal decreased_by(abs_diff:int)

var upper_limit:int = INT64_MAX:
	set(new):
		upper_limit = new
		_clamp_val()

var lower_limit:int = -INT64_MAX:
	set(new):
		lower_limit = new
		_clamp_val()

var _value:int = 0
var value:int:
	set(new):
		new = clampi(new, lower_limit, upper_limit)
		var diff:int = new - _value
		_value = new
		_check_changes(diff)
	get():
		return _value


func _init(base:int) -> void:
	value = base


func set_limits(lower:int, upper:int) -> IntWrapper:
	upper_limit = upper
	lower_limit = lower
	return self

func limit_max(to:int) -> IntWrapper:
	upper_limit = to
	return self

func limit_min(to:int) -> IntWrapper:
	lower_limit = to
	return self


func copy() ->IntWrapper:
	return IntWrapper.new(value).set_limits(lower_limit, upper_limit)


func _clamp_val() -> void:
	value = clampi(value, lower_limit, upper_limit)

func _check_changes(diff:int) -> void:
	if diff == 0:  return
	changed.emit()
	changed_to.emit(_value)
	if diff > 0:
		increased_by.emit(diff)
	elif diff < 0:
		decreased_by.emit(-diff)
	
