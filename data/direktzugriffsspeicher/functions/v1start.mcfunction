
scoreboard objectives add PZDiZS.1Ausl trigger ["Direktzugriffsspeicher.1: ",{"text":"Wert der Variablen","bold":true}]
scoreboard objectives add PZDiZS.1Pos dummy ["Direktzugriffsspeicher.1: ",{"text":"Feldposition","bold":true}]

data merge storage direktzugriffsspeicher:v1daten {EigDiZS.1Felder:[]}

give @a[distance=..15] minecraft:stick{EigDiZS.1Alle:true,EigDiZS.1Felder:true,Enchantments:[{id:-1}],display:{Name:'{"text":"Felder-Speicher","color":"dark_purple","bold":true}',Lore:['"Wähle den Stock aus"','"um Zahlenwerte in eine"','"Felderreihe zu speichern."'] } }
