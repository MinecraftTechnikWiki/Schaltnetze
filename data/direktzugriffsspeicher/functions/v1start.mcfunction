# Zwei Punkte-Ziele werden erstellt.
scoreboard objectives add PZDiZS.1Ausl trigger ["Direktzugriffsspeicher.1: ",{"text":"Wert der Variablen","bold":true}]
scoreboard objectives add PZDiZS.1Pos dummy ["Direktzugriffsspeicher.1: ",{"text":"Feldposition","bold":true}]

# Ein Datenspeicher wird angelegt.
data merge storage direktzugriffsspeicher:v1daten {EigDiZS.1Felder:[]}

# Spieler im Umkreis von 15 Blöcken erhalten einen Stock mit Verzauberungsschimmer.
give @a[distance=..15] minecraft:stick[minecraft:lore=['"Wähle den Stock aus"','"um Zahlenwerte in eine"','"Felderreihe zu speichern."'],minecraft:custom_name='{"text":"Felder-Speicher","color":"dark_purple","bold":true}',minecraft:custom_data={EigDiZS.1Alle:true,EigDiZS.1Felder:true},minecraft:enchantment_glint_override=true]
