# Alle Felder werden gelöscht und die Variable erhält den Wert der aktuellen Felder
kill @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Inhalt,tag=EtiDiZS.p1AlleFelder]
scoreboard players operation #VarDiZS.p1FelderErzeugen PZDiZS.p1Wert = @s PZDiZS.p1Pos
execute at @s run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.1:\n",{"text":"Feld = neues Feld[","bold":true},{"score":{"name":"#VarDiZS.p1FelderErzeugen","objective":"PZDiZS.p1Wert"},"bold":true,"color":"green"},{"text":"]","bold":true} ]
