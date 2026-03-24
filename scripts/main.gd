extends Control

const ORDER_VARIANTS: Array[OrderDefinition] = [
    preload("res://resources/order_variants/classic_burger.tres"),
    preload("res://resources/order_variants/double_burger.tres"),
    preload("res://resources/order_variants/cheese_burger.tres"),
]
const UPGRADE_BRANCHES: Array[UpgradeDefinition] = [
    preload("res://resources/default_upgrade.tres"),
    preload("res://resources/upgrade_branches/service_training.tres"),
    preload("res://resources/upgrade_branches/patience_training.tres"),
]
const ORDER_WARNING_THRESHOLD: float = 4.0
const ORDER_CRITICAL_THRESHOLD: float = 1.0
const SATISFACTION_MIN: int = 0
const SATISFACTION_MAX: int = 100
const SETTLEMENT_HISTORY_LIMIT: int = 3

signal order_changed
signal money_changed
signal upgrade_changed
signal status_changed
signal satisfaction_changed

@onready var money_label: Label = $MarginContainer/VBoxContainer/MoneyLabel
@onready var satisfaction_label: Label = $MarginContainer/VBoxContainer/SatisfactionLabel
@onready var status_label: Label = $MarginContainer/VBoxContainer/StatusLabel
@onready var order_label: Label = $MarginContainer/VBoxContainer/OrderLabel
@onready var upgrade_label: Label = $MarginContainer/VBoxContainer/UpgradeLabel
@onready var settlement_history_label: Label = $MarginContainer/VBoxContainer/SettlementHistoryLabel
@onready var generate_button: Button = $MarginContainer/VBoxContainer/ButtonRow/GenerateButton
@onready var prepare_button: Button = $MarginContainer/VBoxContainer/ButtonRow/PrepareButton
@onready var serve_button: Button = $MarginContainer/VBoxContainer/ButtonRow/ServeButton
@onready var upgrade_branch_buttons: Array[Button] = [
    $MarginContainer/VBoxContainer/UpgradeButtonRow/RewardUpgradeButton,
    $MarginContainer/VBoxContainer/UpgradeButtonRow/ServiceUpgradeButton,
    $MarginContainer/VBoxContainer/UpgradeButtonRow/PatienceUpgradeButton,
]

var current_money: int = 0
var current_order_index: int = 0
var current_order: OrderDefinition
var current_order_remaining_patience: float = 0.0
var customer_satisfaction: int = 70
var upgrade_branch_owned: Array[bool] = [false, false, false]
var upgrade_reward_bonus: int = 0
var upgrade_satisfaction_gain_bonus: int = 0
var upgrade_timeout_satisfaction_loss_reduction: int = 0
var upgrade_patience_bonus_seconds: float = 0.0
var recent_settlement_history: Array[String] = []


func _ready() -> void:
    set_process(true)
    generate_button.pressed.connect(_on_generate_pressed)
    prepare_button.pressed.connect(_on_prepare_pressed)
    serve_button.pressed.connect(_on_serve_pressed)
    upgrade_branch_buttons[0].pressed.connect(_on_reward_upgrade_pressed)
    upgrade_branch_buttons[1].pressed.connect(_on_service_upgrade_pressed)
    upgrade_branch_buttons[2].pressed.connect(_on_patience_upgrade_pressed)
    order_changed.connect(_refresh_ui)
    money_changed.connect(_refresh_ui)
    upgrade_changed.connect(_refresh_ui)
    status_changed.connect(_refresh_ui)
    satisfaction_changed.connect(_refresh_ui)
    _generate_order()
    _refresh_ui()


func _process(delta: float) -> void:
    _advance_order_timer(delta)


func _advance_order_timer(delta: float) -> void:
    if current_order == null or current_order.prepared:
        return
    current_order_remaining_patience = max(current_order_remaining_patience - delta, 0.0)
    if current_order_remaining_patience > 0.0:
        order_changed.emit()
        status_changed.emit()
        return
    var expired_customer_name: String = current_order.customer_name
    var timeout_penalty: int = max(12 - upgrade_timeout_satisfaction_loss_reduction, 0)
    _adjust_satisfaction(-timeout_penalty)
    var pressure_kind: String = _get_pacing_state_label(current_order)
    _generate_order("紧急：%s 的%s订单超时离开，满意度下降，已自动生成下一单" % [expired_customer_name, pressure_kind])


func _generate_order(status_message: String = "状态：收到新订单") -> void:
    current_order_index += 1
    var template_index: int = (current_order_index - 1) % ORDER_VARIANTS.size()
    var order_template: OrderDefinition = ORDER_VARIANTS[template_index]
    current_order = order_template.duplicate(true) as OrderDefinition
    current_order.customer_name = "顾客 %d" % current_order_index
    current_order.prepared = false
    current_order_remaining_patience = max((current_order.patience_seconds * current_order.pacing_patience_multiplier) + upgrade_patience_bonus_seconds, 1.0)
    if current_order.priority_label == "":
        current_order.priority_label = "普通"
    if current_order.pacing_label == "":
        current_order.pacing_label = "常规"
    if status_message == "状态：收到新订单" and current_order.is_peak_order:
        status_message = "状态：收到高峰订单"
    status_label.text = status_message
    order_changed.emit()
    status_changed.emit()
    satisfaction_changed.emit()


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
    status_label.text = "状态：汉堡已经制作完成，耐心暂停"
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
    var satisfaction_bonus: int = _get_satisfaction_bonus()
    var earned_money: int = current_order.reward + current_order.priority_bonus + current_order.pacing_reward_bonus + upgrade_reward_bonus + satisfaction_bonus
    current_money += earned_money
    _adjust_satisfaction(8 + upgrade_satisfaction_gain_bonus)
    _push_settlement_record(_build_settlement_record(current_order, earned_money, satisfaction_bonus))
    money_changed.emit()
    satisfaction_changed.emit()
    _generate_order("状态：成功出餐，获得 %d 金钱，满意度 %s" % [earned_money, _get_satisfaction_state_label()])


func _on_reward_upgrade_pressed() -> void:
    _purchase_upgrade_branch(0)


func _on_service_upgrade_pressed() -> void:
    _purchase_upgrade_branch(1)


func _on_patience_upgrade_pressed() -> void:
    _purchase_upgrade_branch(2)


func _purchase_upgrade_branch(branch_index: int) -> void:
    var branch: UpgradeDefinition = UPGRADE_BRANCHES[branch_index]
    if upgrade_branch_owned[branch_index]:
        status_label.text = "状态：%s 已购买过了" % branch.upgrade_name
        _refresh_ui()
        return
    if current_money < branch.cost:
        status_label.text = "状态：金钱不足，无法购买%s" % branch.upgrade_name
        _refresh_ui()
        return
    current_money -= branch.cost
    upgrade_branch_owned[branch_index] = true
    upgrade_reward_bonus += branch.reward_bonus
    upgrade_satisfaction_gain_bonus += branch.satisfaction_gain_bonus
    upgrade_timeout_satisfaction_loss_reduction += branch.timeout_satisfaction_loss_reduction
    upgrade_patience_bonus_seconds += branch.patience_bonus_seconds
    status_label.text = "状态：已购买升级分支：%s" % branch.upgrade_name
    money_changed.emit()
    upgrade_changed.emit()
    status_changed.emit()


func _adjust_satisfaction(delta: int) -> void:
    customer_satisfaction = int(clamp(customer_satisfaction + delta, SATISFACTION_MIN, SATISFACTION_MAX))


func _get_satisfaction_bonus() -> int:
    if customer_satisfaction >= 90:
        return 3
    if customer_satisfaction >= 70:
        return 2
    if customer_satisfaction >= 40:
        return 1
    return 0


func _get_satisfaction_state_label() -> String:
    if customer_satisfaction >= 90:
        return "火爆"
    if customer_satisfaction >= 70:
        return "热络"
    if customer_satisfaction >= 40:
        return "平稳"
    return "低迷"


func _build_settlement_record(order: OrderDefinition, earned_money: int, satisfaction_bonus: int) -> String:
    var extra_reward: int = order.priority_bonus + order.pacing_reward_bonus + upgrade_reward_bonus + satisfaction_bonus
    return "%s %s｜%s｜基础 %d｜额外 +%d｜总计 %d" % [order.customer_name, order.burger_name, _get_pacing_state_label(order), order.reward, extra_reward, earned_money]


func _push_settlement_record(record: String) -> void:
    recent_settlement_history.insert(0, record)
    while recent_settlement_history.size() > SETTLEMENT_HISTORY_LIMIT:
        recent_settlement_history.pop_back()


func _get_pacing_state_label(order: OrderDefinition) -> String:
    if order == null:
        return "常规"
    if order.is_peak_order:
        return "高峰"
    return "常规"


func _format_pacing_multiplier(order: OrderDefinition) -> String:
    if order == null:
        return "x1.00"
    return "x%.2f" % order.pacing_patience_multiplier


func _get_order_state_label() -> String:
    if current_order == null:
        return "暂无订单"
    if current_order.prepared:
        return "已制作，耐心暂停"
    var remaining_seconds: int = max(int(ceil(current_order_remaining_patience)), 0)
    if current_order_remaining_patience <= ORDER_CRITICAL_THRESHOLD:
        return "紧急，剩余耐心 %d秒" % remaining_seconds
    if current_order_remaining_patience <= ORDER_WARNING_THRESHOLD:
        return "警告，剩余耐心 %d秒" % remaining_seconds
    return "待制作，剩余耐心 %d秒" % remaining_seconds


func _get_order_tint() -> Color:
    if current_order == null:
        return Color(1.0, 1.0, 1.0)
    if current_order.prepared:
        return Color(0.7, 0.9, 1.0)
    if current_order_remaining_patience <= ORDER_CRITICAL_THRESHOLD:
        return Color(1.0, 0.35, 0.35)
    if current_order_remaining_patience <= ORDER_WARNING_THRESHOLD:
        return Color(1.0, 0.84, 0.25)
    return Color(1.0, 1.0, 1.0)


func _get_status_tint() -> Color:
    if status_label.text.find("超时") != -1 or status_label.text.find("紧急") != -1:
        return Color(1.0, 0.42, 0.42)
    if current_order != null and not current_order.prepared and current_order_remaining_patience <= ORDER_WARNING_THRESHOLD:
        return Color(1.0, 0.84, 0.25)
    return Color(1.0, 1.0, 1.0)


func _refresh_ui() -> void:
    money_label.text = "金钱：%d" % current_money
    satisfaction_label.text = "顾客满意度：%d/100（%s，结算加成 +%d）" % [customer_satisfaction, _get_satisfaction_state_label(), _get_satisfaction_bonus()]
    if current_order == null:
        order_label.text = "订单：暂无订单"
        prepare_button.disabled = true
        serve_button.disabled = true
        order_label.modulate = Color(1.0, 1.0, 1.0)
    else:
        order_label.text = "订单：%s 要求 %s，基础收益 %d，优先级 %s（+%d），节奏 %s（+%d，%s），状态 %s" % [current_order.customer_name, current_order.burger_name, current_order.reward, current_order.priority_label, current_order.priority_bonus, current_order.pacing_label, current_order.pacing_reward_bonus, _format_pacing_multiplier(current_order), _get_order_state_label()]
        order_label.modulate = _get_order_tint()
        prepare_button.disabled = current_order.prepared
        serve_button.disabled = not current_order.prepared
    status_label.modulate = _get_status_tint()

    if recent_settlement_history.is_empty():
        settlement_history_label.text = "最近结算：暂无记录"
    else:
        var history_lines: Array[String] = []
        for index in range(recent_settlement_history.size()):
            history_lines.append("%d. %s" % [index + 1, recent_settlement_history[index]])
        settlement_history_label.text = "最近结算：\n%s" % "\n".join(history_lines)

    var owned_branch_count: int = 0
    var branch_summaries: Array[String] = []
    for i in range(UPGRADE_BRANCHES.size()):
        var branch: UpgradeDefinition = UPGRADE_BRANCHES[i]
        var is_owned: bool = upgrade_branch_owned[i]
        if is_owned:
            owned_branch_count += 1
        upgrade_branch_buttons[i].text = "%s\n价格 %d\n%s" % [branch.upgrade_name, branch.cost, branch.description]
        upgrade_branch_buttons[i].disabled = is_owned or current_money < branch.cost
        branch_summaries.append("%s%s" % [branch.upgrade_name, "（已购买）" if is_owned else ""])

    upgrade_label.text = "升级：已购买 %d/%d 分支 | %s | 收益 +%d | 满意度 +%d | 耐心 +%d秒" % [owned_branch_count, UPGRADE_BRANCHES.size(), ", ".join(branch_summaries), upgrade_reward_bonus, upgrade_satisfaction_gain_bonus, int(round(upgrade_patience_bonus_seconds))]
