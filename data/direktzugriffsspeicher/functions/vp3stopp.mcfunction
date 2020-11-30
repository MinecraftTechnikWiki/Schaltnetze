# Die Punktestand-Ziele werden wieder entfernt.
scoreboard objectives remove PZDiZS.p3Wert
scoreboard objectives remove PZDiZS.p3Pos
scoreboard objectives remove PZDiZS.p3Felder

# Das Schild an der Position der Partikelwolke wird wieder entfernt.
execute at @e[type=minecraft:area_effect_cloud,tag=EtiDiZS.p3Schild] run setblock ~ ~ ~ minecraft:air replace

# Alle bisher erzeugten Felder werden gelöscht.
teleport @e[tag=EtiDiZS.p3Start,tag=EtiDiZS.p3AlleFelder] ~ -255 ~
kill @e[tag=EtiDiZS.p3AlleFelder]
