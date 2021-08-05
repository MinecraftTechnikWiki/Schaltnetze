# Alle vorhandenen Felder werden um einen Block nach oben teleportiert.
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension1Anheben,scores={PZDiZS.p3Felder=..63}] as @e[type=minecraft:armor_stand,tag=EtiDiZS.p3Alle,tag=EtiDiZS.p3Dimensionen] at @s run teleport @s ~ ~1 ~

# Ein neues Feld in Form eines Rüstungsständer mit einer Shulkerkiste wird über dem Hauptfeld gespawnt und alle Felder bekommen ihre Position um eins erhöht.
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension1Anheben,scores={PZDiZS.p3Felder=..63}] run summon minecraft:armor_stand ~ ~1.5 ~ {NoGravity:true,Small:true,Invisible:true,Marker:true,Tags:["EtiDiZS.p3Alle","EtiDiZS.p3Dimensionen","EtiDiZS.p3FeldDimension1","EtiDiZS.p3Dimension2Erhalten"],ArmorItems:[{},{},{},{id:"minecraft:red_shulker_box",Count:1b} ] }
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension1Anheben,scores={PZDiZS.p3Felder=..63}] run scoreboard players add @e[type=minecraft:armor_stand,tag=EtiDiZS.p3FeldDimension1] PZDiZS.p3Pos 1
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension1Anheben,scores={PZDiZS.p3Felder=..63}] run scoreboard players operation @e[type=minecraft:armor_stand,tag=EtiDiZS.p3FeldDimension1,tag=EtiDiZS.p3Dimension2Erhalten] PZDiZS.p3Felder = #VarDiZS.p3Dimension2 PZDiZS.p3Felder
tag @e[type=minecraft:armor_stand,tag=EtiDiZS.p3FeldDimension1,tag=EtiDiZS.p3Dimension2Erhalten] remove EtiDiZS.p3Dimension2Erhalten

# Danach wird die neue Anzahl der Felder als Wert in der Güterlore gespeichert, welche somit immer die aktuelle Anzahl ihrer Felder gespeichert hat.
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension1Anheben] at @s align xz positioned ~-0.2 ~-0.5 ~-0.2 store result score @s PZDiZS.p3Felder if entity @e[dx=0.4,dy=64,dz=0.4,type=minecraft:armor_stand,tag=EtiDiZS.p3FeldDimension1]
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension1Anheben,scores={PZDiZS.p3Felder=..63}] unless score #VarDiZS.p3FelderErzeugen PZDiZS.p3Felder matches 1.. run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.3:\n",{"text":"Feld.Länge + 1 = neues Feld[","bold":true},{"score":{"name":"@s","objective":"PZDiZS.p3Felder"},"bold":true,"color":"green"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p3Dimension2","objective":"PZDiZS.p3Felder"},"bold":true,"color":"red"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p3Dimension3","objective":"PZDiZS.p3Felder"},"bold":true,"color":"blue"},{"text":"]","bold":true} ]

# Die aktuelle Position wird um eins erhöht.
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension1Anheben,scores={PZDiZS.p3Felder=..63}] unless score #VarDiZS.p3FelderErzeugen PZDiZS.p3Felder matches 1.. run scoreboard players add #VarDiZS.p3AktuellePositionDimension1 PZDiZS.p3Pos 1

# Verringert den Wert der Variable um eins, falls sie mindestens noch den Wert eins hat.
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension1Anheben,scores={PZDiZS.p3Felder=..63}] if score #VarDiZS.p3FelderErzeugen PZDiZS.p3Felder matches 1.. run scoreboard players remove #VarDiZS.p3FelderErzeugen PZDiZS.p3Felder 1

# Die aktuelle Feldanzahl wird ausgegeben.
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension1Ausgeben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.3:\n",{"text":"Feld.Länge == ","bold":true},{"score":{"name":"@s","objective":"PZDiZS.p3Felder"},"bold":true,"color":"green"} ]

# Das oberste Feld mit seinen Feldern wird zusammen gelöscht.
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension1Verringern,scores={PZDiZS.p3Felder=1..}] as @e[type=minecraft:armor_stand,tag=EtiDiZS.p3FeldDimension1,sort=furthest,limit=1] at @s align xz positioned ~-0.2 ~-0.5 ~-0.2 as @e[dx=64,dy=0.4,dz=0.4,tag=EtiDiZS.p3FeldDimension2,tag=EtiDiZS.p3Alle,tag=EtiDiZS.p3Dimensionen] at @s align xz positioned ~-0.2 ~-0.5 ~-0.2 run kill @e[dx=0.4,dy=0.4,dz=64,type=minecraft:armor_stand,tag=EtiDiZS.p3Inhalt]

execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension1Verringern,scores={PZDiZS.p3Felder=1..}] as @e[type=minecraft:armor_stand,tag=EtiDiZS.p3FeldDimension1,sort=furthest,limit=1] at @s align xz positioned ~-0.2 ~-0.5 ~-0.2 run kill @e[dx=64,dy=0.4,dz=0.4,tag=EtiDiZS.p3FeldDimension2,tag=EtiDiZS.p3Alle,tag=EtiDiZS.p3Dimensionen]
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension1Verringern,scores={PZDiZS.p3Felder=1..}] run kill @e[type=minecraft:armor_stand,tag=EtiDiZS.p3FeldDimension1,sort=furthest,limit=1]

# Danach wird die neue Anzahl Felder als Punktestand in der Güterlore gespeichert, welche somit immer die aktuelle Anzahl ihrer Felder gespeichert hat.
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension1Verringern] store result score @s PZDiZS.p3Felder if entity @e[type=minecraft:armor_stand,tag=EtiDiZS.p3FeldDimension1]
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension1Verringern] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.3:\n",{"text":"Feld.Länge - 1 = neues Feld[","bold":true},{"score":{"name":"@s","objective":"PZDiZS.p3Felder"},"bold":true,"color":"green"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p3Dimension2","objective":"PZDiZS.p3Felder"},"bold":true,"color":"red"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p3Dimension3","objective":"PZDiZS.p3Felder"},"bold":true,"color":"blue"},{"text":"]","bold":true} ]

# Falls die aktuelle ausgewählte Position das gelöschte Feld war, wird die aktuelle Position auf das nächst niedrigere Feld gesetzt.
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension1Verringern] if score #VarDiZS.p3AktuellePositionDimension1 PZDiZS.p3Pos > @s PZDiZS.p3Felder run scoreboard players remove #VarDiZS.p3AktuellePositionDimension1 PZDiZS.p3Pos 1
