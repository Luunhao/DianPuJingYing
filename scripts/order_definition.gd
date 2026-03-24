extends Resource
class_name OrderDefinition

@export var customer_name: String = "顾客"
@export var burger_name: String = "基础汉堡"
@export var reward: int = 8
@export var priority_label: String = "普通"
@export var priority_bonus: int = 0
@export var patience_seconds: float = 12.0
@export var prepared: bool = false
@export var is_peak_order: bool = false
@export var pacing_label: String = "常规"
@export var pacing_reward_bonus: int = 0
@export var pacing_patience_multiplier: float = 1.0
