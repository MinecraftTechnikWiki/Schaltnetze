# Es wird nach dem Feld mit der entsprechenden Position gesucht und dann wird dessen Wert in eine Variable gespeichert und anschließend in einer tellraw-Nachricht ausgegeben
execute as @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Inhalt,tag=EtiDiZS.p1AlleFelder] if score @s PZDiZS.p1Pos = #VarDiZS.p1PositionAusgeben PZDiZS.p1Pos run scoreboard players operation #VarDiZS.p1WertInhalt PZDiZS.p1Wert = @s PZDiZS.p1Wert
execute at @s run tellraw @a[distance=..25] ["",{"text":"Feld[","bold":true},{"score":{"name":"#VarDiZS.p1PositionAusgeben","objective":"PZDiZS.p1Pos"},"bold":true,"color":"green"},{"text":"] == ","bold":true},{"score":{"name":"#VarDiZS.p1WertInhalt","objective":"PZDiZS.p1Wert"},"bold":true,"color":"dark_purple"} ]

# Die Position wird um eins erhöht und wenn sie kleiner gleich der maximalen Länge des Feldes ist, wird diese Funktion selbst nochmal mit der neuen Position aufgerufen
scoreboard players add #VarDiZS.p1PositionAusgeben PZDiZS.p1Pos 1
execute if score #VarDiZS.p1PositionAusgeben PZDiZS.p1Pos <= @s PZDiZS.p1Pos run function direktzugriffsspeicher:vp1menu_werte_felder
