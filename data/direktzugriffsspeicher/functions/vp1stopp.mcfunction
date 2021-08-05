# Die Punkte-Ziele werden wieder entfernt.
scoreboard objectives remove PZDiZS.p1Wert
scoreboard objectives remove PZDiZS.p1Pos

# Die Menü-Gegenstände werden aus dem Inventar aller Spieler entfernt.
clear @a #direktzugriffsspeicher:vp1menu{EigDiZS.p1Alle:true}

# Das Schild an der Position der Partikelwolke wird wieder entfernt.
execute at @e[type=minecraft:area_effect_cloud,tag=EtiDiZS.p1Schild] run setblock ~ ~ ~ minecraft:air replace

# Damit die Güterlore nichts droppt, wird sie geleert.
data remove entity @e[type=minecraft:chest_minecart,tag=EtiDiZS.p1GUI,sort=nearest,limit=1] Items

# Alle bisher erzeugten Felder werden gelöscht.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigDiZS.p1Alle:true} } }] add EtiDiZS.p1Alle
kill @e[tag=EtiDiZS.p1Alle]
