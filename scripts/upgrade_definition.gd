extends Resource
class_name UpgradeDefinition

@export var upgrade_name: String = "加速烤台"
@export var cost: int = 10
@export var reward_bonus: int = 2
@export var satisfaction_gain_bonus: int = 0
@export var timeout_satisfaction_loss_reduction: int = 0
@export var patience_bonus_seconds: float = 0.0
@export var description: String = "每成功出餐额外 +2 金钱"
