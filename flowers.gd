extends Node2D

@export var animation_name := "default" # whatever you named it in the SpriteFrames

func _ready():
	for c in get_children():
		if c is AnimatedSprite2D:
			c.animation = animation_name
			c.set_frame_and_progress(0, 0.0) # resets to first frame exactly
			c.play()
			
