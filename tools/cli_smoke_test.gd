class_name SmokeTree
extends SceneTree

var main_scene: Control


func _initialize() -> void:
	print("[VALIDATION] CLI 验证脚本启动")
	main_scene = load("res://scenes/main.tscn").instantiate()
	root.add_child(main_scene)
	await process_frame
	_check_loop()
	print("[VALIDATION] 顾客满意度与升级分支自检通过")
	quit(0)


func _check_loop() -> void:
	var money_label: Label = main_scene.get_node("MarginContainer/VBoxContainer/MoneyLabel")
	var satisfaction_label: Label = main_scene.get_node("MarginContainer/VBoxContainer/SatisfactionLabel")
	var status_label: Label = main_scene.get_node("MarginContainer/VBoxContainer/StatusLabel")
	var order_label: Label = main_scene.get_node("MarginContainer/VBoxContainer/OrderLabel")
	var upgrade_label: Label = main_scene.get_node("MarginContainer/VBoxContainer/UpgradeLabel")
	var reward_button: Button = main_scene.get_node("MarginContainer/VBoxContainer/UpgradeButtonRow/RewardUpgradeButton")
	var service_button: Button = main_scene.get_node("MarginContainer/VBoxContainer/UpgradeButtonRow/ServiceUpgradeButton")
	var patience_button: Button = main_scene.get_node("MarginContainer/VBoxContainer/UpgradeButtonRow/PatienceUpgradeButton")

	var main_script := main_scene as Node
	_require(money_label.text == "金钱：0", "初始金钱应为 0")
	_require(satisfaction_label.text.find("顾客满意度：70/100") != -1, "初始满意度应为 70")
	_require(order_label.text.find("顾客 1") != -1, "初始订单应为第 1 位顾客")
	_require(order_label.text.find("经典汉堡") != -1, "初始订单应为经典汉堡")
	_require(order_label.text.find("优先级 普通") != -1, "初始订单应显示普通优先级")
	_require(order_label.text.find("剩余耐心 12秒") != -1, "初始订单应显示耐心时长")
	_require(status_label.text.find("收到新订单") != -1, "初始状态应显示收到新订单")

	main_script.call("_advance_order_timer", 8.2)
	_require(order_label.text.find("警告") != -1, "订单接近超时时应进入警告状态")
	_require(order_label.text.find("剩余耐心 4秒") != -1, "警告状态下订单耐心应显示为 4 秒")

	main_script.call("_advance_order_timer", 4.1)
	_require(status_label.text.find("超时离开") != -1, "订单超时后应显示离开状态")
	_require(status_label.text.find("高峰订单") != -1, "高峰订单超时后状态应提示高峰")
	_require(satisfaction_label.text.find("顾客满意度：58/100") != -1, "订单超时后满意度应下降到 58")
	_require(order_label.text.find("顾客 2") != -1, "订单超时后应自动生成第 2 单")
	_require(order_label.text.find("双层汉堡") != -1, "超时后第 2 单应为双层汉堡")
	_require(order_label.text.find("优先级 优先") != -1, "超时后第 2 单应显示优先级")
	_require(order_label.text.find("节奏 高峰") != -1, "超时后第 2 单应显示高峰节奏")
	_require(order_label.text.find("x0.75") != -1, "高峰订单应显示耐心倍率")
	_require(order_label.text.find("剩余耐心 6秒") != -1, "高峰订单应按倍率显示更短耐心")
	_require(money_label.text == "金钱：0", "订单超时不应增加金钱")

	main_script.call("_on_prepare_pressed")
	_require(order_label.text.find("已制作") != -1, "制作后订单应显示已制作")
	_require(order_label.text.find("耐心暂停") != -1, "制作后订单应显示耐心暂停")
	main_script.call("_advance_order_timer", 20.0)
	_require(order_label.text.find("顾客 2") != -1, "已制作订单等待时不应被超时替换")
	_require(order_label.text.find("双层汉堡") != -1, "已制作订单等待时应保持当前订单")
	main_script.call("_on_serve_pressed")
	_require(money_label.text == "金钱：16", "第 2 单出餐后金钱应为 16")
	_require(satisfaction_label.text.find("顾客满意度：66/100") != -1, "第 2 单出餐后满意度应为 66")
	_require(order_label.text.find("顾客 3") != -1, "出餐后应自动生成第 3 单")
	_require(order_label.text.find("芝士汉堡") != -1, "第 3 单应为芝士汉堡")
	_require(order_label.text.find("剩余耐心 14秒") != -1, "第 3 单应显示对应耐心")
	_require(order_label.text.find("节奏 常规") != -1, "普通订单应显示常规节奏")

	main_script.call("_on_prepare_pressed")
	main_script.call("_advance_order_timer", 5.0)
	_require(order_label.text.find("顾客 3") != -1, "已制作订单等待时应保持当前订单")
	_require(order_label.text.find("耐心暂停") != -1, "已制作订单等待时应保持耐心暂停")
	main_script.call("_on_serve_pressed")
	_require(money_label.text == "金钱：26", "第 3 单出餐后金钱应为 26")
	_require(satisfaction_label.text.find("顾客满意度：74/100") != -1, "第 3 单出餐后满意度应为 74")
	_require(order_label.text.find("顾客 4") != -1, "出餐后应自动生成第 4 单")
	_require(order_label.text.find("经典汉堡") != -1, "第 4 单应循环回经典汉堡")

	main_script.call("_on_reward_upgrade_pressed")
	_require(upgrade_label.text.find("已购买 1/3") != -1, "购买第一个升级分支后应显示已购买 1/3")
	_require(reward_button.disabled, "收益分支购买后应被禁用")
	_require(money_label.text == "金钱：17", "购买第一个升级分支后金钱应扣除成本")

	main_script.call("_on_prepare_pressed")
	main_script.call("_on_serve_pressed")
	_require(money_label.text == "金钱：32", "购买收益分支后第 4 单出餐应获得额外收益")
	_require(satisfaction_label.text.find("顾客满意度：82/100") != -1, "第 4 单出餐后满意度应为 82")
	_require(order_label.text.find("顾客 5") != -1, "第四次出餐后应继续生成第 5 单")
	_require(order_label.text.find("双层汉堡") != -1, "第 5 单应继续轮换回双层汉堡")
	_require(order_label.text.find("节奏 高峰") != -1, "第 5 单应继续显示高峰节奏")

	main_script.call("_on_service_upgrade_pressed")
	_require(upgrade_label.text.find("满意度 +4") != -1, "购买满意度分支后应显示满意度加成")
	_require(service_button.disabled, "满意度分支购买后应被禁用")
	_require(money_label.text == "金钱：21", "购买满意度分支后金钱应扣除成本")

	main_script.call("_on_patience_upgrade_pressed")
	_require(upgrade_label.text.find("耐心 +3秒") != -1, "购买耐心分支后应显示耐心加成")
	_require(patience_button.disabled, "耐心分支购买后应被禁用")
	_require(money_label.text == "金钱：8", "购买耐心分支后金钱应扣除成本")

	main_script.call("_on_prepare_pressed")
	main_script.call("_on_serve_pressed")
	_require(money_label.text == "金钱：25", "购买三分支后第 5 单出餐应获得累计收益")
	_require(satisfaction_label.text.find("顾客满意度：90/100") != -1, "第 5 单出餐后满意度应为 90")
	_require(order_label.text.find("顾客 6") != -1, "第五次出餐后应继续生成第 6 单")
	_require(order_label.text.find("剩余耐心 15秒") != -1, "耐心分支应让新订单显示 15 秒耐心")
	_require(order_label.text.find("经典汉堡") != -1, "第 6 单应继续循环回经典汉堡")
	_require(upgrade_label.text.find("已购买 3/3") != -1, "三分支都购买后应显示已购买 3/3")


func _require(condition: bool, message: String) -> void:
	if condition:
		return
	push_error(message)
	quit(1)
