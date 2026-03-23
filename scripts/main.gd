extends Control

const ORDER_TEMPLATE: OrderDefinition = preload("res://resources/default_order.tres")
const UPGRADE_TEMPLATE: UpgradeDefinition = preload("res://resources/default_upgrade.tres")

signal order_changed
signal money_changed
signal upgrade_changed
signal status_changed

@onready var money_label: Label = $MarginContainer/VBoxContainer/MoneyLabel
@onready var status_label: Label = $MarginContainer/VBoxContainer/StatusLabel
@onready var order_label: Label = $MarginContainer/VBoxContainer/OrderLabel
@onready var upgrade_label: Label = $MarginContainer/VBoxContainer/UpgradeLabel
@onready var generate_button: Button = $MarginContainer/VBoxContainer/ButtonRow/GenerateButton
@onready var prepare_button: Button = $MarginContainer/VBoxContainer/ButtonRow/PrepareButton
@onready var serve_button: Button = $MarginContainer/VBoxContainer/ButtonRow/ServeButton
@onready var upgrade_button: Button = $MarginContainer/VBoxContainer/ButtonRow/UpgradeButton

var current_money: int = 0
var current_order_index: int = 0
var current_order: OrderDefinition
var upgrade_owned: bool = false
var upgrade_bonus: int = 0


func _ready() -> void:
	generate_button.pressed.connect(_on_generate_pressed)
	prepare_button.pressed.connect(_on_prepare_pressed)
	serve_button.pressed.connect(_on_serve_pressed)
	upgrade_button.pressed.connect(_on_upgrade_pressed)
	order_changed.connect(_refresh_ui)
	money_changed.connect(_refresh_ui)
	upgrade_changed.connect(_refresh_ui)
	status_changed.connect(_refresh_ui)
	_generate_order()
	_refresh_ui()


func _generate_order() -> void:
	current_order_index += 1
	current_order = ORDER_TEMPLATE.duplicate(true) as OrderDefinition
	current_order.customer_name = "顾客 %d" % current_order_index
	current_order.prepared = false
	status_label.text = "状态：收到新订单"
	order_changed.emit()
	status_changed.emit()


func _on_generate_pressed() -> void:
	if current_order != null and not current_order.prepared:
		status_label.text = "状态：这单还没做完，不能跳过"
		_refresh_ui()
		return
	_generate_order()


func _on_prepare_pressed() -> void:
	if current_order == null:
		status_label.text = "状态：现在没有订单"
		_refresh_ui()
		return
	current_order.prepared = true
	status_label.text = "状态：汉堡已经制作完成"
	order_changed.emit()
	status_changed.emit()


func _on_serve_pressed() -> void:
	if current_order == null:
		status_label.text = "状态：现在没有可出餐的订单"
		_refresh_ui()
		return
	if not current_order.prepared:
		status_label.text = "状态：先完成汉堡制作，再出餐"
		_refresh_ui()
		return
	var earned_money: int = current_order.reward + upgrade_bonus
	current_money += earned_money
	status_label.text = "状态：成功出餐，获得 %d 金钱" % earned_money
	money_changed.emit()
	_generate_order()


func _on_upgrade_pressed() -> void:
	if upgrade_owned:
		status_label.text = "状态：升级已经购买过了"
		_refresh_ui()
		return
	if current_money < UPGRADE_TEMPLATE.cost:
		status_label.text = "状态：金钱不足，无法购买升级"
		_refresh_ui()
		return
	current_money -= UPGRADE_TEMPLATE.cost
	upgrade_owned = true
	upgrade_bonus += UPGRADE_TEMPLATE.reward_bonus
	status_label.text = "状态：已购买升级，出餐收益提升"
	money_changed.emit()
	upgrade_changed.emit()
	status_changed.emit()


func _refresh_ui() -> void:
	money_label.text = "金钱：%d" % current_money
	if current_order == null:
		order_label.text = "订单：暂无订单"
		prepare_button.disabled = true
		serve_button.disabled = true
	else:
		var order_state: String = current_order.prepared ? "已制作" : "待制作"
		order_label.text = "订单：%s 要求 %s，基础收益 %d，状态 %s" % [current_order.customer_name, current_order.burger_name, current_order.reward, order_state]
		prepare_button.disabled = current_order.prepared
		serve_button.disabled = not current_order.prepared
	if upgrade_owned:
		upgrade_label.text = "升级：%s 已购买，额外收益 +%d" % [UPGRADE_TEMPLATE.upgrade_name, upgrade_bonus]
		upgrade_button.disabled = true
	else:
		upgrade_label.text = "升级：%s，价格 %d，效果：%s" % [UPGRADE_TEMPLATE.upgrade_name, UPGRADE_TEMPLATE.cost, UPGRADE_TEMPLATE.description]
		upgrade_button.disabled = current_money < UPGRADE_TEMPLATE.cost
