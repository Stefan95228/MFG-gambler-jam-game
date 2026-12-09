extends CanvasLayer

@onready var lives_label: Label = $liveslabel
@onready var anger_label: Label = $angerlabel
@onready var quote_label: Label = $quotelabel

var quotes: Array[String] = [
	"Hey! Listen! Push the block onto the switch.",
	"Careful around that patrol hazard!",
	"Okay, minor slip-up. Focus!",
	"HEY! Are you even looking where you're walking?!",
	"Stop feeding my patience to the traps!",
	"Seriously?! That obstacle moves in a straight line!",
	"My wings are literally steaming right now!!",
	"I'M WARNING YOU—ONE MORE MISTAKE!!",
	"ARE YOU DOING THIS ON PURPOSE?!",
	"I AM ONE PIXEL AWAY FROM LOSING IT!!",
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
