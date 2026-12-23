extends Area2D
signal hit
signal shields_changed(count:int)

@export var speed = 400 # player speed
var screen_size # size of game window
var shield_count:int = 0;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# find size of game window
	screen_size = get_viewport_rect().size
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velocity = Vector2.ZERO # player's movement vector
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	
	# if the player moves diagonally, it will be fast
	# pythagorean
	# if normalized, length will just be 1 not 1.5
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()
		
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)
	
	if velocity.x < 0:
		$AnimatedSprite2D.flip_h = true
	else:
		$AnimatedSprite2D.flip_h = false


func _on_body_entered(body: Node2D) -> void:

	# if grace timer is still running
	if $GraceTimer.is_stopped():
		if shield_count == 0:
			hide()
			hit.emit()
			$CollisionShape2D.set_deferred("disabled", true);
		else:
			$GraceTimer.start()
			shield_count -= 1
			shields_changed.emit(shield_count)

func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false
	shield_count = 0

func add_shield() -> bool:
	if shield_count == 3:
		return false

	shield_count += 1
	shields_changed.emit(shield_count)
	return true
