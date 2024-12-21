# Drei Punkte-Ziele werden erstellt.
scoreboard objectives add PZDiZS.2Ausl trigger ["Direktzugriffsspeicher.2: ",{"text":"Wert der Variablen","bold":true}]
scoreboard objectives add PZDiZS.2Pos dummy ["Direktzugriffsspeicher.2: ",{"text":"Feldposition","bold":true}]
scoreboard objectives add PZDiZS.2Dim dummy ["Direktzugriffsspeicher.2: ",{"text":"Felddimension","bold":true}]

# Ein Datenspeicher wird angelegt.
data merge storage direktzugriffsspeicher:v2daten {EigDiZS.2Felder:[],EigDiZS.2Laenge:[0,0],EigDiZS.2Position:[0,0]}

# Spieler im Umkreis von 15 Blöcken erhalten einen Stock mit Verzauberungsschimmer.
give @a[distance=..15] minecraft:stick[minecraft:lore=['"Wähle den Stock aus"','"um Zahlenwerte in eine"','"Felderreihe zu speichern."'],minecraft:custom_name='{"text":"Felder-Speicher","color":"dark_purple","bold":true}',minecraft:custom_data={EigDiZS.2Alle:true,EigDiZS.2Felder:true},minecraft:enchantment_glint_override=true]
