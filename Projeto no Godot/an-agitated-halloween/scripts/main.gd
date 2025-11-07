extends Node
@export var mob_scene: PackedScene
var score

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func game_over():
	$ScoreTimer.stop()
	$MobTimer.stop()
	
	$HUD.show_game_over()
	
	$Music.stop()
	$DeathSound.play()

func new_game():
	score = 0
	$Player.start($StartPosition.position)
	$StartTimer.start()
	
	$HUD.update_score(score)
	$HUD.show_message("Se Prepare")
	
	$Music.play()

func _on_mob_timer_timeout() -> void:
	# cria uma nova instância da cena de Mob
	var mob = mob_scene.instantiate()
	
	# escolhe uma posição aleatória ao longo de Path2D (ModPath)
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()
	
	# coloca o Mob na posição selecionada
	mob.position = mob_spawn_location.position
	
	# ajusta a direção do Mob para ser perpendicular a direção do caminho
	var direction = mob_spawn_location.rotation + PI / 2
	
	# adiciona uma pequena aleatoriedade a direção
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction
	
	# escolhendo a velocidade do Mob
	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)
	
	# spawna o Mob adicionando ele como filho de Main
	add_child(mob)

func _on_score_timer_timeout() -> void:
	score += 1
	$HUD.update_score(score)


func _on_start_timer_timeout() -> void:
	$MobTimer.start()
	$ScoreTimer.start()
