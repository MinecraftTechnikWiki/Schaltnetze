# Die zwei Punkte-Ziele werden entfernt.
scoreboard objectives remove PZDiZS.1Ausl
scoreboard objectives remove PZDiZS.1Pos

# Der NBT-Speicher wird geleert.
data remove storage direktzugriffsspeicher:v1daten "EigDiZS.1Felder"

# Das Etikett zur Auswahl des Stockes wird entfernt.
tag @a[tag=EtiDiZS.1Auswahl] remove EtiDiZS.1Auswahl

# Der Stock wird aus dem Inventar entfernt.
clear @a minecraft:stick{EigDiZS.1Alle:true}

# Falls der Stock auf den Boden geworfen wurde, wird ebenfalls entfernt.
kill @e[type=minecraft:item,nbt={Item:{tag:{EigDiZS.1Alle:true} } }]
