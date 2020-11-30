
scoreboard objectives remove PZDiZS.3Ausl
scoreboard objectives remove PZDiZS.3Pos
scoreboard objectives remove PZDiZS.3Dim

data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"
data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Laenge"
data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Position"

tag @a[tag=EtiDiZS.3Nachricht] remove EtiDiZS.3Nachricht

clear @a minecraft:stick{EigDiZS.3Alle:true}

kill @e[type=minecraft:item,nbt={Item:{tag:{EigDiZS.3Alle:true} } }]
