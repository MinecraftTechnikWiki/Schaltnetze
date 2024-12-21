# Drei Punkte-Ziele werden erstellt.
scoreboard objectives add PZDiZS.3Ausl trigger ["Direktzugriffsspeicher.3: ",{"text":"Wert der Variablen","bold":true}]
scoreboard objectives add PZDiZS.3Pos dummy ["Direktzugriffsspeicher.3: ",{"text":"Feldposition","bold":true}]
scoreboard objectives add PZDiZS.3Dim dummy ["Direktzugriffsspeicher.3: ",{"text":"Felddimension","bold":true}]

# Ein Datenspeicher wird angelegt.
data merge storage direktzugriffsspeicher:v3daten {EigDiZS.3Felder:[],EigDiZS.3Laenge:[0,0,0],EigDiZS.3Position:[0,0,0]}

# Spieler im Umkreis von 15 Blöcken erhalten einen Stock mit Verzauberungsschimmer.
give @a[distance=..15] minecraft:stick[minecraft:lore=['"Wähle den Stock aus"','"um Zahlenwerte in eine"','"Felderreihe zu speichern."'],minecraft:custom_name='{"text":"Felder-Speicher","color":"dark_purple","bold":true}',minecraft:custom_data={EigDiZS.3Alle:true,EigDiZS.3Felder:true},minecraft:enchantment_glint_override=true]
