extends CanvasLayer
## The alpha value of each visor crack (how transparent they are). Must be between 0 (invisible) and 1 (opaque).
@export var cracks_alpha: float = 0.6
## Time in seconds that each visor cracks takes to appear.
@export var cracks_transition_time: float = 0.01

## Vignette overlay intesity per hp values. 
const VIGNETTE_INTENSITY = {
	4 : 0.4,
	3 : 0.8,
	2 : 1.2,
	1 : 2.1,
	0 : 2.1,
}

enum HIT_FLASH_COLOR {
	RED, 
	BLUE,
}

func _hit_flash(color: HIT_FLASH_COLOR) -> void:
	var node: ColorRect = $Overlays/HitFlashRed if color == HIT_FLASH_COLOR.RED else $Overlays/HitFlashBlue
	var tween: Tween = create_tween()
	tween.tween_property(node, "modulate:a", 1, 0.05)
	tween.tween_property(node, "modulate:a", 0.0, 0.05)

func _update_cracks(hp: int) -> void:
	var tween: Tween = create_tween()
	var node: TextureRect

	node = $Overlays/ScreenCrack1
	if hp <= 3:
		tween.tween_property(node, "modulate:a", cracks_alpha, cracks_transition_time)
	else:
		tween.tween_property(node, "modulate:a", 0.0, cracks_transition_time)
		
	node = $Overlays/ScreenCrack2
	if hp <= 2:
		tween.tween_property(node, "modulate:a", cracks_alpha, cracks_transition_time)
	else:
		tween.tween_property(node, "modulate:a", 0.0, cracks_transition_time)
		
	node = $Overlays/ScreenCrack3
	if hp <= 1:
		tween.tween_property(node, "modulate:a", cracks_alpha, cracks_transition_time)
	else:
		tween.tween_property(node, "modulate:a", 0.0, cracks_transition_time)
	
func _update_vignette(hp: int) -> void:
	$Overlays/ScreenDistortion.material.set_shader_parameter("vignette_intensity", VIGNETTE_INTENSITY[hp])
	

func player_damaged(hp: int) -> void:
	_hit_flash(HIT_FLASH_COLOR.RED)
	_update_cracks(hp)
	_update_vignette(hp)
	$UI/HealthBar.value = hp


func player_healed(hp: int) -> void:
	_update_vignette(hp)
	_update_cracks(hp)
	_hit_flash(HIT_FLASH_COLOR.BLUE)
	$UI/HealthBar.value = hp
	$Overlays/ScreenDistortion.material.set_shader_parameter("discolor", false)


func _on_player_died() -> void:
	_hit_flash(HIT_FLASH_COLOR.RED)
	$Overlays/ScreenDistortion.material.set_shader_parameter("discolor", true)
