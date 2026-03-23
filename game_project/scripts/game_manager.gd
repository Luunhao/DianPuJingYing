extends Node

# Game manager skeleton: handles basic state and customer queue
var money: int = 0
var time_left: float = 300.0
var customers = []

func _ready():
    print("Game manager ready")

func spawn_customer(id:int):
    var c = {"id": id, "order": [], "patience": 30}
    customers.append(c)
    return c

func complete_order(customer_id:int, reward:int):
    money += reward
    for i in range(customers.size()):
        if customers[i].id == customer_id:
            customers.remove(i)
            return true
    return false

