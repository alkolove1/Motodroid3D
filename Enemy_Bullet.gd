extends Spatial

var init_bulet
var bullet_time
var bullet_speed=2
var direction 
var position : Vector3
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	init_bulet=false
	bullet_time=0
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if init_bulet==false:
		init_bulet=true
		direction= ( Global.player.position - self.translation).normalized()
	
	self.translation+=direction*bullet_speed
	bullet_time+=1
	# исчезает, когда улетел за камеру (z камеры = 150.2)
	if self.translation.z>Global.CAMERA_Z:
		queue_free()
	elif bullet_time>600: # страховка, если пуля вдруг не летит к камере
		queue_free()
	pass

