extends Node



const EXPLOSION=preload("res://Scenes/Explosion.tscn")
const PARTS=preload("res://Scenes/Parts.tscn")

#var BOUND_LEFT=-100
#var BOUND_RIGHT=100


const BOUND_LEFT=-132
const BOUND_RIGHT = 170

# z камеры: всё, что улетело дальше, уже за кадром
const CAMERA_Z = 150.0

# Общий множитель скорости игры (1.0 = как было раньше).
# Влияет на: скорость препятствий, прокрутку земли и неба,
# боковую скорость игрока и ботов.
const SPEED_MULT = 1.5
# Скорость, с которой препятствия едут навстречу, юнитов в секунду (было 70)
const OBSTACLE_SPEED = 70.0 * SPEED_MULT

# --- пропасть и трамплин ---
const HOLE_LEN = 100.0     # глубина пропасти по z (от дальней кромки до ближней)
const HOLE_MARGIN = 40.0   # от трамплина до ближней кромки; столько же без объектов после пропасти
const JUMP_HEIGHT = 10.0   # высота прыжка с трамплина (вершина параболы)
# Время полёта: трамплин -> ближняя кромка -> пропасть -> дальняя кромка + запас 20 юнитов
const JUMP_TIME = (HOLE_MARGIN + HOLE_LEN + 20.0) / OBSTACLE_SPEED

var player
var iter
var timer=null

var camera_stun_time



class Player:
	var explosion = false
	var position : Vector3
	var health=100
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	randomize()
	timer= Timer.new()
	camera_stun_time=0
	iter= 0
	player = Player.new()
	player.position= Vector3(0,5.6,134) # y: низ спрайта выше земли (2.31)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
