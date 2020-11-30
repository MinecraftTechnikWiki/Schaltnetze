# Alle Felder werden gelöscht und die Variable erhält den Wert der aktuellen Felder
kill @e[type=minecraft:armor_stand,tag=EtiDiZS.p2Dimensionen]
scoreboard players operation #VarDiZS.p2FelderErzeugen PZDiZS.p2Felder = @s PZDiZS.p2Felder
execute at @s run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.2:\n",{"text":"Feld = neues Feld[","bold":true},{"score":{"name":"#VarDiZS.p2FelderErzeugen","objective":"PZDiZS.p2Felder"},"bold":true,"color":"green"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p2Dimension2","objective":"PZDiZS.p2Felder"},"bold":true,"color":"red"},{"text":"]","bold":true} ]
