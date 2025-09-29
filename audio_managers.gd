extends Node

@onready var outdoor_music = $AudioStreamPlayerOutdoor
@onready var indoor_music = $AudioStreamPlayerIndoor

func _ready():
	# Use the existing nodes in the scene
	if outdoor_music and indoor_music:
		# Initial setup
		outdoor_music.volume_db = 0
		indoor_music.volume_db = -80  # Muted
		
		outdoor_music.play()
		indoor_music.play()
		
		print("AudioManager initialized with scene nodes")
	else:
		print("ERROR: Could not find audio players in scene")

func _input(event):
	if event.is_action_pressed("ui_accept"):  # Space bar
		print("Manual trigger - toggling music")
		if outdoor_music.volume_db > -10:
			transition_to_indoor()
		else:
			transition_to_outdoor()

func transition_to_indoor():
	print("AudioManager: Switching to indoor music")
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(outdoor_music, "volume_db", -80.0, 2.0)
	tween.tween_property(indoor_music, "volume_db", 0.0, 2.0)

func transition_to_outdoor():
	print("AudioManager: Switching to outdoor music")
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(indoor_music, "volume_db", -80.0, 2.0)
	tween.tween_property(outdoor_music, "volume_db", 0.0, 2.0)
