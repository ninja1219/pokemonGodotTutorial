extends Node2D

@onready var anim_player = $AnimationPlayer

const grass_overlay_texture = preload("res://Assets/Grass/stepped_tall_grass.png")
const GrassStepEffect = preload("res://grass_step_effect.tscn")
var grass_overlay: TextureRect = null

var player_inside: bool = false

func _ready():
	var player = get_tree().current_scene.find_child("Player", true, false)
	player.player_moving_signal.connect(player_exiting_grass)
	player.player_stopped_signal.connect(player_in_grass)

func player_exiting_grass():
	player_inside = false
	if is_instance_valid(grass_overlay):
		grass_overlay.queue_free()
	
func player_in_grass():
	if player_inside == true:
		var grass_step_effect = GrassStepEffect.instantiate()
		grass_step_effect.global_position = global_position
		get_tree().current_scene.add_child(grass_step_effect)
		
		grass_overlay = TextureRect.new()
		grass_overlay.texture = grass_overlay_texture
		grass_overlay.position = position
		get_tree().current_scene.add_child(grass_overlay)

func _on_area_2d_body_entered(body: Node2D) -> void:
	player_inside = true
	anim_player.play("Stepped")
