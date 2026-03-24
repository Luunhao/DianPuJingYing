class_name SmokeTree
extends SceneTree

var main_scene: Control


func _initialize() -> void:
	print("[VALIDATION][LOAD] CLI 验证脚本启动")
	var main_scene_resource: PackedScene = load("res://scenes/main.tscn")
	_require_phase(main_scene_resource != null, "LOAD", "主场景资源加载失败")
	main_scene = main_scene_resource.instantiate()
	root.add_child(main_scene)
	await process_frame
	_check_load_phase()
	_check_interaction_phase()
	print("[VALIDATION][DONE] 顾客满意度、升级分支与最近结算记录自检通过")
	quit(0)


func _check_load_phase() -> void:
	_require_phase(main_scene != null, "LOAD", "主场景实例化失败")
	_require_phase(main_scene.get_node_or_null("MarginContainer/VBoxContainer/MoneyLabel") != null, "LOAD", "缺少 MoneyLabel 节点")
	_require_phase(main_scene.get_node_or_null("MarginContainer/VBoxContainer/SatisfactionLabel") != null, "LOAD", "缺少 SatisfactionLabel 节点")
	_require_phase(main_scene.get_node_or_null("MarginContainer/VBoxContainer/StatusLabel") != null, "LOAD", "缺少 StatusLabel 节点")
	_require_phase(main_scene.get_node_or_null("MarginContainer/VBoxContainer/OrderLabel") != null, "LOAD", "缺少 OrderLabel 节点")
	_require_phase(main_scene.get_node_or_null("MarginContainer/VBoxContainer/UpgradeLabel") != null, "LOAD", "缺少 UpgradeLabel 节点")
	_require_phase(main_scene.get_node_or_null("MarginContainer/VBoxContainer/SettlementHistoryLabel") != null, "LOAD", "缺少 SettlementHistoryLabel 节点")
	_require_phase(main_scene.get_node_or_null("MarginContainer/VBoxContainer/ButtonRow/GenerateButton") != null, "LOAD", "缺少 GenerateButton 节点")
	_require_phase(main_scene.get_node_or_null("MarginContainer/VBoxContainer/ButtonRow/PrepareButton") != null, "LOAD", "缺少 PrepareButton 节点")
	_require_phase(main_scene.get_node_or_null("MarginContainer/VBoxContainer/ButtonRow/ServeButton") != null, "LOAD", "缺少 ServeButton 节点")
	_require_phase(main_scene.get_node_or_null("MarginContainer/VBoxContainer/UpgradeButtonRow/RewardUpgradeButton") != null, "LOAD", "缺少 RewardUpgradeButton 节点")
	_require_phase(main_scene.get_node_or_null("MarginContainer/VBoxContainer/UpgradeButtonRow/ServiceUpgradeButton") != null, "LOAD", "缺少 ServiceUpgradeButton 节点")
	_require_phase(main_scene.get_node_or_null("MarginContainer/VBoxContainer/UpgradeButtonRow/PatienceUpgradeButton") != null, "LOAD", "缺少 PatienceUpgradeButton 节点")


func _check_interaction_phase() -> void:
	var money_label: Label = main_scene.get_node("MarginContainer/VBoxContainer/MoneyLabel")
	var satisfaction_label: Label = main_scene.get_node("MarginContainer/VBoxContainer/SatisfactionLabel")
	var status_label: Label = main_scene.get_node("MarginContainer/VBoxContainer/StatusLabel")
	var order_label: Label = main_scene.get_node("MarginContainer/VBoxContainer/OrderLabel")
	var upgrade_label: Label = main_scene.get_node("MarginContainer/VBoxContainer/UpgradeLabel")
	var settlement_history_label: Label = main_scene.get_node("MarginContainer/VBoxContainer/SettlementHistoryLabel")
	var reward_button: Button = main_scene.get_node("MarginContainer/VBoxContainer/UpgradeButtonRow/RewardUpgradeButton")
	var service_button: Button = main_scene.get_node("MarginContainer/VBoxContainer/UpgradeButtonRow/ServiceUpgradeButton")
	var patience_button: Button = main_scene.get_node("MarginContainer/VBoxContainer/UpgradeButtonRow/PatienceUpgradeButton")

	var main_script := main_scene as Node
	_require_phase(money_label.text == "金钱：0", "INTERACTION", "初始金钱应为 0")
	_require_phase(satisfaction_label.text.find("顾客满意度：70/100") != -1, "INTERACTION", "初始满意度应为 70")
	_require_phase(order_label.text.find("顾客 1") != -1, "INTERACTION", "初始订单应为第 1 位顾客")
	_require_phase(order_label.text.find("经典汉堡") != -1, "INTERACTION", "初始订单应为经典汉堡")
	_require_phase(order_label.text.find("优先级 普通") != -1, "INTERACTION", "初始订单应显示普通优先级")
	_require_phase(order_label.text.find("剩余耐心 12秒") != -1, "INTERACTION", "初始订单应显示耐心时长")
	_require_phase(status_label.text.find("收到新订单") != -1, "INTERACTION", "初始状态应显示收到新订单")

	main_script.call("_advance_order_timer", 8.2)
	_require_phase(order_label.text.find("警告") != -1, "INTERACTION", "订单接近超时时应进入警告状态")
	_require_phase(order_label.text.find("剩余耐心 4秒") != -1, "INTERACTION", "警告状态下订单耐心应显示为 4 秒")

	main_script.call("_advance_order_timer", 4.1)
	_require_phase(status_label.text.find("超时离开") != -1, "INTERACTION", "订单超时后应显示离开状态")
	_require_phase(status_label.text.find("高峰订单") != -1, "INTERACTION", "高峰订单超时后状态应提示高峰")
	_require_phase(satisfaction_label.text.find("顾客满意度：58/100") != -1, "INTERACTION", "订单超时后满意度应下降到 58")
	_require_phase(order_label.text.find("顾客 2") != -1, "INTERACTION", "订单超时后应自动生成第 2 单")
	_require_phase(order_label.text.find("双层汉堡") != -1, "INTERACTION", "超时后第 2 单应为双层汉堡")
	_require_phase(order_label.text.find("优先级 优先") != -1, "INTERACTION", "超时后第 2 单应显示优先级")
	_require_phase(order_label.text.find("节奏 高峰") != -1, "INTERACTION", "超时后第 2 单应显示高峰节奏")
	_require_phase(order_label.text.find("x0.75") != -1, "INTERACTION", "高峰订单应显示耐心倍率")
	_require_phase(order_label.text.find("剩余耐心 6秒") != -1, "INTERACTION", "高峰订单应按倍率显示更短耐心")
	_require_phase(money_label.text == "金钱：0", "INTERACTION", "订单超时不应增加金钱")

	main_script.call("_on_prepare_pressed")
	_require_phase(order_label.text.find("已制作") != -1, "INTERACTION", "制作后订单应显示已制作")
	_require_phase(order_label.text.find("耐心暂停") != -1, "INTERACTION", "制作后订单应显示耐心暂停")
	main_script.call("_advance_order_timer", 20.0)
	_require_phase(order_label.text.find("顾客 2") != -1, "INTERACTION", "已制作订单等待时不应被超时替换")
	_require_phase(order_label.text.find("双层汉堡") != -1, "INTERACTION", "已制作订单等待时应保持当前订单")
	main_script.call("_on_serve_pressed")
	_require_phase(money_label.text == "金钱：16", "INTERACTION", "第 2 单出餐后金钱应为 16")
	_require_phase(satisfaction_label.text.find("顾客满意度：66/100") != -1, "INTERACTION", "第 2 单出餐后满意度应为 66")
	_require_phase(settlement_history_label.text.find("最近结算：") != -1, "INTERACTION", "第 2 单出餐后应显示最近结算标题")
	_require_phase(settlement_history_label.text.find("1. 顾客 2 双层汉堡｜高峰｜基础 10｜额外 +6｜总计 16") != -1, "INTERACTION", "第 2 单出餐后最近结算应记录第 2 单")
	_require_phase(order_label.text.find("顾客 3") != -1, "INTERACTION", "出餐后应自动生成第 3 单")
	_require_phase(order_label.text.find("芝士汉堡") != -1, "INTERACTION", "第 3 单应为芝士汉堡")
	_require_phase(order_label.text.find("剩余耐心 14秒") != -1, "INTERACTION", "第 3 单应显示对应耐心")
	_require_phase(order_label.text.find("节奏 常规") != -1, "INTERACTION", "普通订单应显示常规节奏")

	main_script.call("_on_prepare_pressed")
	main_script.call("_advance_order_timer", 5.0)
	_require_phase(order_label.text.find("顾客 3") != -1, "INTERACTION", "已制作订单等待时应保持当前订单")
	_require_phase(order_label.text.find("耐心暂停") != -1, "INTERACTION", "已制作订单等待时应保持耐心暂停")
	main_script.call("_on_serve_pressed")
	_require_phase(money_label.text == "金钱：29", "INTERACTION", "第 3 单出餐后金钱应为 29")
	_require_phase(satisfaction_label.text.find("顾客满意度：74/100") != -1, "INTERACTION", "第 3 单出餐后满意度应为 74")
	_require_phase(settlement_history_label.text.find("1. 顾客 3 芝士汉堡｜常规｜基础 12｜额外 +1｜总计 13") != -1, "INTERACTION", "第 3 单出餐后最近结算应记录第 3 单")
	_require_phase(settlement_history_label.text.find("2. 顾客 2 双层汉堡｜高峰｜基础 10｜额外 +6｜总计 16") != -1, "INTERACTION", "第 3 单出餐后最近结算应保留第 2 单")
	_require_phase(order_label.text.find("顾客 4") != -1, "INTERACTION", "出餐后应自动生成第 4 单")
	_require_phase(order_label.text.find("经典汉堡") != -1, "INTERACTION", "第 4 单应循环回经典汉堡")

	main_script.call("_on_reward_upgrade_pressed")
	_require_phase(upgrade_label.text.find("已购买 1/3") != -1, "INTERACTION", "购买第一个升级分支后应显示已购买 1/3")
	_require_phase(reward_button.disabled, "INTERACTION", "收益分支购买后应被禁用")
	_require_phase(money_label.text == "金钱：20", "INTERACTION", "购买第一个升级分支后金钱应扣除成本")

	main_script.call("_on_prepare_pressed")
	main_script.call("_on_serve_pressed")
	_require_phase(money_label.text == "金钱：32", "INTERACTION", "购买收益分支后第 4 单出餐应获得额外收益")
	_require_phase(satisfaction_label.text.find("顾客满意度：82/100") != -1, "INTERACTION", "第 4 单出餐后满意度应为 82")
	_require_phase(settlement_history_label.text.find("1. 顾客 4 经典汉堡｜常规｜基础 8｜额外 +4｜总计 12") != -1, "INTERACTION", "第 4 单出餐后最近结算应记录第 4 单")
	_require_phase(settlement_history_label.text.find("2. 顾客 3 芝士汉堡｜常规｜基础 12｜额外 +1｜总计 13") != -1, "INTERACTION", "第 4 单出餐后最近结算应保留第 3 单")
	_require_phase(settlement_history_label.text.find("3. 顾客 2 双层汉堡｜高峰｜基础 10｜额外 +6｜总计 16") != -1, "INTERACTION", "第 4 单出餐后最近结算应保留第 2 单")
	_require_phase(order_label.text.find("顾客 5") != -1, "INTERACTION", "第四次出餐后应继续生成第 5 单")
	_require_phase(order_label.text.find("双层汉堡") != -1, "INTERACTION", "第 5 单应继续轮换回双层汉堡")
	_require_phase(order_label.text.find("节奏 高峰") != -1, "INTERACTION", "第 5 单应继续显示高峰节奏")

	main_script.call("_on_service_upgrade_pressed")
	_require_phase(upgrade_label.text.find("满意度 +4") != -1, "INTERACTION", "购买满意度分支后应显示满意度加成")
	_require_phase(service_button.disabled, "INTERACTION", "满意度分支购买后应被禁用")
	_require_phase(money_label.text == "金钱：21", "INTERACTION", "购买满意度分支后金钱应扣除成本")

	main_script.call("_on_patience_upgrade_pressed")
	_require_phase(upgrade_label.text.find("耐心 +3秒") != -1, "INTERACTION", "购买耐心分支后应显示耐心加成")
	_require_phase(patience_button.disabled, "INTERACTION", "耐心分支购买后应被禁用")
	_require_phase(money_label.text == "金钱：8", "INTERACTION", "购买耐心分支后金钱应扣除成本")

	main_script.call("_on_prepare_pressed")
	main_script.call("_on_serve_pressed")
	_require_phase(money_label.text == "金钱：27", "INTERACTION", "购买三分支后第 5 单出餐应获得累计收益")
	_require_phase(satisfaction_label.text.find("顾客满意度：94/100") != -1, "INTERACTION", "第 5 单出餐后满意度应为 94")
	_require_phase(settlement_history_label.text.find("1. 顾客 5 双层汉堡｜高峰｜基础 10｜额外 +9｜总计 19") != -1, "INTERACTION", "第 5 单出餐后最近结算应记录第 5 单")
	_require_phase(settlement_history_label.text.find("2. 顾客 4 经典汉堡｜常规｜基础 8｜额外 +4｜总计 12") != -1, "INTERACTION", "第 5 单出餐后最近结算应保留第 4 单")
	_require_phase(settlement_history_label.text.find("3. 顾客 3 芝士汉堡｜常规｜基础 12｜额外 +1｜总计 13") != -1, "INTERACTION", "第 5 单出餐后最近结算应保留第 3 单")
	_require_phase(settlement_history_label.text.find("顾客 2 双层汉堡｜高峰｜基础 10｜额外 +6｜总计 16") == -1, "INTERACTION", "最近结算记录应只保留最近 3 条")
	_require_phase(order_label.text.find("顾客 6") != -1, "INTERACTION", "第五次出餐后应继续生成第 6 单")
	_require_phase(order_label.text.find("剩余耐心 15秒") != -1, "INTERACTION", "耐心分支应让新订单显示 15 秒耐心")
	_require_phase(order_label.text.find("经典汉堡") != -1, "INTERACTION", "第 6 单应继续循环回经典汉堡")
	_require_phase(upgrade_label.text.find("已购买 3/3") != -1, "INTERACTION", "三分支都购买后应显示已购买 3/3")


func _require_phase(condition: bool, phase: String, message: String) -> void:
	if condition:
		return
	push_error("[VALIDATION][%s] %s" % [phase, message])
	quit(1)
