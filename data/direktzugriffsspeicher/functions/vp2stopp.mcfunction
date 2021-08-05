# Die Punkte-Ziele werden wieder entfernt.
scoreboard objectives remove PZDiZS.p2Wert
scoreboard objectives remove PZDiZS.p2Pos
scoreboard objectives remove PZDiZS.p2Felder

# Die Menü-Gegenstände werden aus dem Inventar aller Spieler entfernt.
clear @a #direktzugriffsspeicher:vp2menu{EigDiZS.p2Alle:true}

# Das Schild an der Position der Partikelwolke wird wieder entfernt.
execute at @e[type=minecraft:area_effect_cloud,tag=EtiDiZS.p2Schild] run setblock ~ ~ ~ minecraft:air replace

# Damit die Güterlore nichts droppt, wird sie geleert.
data remove entity @e[type=minecraft:chest_minecart,tag=EtiDiZS.p2GUI,sort=nearest,limit=1] Items

# Alle bisher erzeugten Felder werden gelöscht.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigDiZS.p2Alle:true} } }] add EtiDiZS.p2Alle
kill @e[tag=EtiDiZS.p2Alle]
