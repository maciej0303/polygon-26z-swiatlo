extends Node

## autoload with game data
# maybe not best practice, but convenient

var max_base_health:IntWrapper = IntWrapper.new(100)
var base_health:IntWrapper = max_base_health.copy()
