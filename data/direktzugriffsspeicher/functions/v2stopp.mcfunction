# Die drei Punkte-Ziele werden entfernt.
scoreboard objectives remove PZDiZS.2Ausl
scoreboard objectives remove PZDiZS.2Pos
scoreboard objectives remove PZDiZS.2Dim

# Der NBT-Speicher wird geleert.
data remove storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder"
data remove storage direktzugriffsspeicher:v2daten "EigDiZS.2Laenge"
data remove storage direktzugriffsspeicher:v2daten "EigDiZS.2Position"

# Das Etikett zur Auswahl des Stockes wird entfernt.
tag @a[tag=EtiDiZS.2Auswahl] remove EtiDiZS.2Auswahl

# Der Stock wird aus dem Inventar entfernt.
clear @a minecraft:stick{EigDiZS.2Alle:true}

# Falls der Stock auf den Boden geworfen wurde, wird ebenfalls entfernt.
kill @e[type=minecraft:item,nbt={Item:{tag:{EigDiZS.2Alle:true} } }]
