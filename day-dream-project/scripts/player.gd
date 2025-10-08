extends CharacterBody2D


const SPEED = 150.0
const JUMP_VELOCITY = -300.0
enum player_state {WALK, JUMP, FALL, IDLE, ATTACK}
var state = player_state.IDLE
var direction
@export var player_id: int = 1 
var player_name: String
@export var sprite: AnimatedSprite2D

func _ready() -> void:
	player_name = "player" + str(player_id)
	
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		if velocity.y > 0:
			state = player_state.FALL
	elif not direction:
		state = player_state.IDLE
	elif direction:
		state = player_state.WALK

	# Handle jump.
	if Input.is_action_just_pressed(player_name + "_jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		state = player_state.JUMP

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	direction = Input.get_axis(player_name + "_left", player_name + "_right")
	if direction:
		velocity.x = direction * SPEED
		sprite.flip_h = true if direction < 0 else false
	else:
		velocity.x = move_toward(velocity.x, 0, 30)
	move_and_slide()
	
func _process(delta: float) -> void:
	match state:
		player_state.WALK:
			sprite.play("walk")
		player_state.JUMP:
			sprite.play("jump")
		player_state.FALL:
			sprite.play("fall")
		player_state.IDLE:
			sprite.play("idle")
		player_state.ATTACK:
			pass
