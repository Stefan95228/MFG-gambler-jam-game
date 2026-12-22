extends CanvasLayer

@onready var lives_label: Label = $liveslabel
@onready var anger_label: Label = $angerlabel
@onready var quote_label: Label = $quotelabel

var quotes: Array[String] = [
	"Hey! Listen! Push the block onto the switch.",
	"-",
	"Okay, minor slip-up keep going!",
	"-",
	"Stop you're starting to annoy me",
	"-",
	"How STUPID are you! I'am reaching 100°C",
	"-",
	"HOW THE HECK HAVE YOU STILL NOT BEATEN THE LEVEL!",
	"-",
	"THAT'S IT—CRANKED TO 11!! MELTDOWN!!"
]

func _ready() -> void:
	GameState.live_changed.connect(_on_lives_changed)
	GameState.anger_changed.connect(_on_anger_changed)
	_on_lives_changed(GameState.lives)
	_on_anger_changed(GameState.anger_level)

func _on_lives_changed(new_lives: int) -> void:
	lives_label.text = "Lives: " + str(new_lives)

func _on_anger_changed(new_anger: int) -> void:
	anger_label.text = "Companion Rage: " + str(new_anger) + " / 11"
	var index := clampi(new_anger - 1, 0, quotes.size() - 1)
	quote_label.text = quotes[index]
