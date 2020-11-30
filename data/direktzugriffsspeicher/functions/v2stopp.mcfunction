
scoreboard objectives remove PZDiZS.2Ausl
scoreboard objectives remove PZDiZS.2Pos
scoreboard objectives remove PZDiZS.2Dim

data remove storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder"
data remove storage direktzugriffsspeicher:v2daten "EigDiZS.2Laenge"
data remove storage direktzugriffsspeicher:v2daten "EigDiZS.2Position"

tag @a[tag=EtiDiZS.2Nachricht] remove EtiDiZS.2Nachricht

clear @a minecraft:stick{EigDiZS.2Alle:true}

kill @e[type=minecraft:item,nbt={Item:{tag:{EigDiZS.2Alle:true} } }]
