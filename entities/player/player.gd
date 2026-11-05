class_name Player extends CharacterBody2D
## Emitted when the player is hit with no hp and dies.
signal died
## Emitted when the player takes damage.
signal damaged(hp: int)

## The maximum speed the player can move at.
const MAX_SPEED: float = 100.0
## The acceleration of the player when moving.
const ACCELERATION: float = 20000
## The player maxium health points. Dies on the 4th hit.
const MAX_HP: int = 4

## Amount of degrees the player will rotate when moving left or right.
const _TURN_DEGREE: float = 10.0

@onready var _screen_size: Vector2 = get_viewport_rect().size
@onready var _sprite_width: int = $Sprite2D.texture.get_width()
@onready var current_hp: int = MAX_HP
## Bullet that will be spawned when shooting. Should be a scene that extends Bullet.
@export var bullet: PackedScene = preload("res://entities/player/missile.tscn");


## Direction the player is currently moving towards. -1 for left, 1 for right, 0 for no movement.
var _direction: float = 0.0

## Wether the player can shoot. Will only be true if there is no existing missile. 
var _can_fire: bool = true

## Whether the player is allowed to act. Set during formation reset.
var _can_act: bool = false


func _physics_process(delta: float) -> void:
	if not _can_act:
		return
	
	if _direction:
		velocity.x = move_toward(velocity.x, MAX_SPEED * _direction, ACCELERATION * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, ACCELERATION * delta * 2)

	move_and_slide()

	var tween: Tween = create_tween()
	tween.tween_property($Sprite2D, "rotation", deg_to_rad(_direction * _TURN_DEGREE), 0.05)

	## Clamp the player's position to the screen bounds considering the sprite's width.
	position = position.clamp(Vector2(0 + (_sprite_width / 2.0), position.y), Vector2(_screen_size.x - (_sprite_width / 2.0), position.y))

func _unhandled_input(event: InputEvent) -> void:
	if not _can_act:
		return
		
	_direction = Input.get_axis("move_left", "move_right")

	if event.is_action_pressed("shoot") and _can_fire:
		_shoot()

func _shoot() -> void:
	var missile: Bullet = bullet.instantiate()
	
	missile.global_position = $BulletMarker2D.global_position
	missile.destroyed.connect(_on_missile_destroyed)
	
	add_sibling(missile)
	$ShootAudioStreamPlayer.play()
	
	_can_fire = false


func _die() -> void:
	#TODO: add explosions visuals bom bom bomb ombvomb
	#set_deferred("visible", false)
	_can_act = false
	
	$DeathAudioStreamPlayer.play()

	$Hitbox.set_deferred("monitoring", false)
	$Hitbox.set_deferred("monitorable", false)



func _on_missile_destroyed():
	_can_fire = true


func _on_hitbox_area_entered(_area: Area2D) -> void:
	print("Player is taking damage from bullet. current hp before damage: ", current_hp)
	if current_hp > 1:
		current_hp -= 1
		damaged.emit(current_hp)
		
		$HurtAudioStreamPlayer.play()
	else:
		$BeforeDeathAudioStreamPlayer.play()
		await HitStopManager.hit_stop(HitStopManager.Duration.SHORT)
		died.emit()
		_die()

func _reset() -> void:
	current_hp = MAX_HP
	_can_act = true

	set_deferred("visible", true)
	$Hitbox.set_deferred("monitoring", true)
	$Hitbox.set_deferred("monitorable", true)

func _on_grid_formation_formation_reseting() -> void:
	_can_act = false

func _on_grid_formation_formation_ready(_total_enemies: int) -> void:
	_can_act = true
