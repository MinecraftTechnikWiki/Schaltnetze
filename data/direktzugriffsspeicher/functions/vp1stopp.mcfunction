# Die Punkte-Ziele werden wieder entfernt.
scoreboard objectives remove PZDiZS.p1Wert
scoreboard objectives remove PZDiZS.p1Pos

# Die Menü-Gegenstände werden aus dem Inventar aller Spieler entfernt.
clear @a *[minecraft:custom_data~{EigDiZS.p1Alle:true}]

# Das Schild an der Position des Markierers wird wieder entfernt.
execute at @e[type=minecraft:marker,tag=EtiDiZS.p1Schild] run setblock ~ ~ ~ minecraft:air replace

# Damit die Güterlore nichts droppt, wird sie geleert.
data remove entity @e[type=minecraft:chest_minecart,tag=EtiDiZS.p1GUI,sort=nearest,limit=1] Items

# Alle bisher erzeugten Felder werden gelöscht.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigDiZS.p1Alle:true}] run kill @s
kill @e[tag=EtiDiZS.p1Alle]
