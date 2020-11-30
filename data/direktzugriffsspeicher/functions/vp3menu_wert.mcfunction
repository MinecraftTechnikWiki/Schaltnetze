execute as @e[type=minecraft:armor_stand,tag=EtiDiZS.p3FeldDimension1,tag=EtiDiZS.p3AlleFelder,sort=nearest] if score @s PZDiZS.p3Pos = #VarDiZS.p3AktuellePositionDimension1 PZDiZS.p3Pos at @s positioned ~-0.2 ~-0.5 ~-0.2 as @e[dx=64,dy=0.2,dz=0.2,type=minecraft:armor_stand,tag=EtiDiZS.p3FeldDimension2] if score @s PZDiZS.p3Pos = #VarDiZS.p3AktuellePositionDimension2 PZDiZS.p3Pos at @s positioned ~-0.2 ~-0.5 ~-0.2 as @e[dx=0.2,dy=0.2,dz=64,type=minecraft:armor_stand,tag=EtiDiZS.p3Inhalt] if score @s PZDiZS.p3Pos = #VarDiZS.p3AktuellePositionDimension3 PZDiZS.p3Pos run tag @s add EtiDiZS.p3Auswahl

# Erhöht den Wert des aktuellen Feldes um eins und speichert ihn zusätzlich in eine Variable um ihn in der tellraw-Nachricht nutzen zu können.
execute if entity @s[tag=EtiDiZS.p3WertAnheben] store result score #VarDiZS.p3WertInhalt PZDiZS.p3Wert run scoreboard players add @e[type=minecraft:armor_stand,tag=EtiDiZS.p3Auswahl,sort=nearest,limit=1] PZDiZS.p3Wert 1

execute at @s[tag=EtiDiZS.p3WertAnheben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.3:\n",{"text":"Feld[","bold":true},{"score":{"name":"#VarDiZS.p3AktuellePositionDimension1","objective":"PZDiZS.p3Pos"},"bold":true,"color":"green"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p3AktuellePositionDimension2","objective":"PZDiZS.p3Pos"},"bold":true,"color":"red"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p3AktuellePositionDimension3","objective":"PZDiZS.p3Pos"},"bold":true,"color":"blue"},{"text":"] + 1 = ","bold":true},{"score":{"name":"#VarDiZS.p3WertInhalt","objective":"PZDiZS.p3Wert"},"bold":true,"color":"dark_purple"} ]

# Gibt den Wert des aktuellen Feldes aus.
execute if entity @s[tag=EtiDiZS.p3WertAusgeben] run scoreboard players operation #VarDiZS.p3WertInhalt PZDiZS.p3Wert = @e[type=minecraft:armor_stand,tag=EtiDiZS.p3Auswahl,sort=nearest,limit=1] PZDiZS.p3Wert
execute at @s[tag=EtiDiZS.p3WertAusgeben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.3:\n",{"text":"Feld[","bold":true},{"score":{"name":"#VarDiZS.p3AktuellePositionDimension1","objective":"PZDiZS.p3Pos"},"bold":true,"color":"green"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p3AktuellePositionDimension2","objective":"PZDiZS.p3Pos"},"bold":true,"color":"red"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p3AktuellePositionDimension3","objective":"PZDiZS.p3Pos"},"bold":true,"color":"blue"},{"text":"] == ","bold":true},{"score":{"name":"#VarDiZS.p3WertInhalt","objective":"PZDiZS.p3Wert"},"bold":true,"color":"dark_purple"} ]

# Verringert den Wert des aktuellen Feldes.
execute if entity @s[tag=EtiDiZS.p3WertVerringern] store result score #VarDiZS.p3WertInhalt PZDiZS.p3Wert run scoreboard players remove @e[type=minecraft:armor_stand,tag=EtiDiZS.p3Auswahl,sort=nearest,limit=1] PZDiZS.p3Wert 1

execute at @s[tag=EtiDiZS.p3WertVerringern] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.3:\n",{"text":"Feld[","bold":true},{"score":{"name":"#VarDiZS.p3AktuellePositionDimension1","objective":"PZDiZS.p3Pos"},"bold":true,"color":"green"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p3AktuellePositionDimension2","objective":"PZDiZS.p3Pos"},"bold":true,"color":"red"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p3AktuellePositionDimension3","objective":"PZDiZS.p3Pos"},"bold":true,"color":"blue"},{"text":"] - 1 = ","bold":true},{"score":{"name":"#VarDiZS.p3WertInhalt","objective":"PZDiZS.p3Wert"},"bold":true,"color":"dark_purple"} ]

# Wenn der Wert des Feldes geändert wurde, wird der Name des Feldes aktualisiert.
data modify entity @e[type=minecraft:armor_stand,tag=EtiDiZS.p3Auswahl,sort=nearest,limit=1] CustomName set value '{"text":""}'
execute at @e[type=minecraft:area_effect_cloud,tag=EtiDiZS.p3Schild] run data merge block ~ ~ ~ {Text1:'{"score":{"name":"#VarDiZS.p3WertInhalt","objective":"PZDiZS.p3Wert"},"color":"dark_purple","bold":true}'}
execute at @e[type=minecraft:area_effect_cloud,tag=EtiDiZS.p3Schild] run data modify entity @e[type=minecraft:armor_stand,tag=EtiDiZS.p3Auswahl,sort=nearest,limit=1] CustomName set from block ~ ~ ~ Text1

# Das Etikett zur Erkennung wird wieder entfernt.
tag @e[type=minecraft:armor_stand,tag=EtiDiZS.p3Auswahl,sort=nearest,limit=1] remove EtiDiZS.p3Auswahl
