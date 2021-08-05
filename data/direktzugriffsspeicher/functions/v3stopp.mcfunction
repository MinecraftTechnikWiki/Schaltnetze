# Die drei Punkte-Ziele werden entfernt.
scoreboard objectives remove PZDiZS.3Ausl
scoreboard objectives remove PZDiZS.3Pos
scoreboard objectives remove PZDiZS.3Dim

# Der NBT-Speicher wird geleert.
data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"
data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Laenge"
data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Position"

# Das Etikett zur Auswahl des Stockes wird entfernt.
tag @a[tag=EtiDiZS.3Auswahl] remove EtiDiZS.3Auswahl

# Der Stock wird aus dem Inventar entfernt.
clear @a minecraft:stick{EigDiZS.3Alle:true}

# Falls der Stock auf den Boden geworfen wurde, wird ebenfalls entfernt.
kill @e[type=minecraft:item,nbt={Item:{tag:{EigDiZS.3Alle:true} } }]
