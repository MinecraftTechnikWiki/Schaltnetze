# Die Punkte-Ziele werden wieder entfernt.
scoreboard objectives remove PZDiZS.p3Wert
scoreboard objectives remove PZDiZS.p3Pos
scoreboard objectives remove PZDiZS.p3Felder

# Die Menü-Gegenstände werden aus dem Inventar aller Spieler entfernt.
clear @a *[minecraft:custom_data~{EigDiZS.p3Alle:true}]

# Das Schild an der Position der Partikelwolke wird wieder entfernt.
execute at @e[type=minecraft:marker,tag=EtiDiZS.p3Schild] run setblock ~ ~ ~ minecraft:air replace

# Damit die Güterlore nichts droppt, wird sie geleert.
data remove entity @e[type=minecraft:chest_minecart,tag=EtiDiZS.p3GUI,sort=nearest,limit=1] Items

# Alle bisher erzeugten Felder werden gelöscht.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigDiZS.p3Alle:true}] run kill @s
kill @e[tag=EtiDiZS.p3Alle]
