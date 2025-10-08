extends CharacterBody2D

const SPEED = 150.0
const JUMP_VELOCITY = -300.0
enum player_state {WALK, JUMP, FALL, IDLE, HIT}
var state = player_state.IDLE
var direction
@export var player_id: int = 1 
var player_name: String
@export var sprite: AnimatedSprite2D
var input_enabled = true
func _ready() -> void:
	player_name = "player" + str(player_id)
func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		velocity += get_gravity() * delta
	if player_id == 1 :
		input_enabled = Global.player1_input_enabled
		if Global.player1_hit:
			state = player_state.HIT
			Global.player1_input_enabled = false
			return
	if player_id == 2:
		input_enabled = Global.player2_input_enabled
		if Global.player2_hit:
			state = player_state.HIT
			Global.player2_input_enabled = false
			return
	# Add the gravity.
	if not is_on_floor():
		if velocity.y > 0:
			state = player_state.FALL
	elif not direction:
		state = player_state.IDLE
	elif direction:
		state = player_state.WALK
	if input_enabled:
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
		player_state.HIT:
			if sprite.animation != "hit":
				sprite.play("hit")
