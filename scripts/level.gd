extends Node2D

@onready var brickObject = preload("res://scenes/brick.tscn")
const MARGIN = 50
const ROW = 7
const COLUMNS = 10
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_up_level()

func set_up_level():
	
	var colors = get_colors()
	colors.shuffle()
	for r in ROW:
		for c in COLUMNS:
			var rand_num = randi_range(0,2)
			
			if rand_num > 0:
				var newBrickInstance = brickObject.instantiate()
				add_child(newBrickInstance)
				newBrickInstance.position = Vector2(MARGIN+ (34 * c), MARGIN+ (34*r))
				
				var sprite = newBrickInstance.get_node("Sprite2D")
				if r <= 9:
					sprite.modulate = colors[0]
				if r < 6:
					sprite.modulate = colors[1]
				if r < 3:
					sprite.modulate = colors[2]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func get_colors():
	var colors = [
		Color(0,1,1,1),		
		Color(0.54, 0.17,0.89,1),
		Color(0.68,1, 0.18,1),
		Color(1,1,1,1),
	]
	
	return colors
	
	
	
	
	
	
	
