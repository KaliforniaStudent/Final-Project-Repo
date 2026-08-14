class_name HeadlineGraph
var headlines: Array[String] = []
var edge_list: Dictionary = {}

func add_headline(text: String):
	if not headlines.has(text):
		headlines.append(text)
		edge_list[text] = []

func add_connection(headline_A: String, headline_B:String):
	add_headline(headline_A)
	add_headline(headline_B)
	
	if not edge_list[headline_A].has(headline_B):
		edge_list[headline_A].append(headline_B)
		
	if not edge_list[headline_B].has(headline_A):
		edge_list[headline_B].append(headline_A)
		
func get_next_headline(current_headline: String):
	if not edge_list.has(current_headline) or edge_list[current_headline].size() == 0:
		return headlines.pick_random()
	
	return edge_list[current_headline].pick_random()
