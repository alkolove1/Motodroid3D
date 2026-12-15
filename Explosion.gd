extends Spatial

# Declare member variables here. Examples:
# var a = 2
# var b = "text"
var size=0.0001

# Called when the node enters the scene tree for the first time.
func _ready():
	$AnimatedSprite3D.playing=true
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	$AnimatedSprite3D.pixel_size=size
	size+=0.0005
	if $AnimatedSprite3D.frame==3:
		 queue_free()
	pass
