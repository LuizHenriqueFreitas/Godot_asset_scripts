class_name Player extends Node2D

var speed : float = 120
var roll : int = 15

var direction : int

var canRoll : bool = true
var canDash : bool = false
var canFight : bool = false

func _ready() -> void:
	self.position = Vector2(0, 0);
	self.get_node("animation").play("idle")
	
func _physics_process(delta: float) -> void:
	
	#verificador de movimento do personagem
	if Input.is_action_pressed("walk_up"):
		self.position.y -= speed * delta
	elif Input.is_action_pressed("walk_down"):
		self.position.y += speed * delta
	if Input.is_action_pressed("walk_right"):
		self.position.x += speed * delta
	elif Input.is_action_pressed("walk_left"):
		self.position.x -= speed * delta
	
	if Input.is_action_just_pressed("roll") and canRoll:
		roll_controler()
	
	self.render()

func get_mouse_position() -> Vector2 :
	var mousePosition : Vector2
	mousePosition = get_global_mouse_position()
	var angle = atan2(mousePosition.y - position.y, mousePosition.x - position.x)
	angle = fposmod(angle + PI, TAU)
	var sector = int(round(angle / (TAU / 8.0))) % 8
	var directions = [
		Vector2.RIGHT,
		Vector2(1, 1).normalized(),
		Vector2.DOWN,
		Vector2(-1, 1).normalized(),
		Vector2.LEFT,
		Vector2(-1, -1).normalized(),
		Vector2.UP,
		Vector2(1, -1).normalized()
	]
	return directions[sector]

#revisar
func roll_controler() :
	var target = self.get_mouse_position()
	
	if target.x == 0 and target.y == 1 and direction != 2:															#up roll
		position.y -= roll
	elif target.x > 0 and target.x < 1 and target.y > 0 and target.y < 1 and direction != 3:							#letf top roll
		position.x -= roll
		position.y -= roll
	elif target.x < 0 and target.x > -1 and target.y > 0 and target.y < 1 and direction != 1:							#rigth top roll
		position.x += roll
		position.y -= roll
			
	if target.x == 0 and target.y == -1 and direction != 8:														#donw roll
		position.y += roll
	elif target.x > 0 and target.x < 1 and target.y < 0 and target.y > -1 and direction != 7:							#left bottow roll
		position.x -= roll
		position.y += roll
	elif target.x < 0 and target.x > -1 and target.y < 0 and target.y > -1 and direction != 9:							#right bottow roll
		position.x += roll
		position.y += roll
		

	if target.x == -1 and target.y == 0 and direction != 4:															#left roll
		position.x += roll
	elif target.x > 0 and target.x < 1 and target.y > 0 and target.y < 1 and direction != 3:							#letf top roll
		position.x -= roll
		position.y -= roll
	elif target.x > 0 and target.x < 1 and target.y < 0 and target.y > -1 and direction != 9:							#left bottow roll
		position.x -= roll
		position.y += roll
			
	if target.x == 1 and target.y == 0 and direction != 6:															#right roll
		position.x -= roll
	elif target.x < 0 and target.x > -1 and target.y > 0 and target.y < 1 and direction != 1:							#rigth top roll
		position.x += roll
		position.y -= roll
	elif target.x > 0 and target.x < 1 and target.y < 0 and target.y > -1 and direction != 7:							#left bottow roll
		position.x -= roll
		position.y += roll
		
	

func render() -> void:
	self.dir_animation("idle")
	direction = 5
	#verificador de animação em 8 direções
	
	#movimentos para cima
	if Input.is_action_pressed("walk_up"):
		self.dir_animation("U")
		direction = 8
		if Input.is_action_pressed("walk_right"):
			self.dir_animation("RU")
			direction = 9
		elif Input.is_action_pressed("walk_left"):
			self.dir_animation("LU")
			direction = 7
	#movimentos para baixo		
	elif Input.is_action_pressed("walk_down"):
		self.dir_animation("D")
		direction = 2
		if Input.is_action_pressed("walk_right"):
			self.dir_animation("RD")
			direction = 3
		elif Input.is_action_pressed("walk_left"):
			self.dir_animation("LD")
			direction = 1
			
	#movimentos para direita
	if Input.is_action_pressed("walk_right"):
		self.dir_animation("R")
		direction = 6
		if Input.is_action_pressed("walk_up"):
			self.dir_animation("RU")
			direction = 9
		elif Input.is_action_pressed("walk_down"):
			self.dir_animation("RD")
			direction = 3
	#movimentos para esquerda
	elif Input.is_action_pressed("walk_left"):
		self.dir_animation("L")
		direction = 4
		if Input.is_action_pressed("walk_up"):
			self.dir_animation("LU")
			direction = 7
		elif Input.is_action_pressed("walk_down"):
			self.dir_animation("LD")
			direction = 1

#função pare chamar animação
func dir_animation(name : String):
	self.get_node("animation").play(name)
