# Die Punkte-Ziele werden wieder entfernt.
scoreboard objectives remove PZDiZS.p2Wert
scoreboard objectives remove PZDiZS.p2Pos
scoreboard objectives remove PZDiZS.p2Felder

# Die Menü-Gegenstände werden aus dem Inventar aller Spieler entfernt.
clear @a *[minecraft:custom_data~{EigDiZS.p2Alle:true}]

# Das Schild an der Position des Markierers wird wieder entfernt.
execute at @e[type=minecraft:marker,tag=EtiDiZS.p2Schild] run setblock ~ ~ ~ minecraft:air replace

# Damit die Güterlore nichts droppt, wird sie geleert.
data remove entity @e[type=minecraft:chest_minecart,tag=EtiDiZS.p2GUI,sort=nearest,limit=1] Items

# Alle bisher erzeugten Felder werden gelöscht.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigDiZS.p2Alle:true}] run kill @s
kill @e[tag=EtiDiZS.p2Alle]
