# Das Feld an der aktuellen Position wird ausgewählt und erhält zur Erkennung ein Etikett.
execute as @e[type=minecraft:armor_stand,tag=EtiDiZS.p2FeldDimension1,tag=EtiDiZS.p2AlleFelder] if score @s PZDiZS.p2Pos = #VarDiZS.p2AktuellePositionDimension1 PZDiZS.p2Pos at @s align xyz positioned ~-0.2 ~-0.5 ~-0.2 as @e[dx=64,dy=0.4,dz=0.4,type=minecraft:armor_stand,tag=EtiDiZS.p2Inhalt] if score @s PZDiZS.p2Pos = #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos run tag @s add EtiDiZS.p2Auswahl

# Erhöht den Wert des aktuellen Feldes um eins und speichert ihn zusätzlich in eine Variable um ihn in der tellraw-Nachricht nutzen zu können.
execute if entity @s[tag=EtiDiZS.p2WertAnheben] store result score #VarDiZS.p2WertInhalt PZDiZS.p2Wert run scoreboard players add @e[type=minecraft:armor_stand,tag=EtiDiZS.p2Auswahl,sort=nearest,limit=1] PZDiZS.p2Wert 1

execute at @s[tag=EtiDiZS.p2WertAnheben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.2:\n",{"text":"Feld[","bold":true},{"score":{"name":"#VarDiZS.p2AktuellePositionDimension1","objective":"PZDiZS.p2Pos"},"bold":true,"color":"green"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p2AktuellePositionDimension2","objective":"PZDiZS.p2Pos"},"bold":true,"color":"red"},{"text":"] + 1 = ","bold":true},{"score":{"name":"#VarDiZS.p2WertInhalt","objective":"PZDiZS.p2Wert"},"bold":true,"color":"dark_purple"} ]

# Gibt den Wert des aktuellen Feldes aus.
execute if entity @s[tag=EtiDiZS.p2WertAusgeben] run scoreboard players operation #VarDiZS.p2WertInhalt PZDiZS.p2Wert = @e[type=minecraft:armor_stand,tag=EtiDiZS.p2Auswahl,sort=nearest,limit=1] PZDiZS.p2Wert
execute at @s[tag=EtiDiZS.p2WertAusgeben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.2:\n",{"text":"Feld[","bold":true},{"score":{"name":"#VarDiZS.p2AktuellePositionDimension1","objective":"PZDiZS.p2Pos"},"bold":true,"color":"green"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p2AktuellePositionDimension2","objective":"PZDiZS.p2Pos"},"bold":true,"color":"red"},{"text":"] == ","bold":true},{"score":{"name":"#VarDiZS.p2WertInhalt","objective":"PZDiZS.p2Wert"},"bold":true,"color":"dark_purple"} ]

# Verringert den Wert des aktuellen Feldes.
execute if entity @s[tag=EtiDiZS.p2WertVerringern] store result score #VarDiZS.p2WertInhalt PZDiZS.p2Wert run scoreboard players remove @e[type=minecraft:armor_stand,tag=EtiDiZS.p2Auswahl,sort=nearest,limit=1] PZDiZS.p2Wert 1

execute at @s[tag=EtiDiZS.p2WertVerringern] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.2:\n",{"text":"Feld[","bold":true},{"score":{"name":"#VarDiZS.p2AktuellePositionDimension1","objective":"PZDiZS.p2Pos"},"bold":true,"color":"green"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p2AktuellePositionDimension2","objective":"PZDiZS.p2Pos"},"bold":true,"color":"red"},{"text":"] - 1 = ","bold":true},{"score":{"name":"#VarDiZS.p2WertInhalt","objective":"PZDiZS.p2Wert"},"bold":true,"color":"dark_purple"} ]

# Wenn der Wert des Feldes geändert wurde, wird der Name des Feldes aktualisiert.
data modify entity @e[type=minecraft:armor_stand,tag=EtiDiZS.p2Auswahl,sort=nearest,limit=1] CustomName set value '{"text":""}'
execute at @e[type=minecraft:area_effect_cloud,tag=EtiDiZS.p2Schild] run data merge block ~ ~ ~ {Text1:'{"score":{"name":"#VarDiZS.p2WertInhalt","objective":"PZDiZS.p2Wert"},"color":"dark_purple","bold":true}'}
execute at @e[type=minecraft:area_effect_cloud,tag=EtiDiZS.p2Schild] run data modify entity @e[type=minecraft:armor_stand,tag=EtiDiZS.p2Auswahl,sort=nearest,limit=1] CustomName set from block ~ ~ ~ Text1

# Das Etikett zur Erkennung wird wieder entfernt.
tag @e[type=minecraft:armor_stand,tag=EtiDiZS.p2Auswahl,sort=nearest,limit=1] remove EtiDiZS.p2Auswahl
