extends CharacterBody2D
@export_range(0, 1000) var speed := 60
@onready var animation_player = $AnimationPlayer 

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

func _ready():
	var anim_name = "idle"
	var animation = animation_player.get_animation(anim_name)	
	if animation:
		animation.loop_mode = Animation.LOOP_LINEAR
	animation_player.play(anim_name)

func _physics_process(_delta: float) -> void:
	get_player_input()
	move_and_slide()

func get_player_input() -> void:
	var vector := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = vector * speed
