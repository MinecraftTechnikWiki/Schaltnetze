# Das Feld an der aktuellen Position wird ausgewählt und erhält zur Erkennung ein Etikett.
execute as @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Inhalt,tag=EtiDiZS.p1AlleFelder] if score @s PZDiZS.p1Pos = #VarDiZS.p1AktuellePosition PZDiZS.p1Pos run tag @s add EtiDiZS.p1Auswahl

# Erhöht den Wert des aktuellen Feldes um eins.
execute if entity @s[tag=EtiDiZS.p1WertAnheben] store result score #VarDiZS.p1WertInhalt PZDiZS.p1Wert run scoreboard players add @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Auswahl,sort=nearest,limit=1] PZDiZS.p1Wert 1
execute at @s[tag=EtiDiZS.p1WertAnheben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.1:\n",{"text":"Feld[","bold":true},{"score":{"name":"#VarDiZS.p1AktuellePosition","objective":"PZDiZS.p1Pos"},"bold":true,"color":"green"},{"text":"] + 1 = ","bold":true},{"score":{"name":"#VarDiZS.p1WertInhalt","objective":"PZDiZS.p1Wert"},"bold":true,"color":"dark_purple"} ]

# Gibt den Wert des aktuellen Feldes aus.
execute if entity @s[tag=EtiDiZS.p1WertAusgeben] run scoreboard players operation #VarDiZS.p1WertInhalt PZDiZS.p1Wert = @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Auswahl,sort=nearest,limit=1] PZDiZS.p1Wert
execute at @s[tag=EtiDiZS.p1WertAusgeben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.1:\n",{"text":"Feld[","bold":true},{"score":{"name":"#VarDiZS.p1AktuellePosition","objective":"PZDiZS.p1Pos"},"bold":true,"color":"green"},{"text":"] == ","bold":true},{"score":{"name":"#VarDiZS.p1WertInhalt","objective":"PZDiZS.p1Wert"},"bold":true,"color":"dark_purple"} ]

# Verringert den Wert des aktuellen Feldes.
execute if entity @s[tag=EtiDiZS.p1WertVerringern] store result score #VarDiZS.p1WertInhalt PZDiZS.p1Wert run scoreboard players remove @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Auswahl,sort=nearest,limit=1] PZDiZS.p1Wert 1
execute at @s[tag=EtiDiZS.p1WertVerringern] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.1:\n",{"text":"Feld[","bold":true},{"score":{"name":"#VarDiZS.p1AktuellePosition","objective":"PZDiZS.p1Pos"},"bold":true,"color":"green"},{"text":"] - 1 = ","bold":true},{"score":{"name":"#VarDiZS.p1WertInhalt","objective":"PZDiZS.p1Wert"},"bold":true,"color":"dark_purple"} ]

# Wenn der Wert des Feldes geändert wurde, wird der Name des Feldes aktualisiert.
data modify entity @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Auswahl,sort=nearest,limit=1] CustomName set value '{"text":""}'
execute at @e[type=minecraft:area_effect_cloud,tag=EtiDiZS.p1Schild] run data merge block ~ ~ ~ {Text1:'{"score":{"name":"#VarDiZS.p1WertInhalt","objective":"PZDiZS.p1Wert"},"color":"dark_purple","bold":true}'}
execute at @e[type=minecraft:area_effect_cloud,tag=EtiDiZS.p1Schild] run data modify entity @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Auswahl,sort=nearest,limit=1] CustomName set from block ~ ~ ~ Text1

# Das Etikett zur Erkennung wird wieder entfernt.
tag @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Auswahl,sort=nearest,limit=1] remove EtiDiZS.p1Auswahl
