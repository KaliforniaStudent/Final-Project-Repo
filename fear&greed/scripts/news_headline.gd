extends PanelContainer

#AI Assisted Code
@onready var label: Label = $Control/Label

var graph: HeadlineGraph
var current_headline: String = ""

@export var scroll_speed: float = 150.0 #Remember me, pixels per second.
var is_scrolling: bool = false

func _ready() -> void:
	
	graph = HeadlineGraph.new()
	var h1 = "Dying: The Leading Cause of Deaths in America."
	var h2 = "The Glass is 100% Glass, Not 50% Water or Air."
	var h3 = "Big Brother is Watching You. He Wants You to Sit Up Straight."
	var h4 = "Local Man Enjoys Capitalism, For Now."
	var h5 = "Franz Ferdinand is Shot. Allied Nations Pre-Emptively Punish Germany For This."
	var h6 = "Boeing CEO Caught Wearing his I Love Plane Crashes Shirt."
	var h7 = "Doctor Gauss Proposes Lead Paint Consumption as Miracle Cure. 100% Cure Rate, Mortality Rate Pending."
	var h8 = "Unimaginable Horrors Beyond Human Comprehension: A Liberal Hoax?"
	graph.add_connection(h1, h2) # 1 <-> 2
	graph.add_connection(h1, h3) # 1 <-> 3
	graph.add_connection(h2, h3) # 2 <-> 3
	graph.add_connection(h3, h4) # 3 <-> 4
	graph.add_connection(h1, h5)
	graph.add_connection(h6, h7)
	graph.add_connection(h5, h7)
	graph.add_connection(h6, h3)
	graph.add_connection(h1,h8)
	graph.add_connection(h3,h8)
	
	current_headline = graph.headlines.pick_random()
	display_headline(current_headline)

func _process(delta: float) -> void:
	if is_scrolling:
		label.position.x -= scroll_speed * delta
		
		if label.position.x < -label.size.x:
			is_scrolling = false
			
			current_headline = graph.get_next_headline(current_headline)
			display_headline(current_headline)

func display_headline(text: String) -> void:
	label.text = text
	label.reset_size() 
	label.position.x = self.size.x
	is_scrolling = true
