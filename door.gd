extends Area2D

@export_file("*.tscn") var next_scene_path: String = ""
@onready var sprite = $Sprite2D
@onready var anim_player = $AnimationPlayer

func _ready():
	sprite.hide()
	var player := get_tree().current_scene.find_child("Player", true, false)
	player.player_entering_door_signal.connect(enter_door)
	player.player_entered_door_signal.connect(close_door)

func enter_door():
	anim_player.play("OpenDoor")
	
func close_door():
	anim_player.play("CloseDoor")
	
func door_closed():
	get_node(NodePath("/root/SceneManager")).transition_to_scene(next_scene_path)
