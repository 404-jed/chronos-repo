extends Node2D

var current_round = 1

var round_buttons = {
	1: 4,
	2: 7,
	3: 11
}

var cpu_speeds = {
	1: 0.5,
	2: 1.5,
	3:2
}


@onready var cpu: TextureProgressBar = $GameHUD/ProgressBars/CPU
@onready var player: TextureProgressBar = $GameHUD/ProgressBars/Player

@onready var timer_label: Label = $GameHUD/Labels/TimerLabel
@onready var tracker_label: Label = $GameHUD/Labels/TrackerLabel
@onready var round_label: Label = $GameHUD/Labels/RoundLabel


@onready var button_container: GridContainer = $TaskArea/ButtonContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_round()



func start_round():
	match current_round:
		1:
			round_one()
		2:
			round_two()
		3:
			round_three()
	

func win_lose_conditions():
	pass

func generate_buttons(amount: int):
	
	var numbers = []
	
	for i in range(1, amount + 1):
		numbers.append(i)
		numbers.shuffle()
		
		
		for number in numbers:
			var button = Button.new()
			
			button.text = str(i + 1)
			button.custom_minimum_size = Vector2(120, 120)
		
			button_container.add_child(button)

func round_one():
	current_round = 1
	
	generate_buttons(round_buttons[current_round])
	

func round_two():
	pass

func round_three():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
