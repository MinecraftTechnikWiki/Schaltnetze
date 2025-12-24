# Die Punkte-Ziele werden wieder entfernt.
scoreboard objectives remove PZDiZS.p3Wert
scoreboard objectives remove PZDiZS.p3Pos
scoreboard objectives remove PZDiZS.p3Felder

# Die Menü-Gegenstände werden aus dem Inventar aller Spieler entfernt.
clear @a *[minecraft:custom_data~{EigDiZS.p3Alle:true}]

# Damit die Güterlore nichts droppt, wird sie geleert.
data remove entity @n[type=minecraft:chest_minecart,tag=EtiDiZS.p3GUI] Items

# Alle bisher erzeugten Felder werden gelöscht.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigDiZS.p3Alle:true}] run kill @s
kill @e[tag=EtiDiZS.p3Alle]
