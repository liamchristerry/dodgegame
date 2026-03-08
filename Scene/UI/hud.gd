extends CanvasLayer

var EmptyHeart = load("res://art/Items/platformPack_item005.png")
var FullHeart = load("res://art/Items/platformPack_item010.png")
var EmptyKey = load("res://art/Items/platformPack_item012.png")
var GreenKey = load("res://art/Items/platformPack_item015.png")

func _ready():
	Events.Damnage.connect(_on_damnage)
	Events.CollectDiamond.connect(_on_diamond_collection)
	Events.CollectGateKey.connect(_on_key_collection)
	Events.SaveGame.connect(_on_set_level_label)
	_on_key_collection()
	_on_set_level_label()


func _process(delta):
	pass

func _on_damnage():
	await get_tree().create_timer(.2).timeout
	if Utility.GameDict.PlayerHealth == 2:
		$Hearts/HeartTextRect1.texture = EmptyHeart
	if Utility.GameDict.PlayerHealth == 1:
		$Hearts/HeartTextRect1.texture = EmptyHeart
		$Hearts/HeartTextRect2.texture = EmptyHeart

func _on_diamond_collection(int):
	Utility.GameDict.Diamonds += int
	$Collectables/DiamondLabel.text = str(Utility.GameDict.Diamonds)

func _on_key_collection():
	if Utility.GameDict.GateKey > 0:
		$Collectables2/KeyTextRect.texture = GreenKey
	else: 
		$Collectables2/KeyTextRect.texture = EmptyKey
		
func _on_set_level_label():
	await get_tree().create_timer(.2).timeout
	var LevelNumber = Utility.GameDict.CurrentLevel
	var StageNumber = Utility.GameDict.CurrentStage
	var LabelString = "Level %s - Stage %s"
	$Level.text = LabelString % [LevelNumber, StageNumber]

