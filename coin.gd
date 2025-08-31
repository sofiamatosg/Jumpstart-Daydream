extends Area2D
@onready var animation_player = $AnimationPlayer 

func _ready():
	var anim_name = "idle"
	var animation = animation_player.get_animation(anim_name)	
	if animation:
		animation.loop_mode = Animation.LOOP_LINEAR
	animation_player.play(anim_name)




func _on_body_entered(body: Node2D) -> void:
	if (body.name == "player_character"):
		queue_free()
		
