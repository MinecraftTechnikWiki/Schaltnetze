
scoreboard objectives remove PZDiZS.1Ausl
scoreboard objectives remove PZDiZS.1Pos

data remove storage direktzugriffsspeicher:v1daten "EigDiZS.1Felder"

tag @a[tag=EtiDiZS.1Nachricht] remove EtiDiZS.1Nachricht

clear @a minecraft:stick{EigDiZS.1Alle:true}

kill @e[type=minecraft:item,nbt={Item:{tag:{EigDiZS.1Alle:true} } }]
