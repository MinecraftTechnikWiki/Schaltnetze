# Die Punktestand-Ziele werden wieder entfernt.
scoreboard objectives remove PZDiZS.p1Wert
scoreboard objectives remove PZDiZS.p1Pos

# Das Schild an der Position der Partikelwolke wird wieder entfernt.
execute at @e[type=minecraft:area_effect_cloud,tag=EtiDiZS.p1Schild] run setblock ~ ~ ~ minecraft:air replace

# Alle bisher erzeugten Felder werden gelöscht.
teleport @e[tag=EtiDiZS.p1Start,tag=EtiDiZS.p1AlleFelder] ~ -255 ~
kill @e[tag=EtiDiZS.p1AlleFelder]
