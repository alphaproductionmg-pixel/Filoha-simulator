extends SceneTree

## Auto-test du socle 0.1.0 (mission M01).
## Lancé en headless : godot --headless --path . --script res://tests/m01_self_test.gd
## Code de sortie 0 si tous les contrôles passent, 1 sinon.
## Les échecs sont aussi émis en annotations GitHub Actions (::error::).

var failures: Array[String] = []
var passes: int = 0


func check(condition: bool, label: String) -> void:
	if condition:
		passes += 1
		print("PASS: ", label)
	else:
		failures.append(label)
		print("::error::FAIL: ", label)
		printerr("FAIL: ", label)


func _initialize() -> void:
	print("::notice::M01 self-test démarré")
	# _initialize() est appelé avant la création de root : différer les tests
	# jusqu'à ce que l'arbre de scène soit vivant (add_child déclenche alors _ready).
	call_deferred("_run_tests")


func _run_tests() -> void:
	# Partir d'une sauvegarde propre pour un résultat déterministe.
	var save_path := ProjectSettings.globalize_path("user://save.cfg")
	if FileAccess.file_exists(save_path):
		DirAccess.remove_absolute(save_path)

	var packed: PackedScene = load("res://scenes/main.tscn")
	if packed == null:
		print("::error::Impossible de charger res://scenes/main.tscn")
		quit(1)
		return

	var game: Node3D = packed.instantiate()
	root.add_child(game)

	# Valeurs initiales (aucune sauvegarde).
	check(is_equal_approx(game.treasury, 1000.0), "Trésor initial = 1000")
	check(game.population == 100, "Population initiale = 100")
	check(game.farms == 0, "Fermes initiales = 0")
	check(game.hud != null, "Interface HUD créée")

	# Revenu passif sans ferme : +2/s.
	game.elapsed = 1.0
	game._process(0.0)
	check(is_equal_approx(game.treasury, 1002.0), "Revenu sans ferme = +2/s")

	# Refus si trésor insuffisant : aucun changement + explication affichée.
	game.treasury = 50.0
	game.build_farm()
	check(game.farms == 0, "Construction refusée si trésor < 100")
	check(is_equal_approx(game.treasury, 50.0), "Trésor inchangé après refus")
	check(game.feedback != null and game.feedback.text.contains("Trésor insuffisant"), "Refus expliqué : trésor insuffisant")

	# Construction d'une ferme : coût 100, revenu devient +5/s.
	game.treasury = 1000.0
	game.build_farm()
	check(game.farms == 1, "Ferme construite")
	check(is_equal_approx(game.treasury, 900.0), "Coût de la ferme = 100")
	game.elapsed = 1.0
	game._process(0.0)
	check(is_equal_approx(game.treasury, 905.0), "Revenu avec 1 ferme = +5/s")

	# Plafond de 4 fermes.
	game.treasury = 10000.0
	game.build_farm()
	game.build_farm()
	game.build_farm()
	check(game.farms == 4, "Plafond de 4 fermes atteint")
	game.build_farm()
	check(game.farms == 4, "5e ferme refusée")
	check(is_equal_approx(game.treasury, 9700.0), "Trésor inchangé au plafond")
	check(game.feedback != null and game.feedback.text.contains("Maximum de fermes"), "Refus expliqué : maximum de fermes")

	# Sauvegarde puis restauration dans une nouvelle instance.
	game.treasury = 1234.5
	game.population = 77
	game.farms = 2
	game.save_game()
	var game2: Node3D = packed.instantiate()
	root.add_child(game2)
	check(is_equal_approx(game2.treasury, 1234.5), "Trésor restauré après sauvegarde")
	check(game2.population == 77, "Population restaurée après sauvegarde")
	check(game2.farms == 2, "Fermes restaurées après sauvegarde")
	game2.free()

	# Sauvegarde versionnée.
	var saved := ConfigFile.new()
	check(saved.load("user://save.cfg") == OK, "Fichier de sauvegarde lisible")
	check(int(saved.get_value("meta", "version", -1)) == 1, "Sauvegarde versionnée (meta/version = 1)")

	# Autosave à la fermeture du jeu.
	game.treasury = 555.0
	game.get_tree().root.close_requested.emit()
	var game_quit: Node3D = packed.instantiate()
	root.add_child(game_quit)
	check(is_equal_approx(game_quit.treasury, 555.0), "Autosave à la sortie (fermeture)")
	game_quit.free()

	# Sauvegarde corrompue : les valeurs sont bornées au chargement.
	var bad := ConfigFile.new()
	bad.set_value("nation", "treasury", -50.0)
	bad.set_value("nation", "population", -10)
	bad.set_value("nation", "farms", 99)
	bad.save("user://save.cfg")
	var game_bad: Node3D = packed.instantiate()
	root.add_child(game_bad)
	check(is_equal_approx(game_bad.treasury, 0.0), "Chargement : trésor négatif borné à 0")
	check(game_bad.population == 0, "Chargement : population négative bornée à 0")
	check(game_bad.farms == 4, "Chargement : fermes > 4 bornées à 4")
	game_bad.free()
	game.free()

	if failures.is_empty():
		print("::notice::M01 self-test : OK (%d contrôles)" % passes)
		quit(0)
	else:
		print("::error::M01 self-test : %d échec(s) sur %d contrôles : %s" % [failures.size(), passes + failures.size(), str(failures)])
		quit(1)
