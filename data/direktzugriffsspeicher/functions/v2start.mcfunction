# Drei Punkte-Ziele werden erstellt.
scoreboard objectives add PZDiZS.2Ausl trigger ["Direktzugriffsspeicher.2: ",{"text":"Wert der Variablen","bold":true}]
scoreboard objectives add PZDiZS.2Pos dummy ["Direktzugriffsspeicher.2: ",{"text":"Feldposition","bold":true}]
scoreboard objectives add PZDiZS.2Dim dummy ["Direktzugriffsspeicher.2: ",{"text":"Felddimension","bold":true}]

# Ein NBT-Speicher wird angelegt.
data merge storage direktzugriffsspeicher:v2daten {EigDiZS.2Felder:[],EigDiZS.2Laenge:[0,0],EigDiZS.2Position:[0,0]}

# Spieler im Umkreis von 15 Blöcken erhalten einen Stock mit Verzauberungsschimmer.
give @a[distance=..15] minecraft:stick{EigDiZS.2Alle:true,EigDiZS.2Felder:true,Enchantments:[{id:-1}],display:{Name:'{"text":"Felder-Speicher","color":"dark_purple","bold":true}',Lore:['"Wähle den Stock aus"','"um Zahlenwerte in eine"','"Felderreihe zu speichern."'] } }
