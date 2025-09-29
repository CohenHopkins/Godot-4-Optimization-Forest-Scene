extends Area3D

var player
var cabin_position = Vector3.ZERO
var is_indoors = false
var transition_distance = 8.0  # Increased distance

func _ready():
	# Use the Area3D's own position as the cabin position
	cabin_position = global_position
	
	# Find player
	player = get_tree().get_first_node_in_group("player")
	if not player:
		player = get_node("/root/Node3D/Camera3D")  # Use the exact path from your logs
	
	if player:
		print("Found player: ", player.name, " at path: ", player.get_path())
		print("Cabin position: ", cabin_position)
		set_process(true)
	else:
		print("ERROR: Could not find player node")

func _process(delta):
	if not player:
		return
		
	var distance = cabin_position.distance_to(player.global_position)
	
	# More frequent debugging
	if Engine.get_frames_drawn() % 30 == 0:  # Every half second
		print("Distance to cabin: ", distance, " | Indoor threshold: ", transition_distance)
	
	if distance < transition_distance and not is_indoors:
		print("Transitioning to indoor music")
		transition_to_indoor()
		is_indoors = true
	elif distance >= transition_distance and is_indoors:
		print("Transitioning to outdoor music")  
		transition_to_outdoor()
		is_indoors = false

func transition_to_indoor():
	var audio_manager = get_node("/root/Node3D/AudioManager")  # Adjust path based on your scene
	if audio_manager:
		audio_manager.transition_to_indoor()
	else:
		print("ERROR: Could not find AudioManager")

func transition_to_outdoor():
	var audio_manager = get_node("/root/Node3D/AudioManager")  # Adjust path based on your scene
	if audio_manager:
		audio_manager.transition_to_outdoor()
	else:
		print("ERROR: Could not find AudioManager")
