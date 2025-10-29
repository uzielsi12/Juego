extends CanvasLayer

var coins = 0

func _ready():
	
	for coinNode in get_tree().get_nodes_in_group("Coins"):
		coinNode.connect("coinCollected",Callable(self,"handleCoinCollected"))
	
	$CoinsCollectedtext.text = str(coins)

func handleCoinCollected():
	print ("Coin Collected")
	coins+=1
	$CoinsCollectedtext.text = str(coins)
	
	
