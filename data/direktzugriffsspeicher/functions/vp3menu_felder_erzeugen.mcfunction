# Alle Felder werden gelöscht und die Variable erhält den Wert der aktuellen Felder.
kill @e[type=minecraft:armor_stand,tag=EtiDiZS.p3Dimensionen]
scoreboard players operation #VarDiZS.p3FelderErzeugen PZDiZS.p3Felder = @s PZDiZS.p3Felder
execute at @s run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.3:\n",{"text":"Feld = neues Feld[","bold":true},{"score":{"name":"#VarDiZS.p3FelderErzeugen","objective":"PZDiZS.p3Felder"},"bold":true,"color":"green"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p3Dimension2","objective":"PZDiZS.p3Felder"},"bold":true,"color":"red"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p3Dimension3","objective":"PZDiZS.p3Felder"},"bold":true,"color":"blue"},{"text":"]","bold":true} ]
