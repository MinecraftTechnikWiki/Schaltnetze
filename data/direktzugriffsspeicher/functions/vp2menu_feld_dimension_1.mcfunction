# Alle vorhandenen Felder werden um einen Block nach oben teleportiert.
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension1Anheben,scores={PZDiZS.p2Felder=..63}] as @e[type=minecraft:armor_stand,tag=EtiDiZS.p2Alle,tag=EtiDiZS.p2Dimensionen] at @s run teleport @s ~ ~1 ~

# Ein neues Feld in Form eines Rüstungsständer mit einer Shulker-Kiste wird über dem Hauptfeld gespawnt und alle Felder bekommen ihre Position um eins erhöht.
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension1Anheben,scores={PZDiZS.p2Felder=..63}] run summon minecraft:armor_stand ~ ~1.5 ~ {NoGravity:true,Small:true,Invisible:true,Marker:true,Tags:["EtiDiZS.p2Alle","EtiDiZS.p2FeldDimension1","EtiDiZS.p2Dimensionen","EtiDiZS.p2Dimension2Erhalten"],ArmorItems:[{},{},{},{id:"minecraft:red_shulker_box",count:1} ] }
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension1Anheben,scores={PZDiZS.p2Felder=..63}] run scoreboard players add @e[type=minecraft:armor_stand,tag=EtiDiZS.p2FeldDimension1] PZDiZS.p2Pos 1
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension1Anheben,scores={PZDiZS.p2Felder=..63}] run scoreboard players operation @e[type=minecraft:armor_stand,tag=EtiDiZS.p2FeldDimension1,tag=EtiDiZS.p2Dimension2Erhalten] PZDiZS.p2Felder = #VarDiZS.p2Dimension2 PZDiZS.p2Felder
tag @e[type=minecraft:armor_stand,tag=EtiDiZS.p2FeldDimension1,tag=EtiDiZS.p2Dimension2Erhalten] remove EtiDiZS.p2Dimension2Erhalten

# Danach wird die neue Anzahl der Felder als Wert in der Güterlore gespeichert, welche somit immer die aktuelle Anzahl ihrer Felder gespeichert hat.
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension1Anheben] align xz positioned ~-0.2 ~-0.5 ~-0.2 store result score @s PZDiZS.p2Felder if entity @e[dx=0.4,dy=64,dz=0.4,type=minecraft:armor_stand,tag=EtiDiZS.p2FeldDimension1]
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension1Anheben,scores={PZDiZS.p2Felder=..63}] unless score #VarDiZS.p2FelderErzeugen PZDiZS.p2Felder matches 1.. run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.2:\n",{"text":"Feld.Länge + 1 = neues Feld[","bold":true},{"score":{"name":"@s","objective":"PZDiZS.p2Felder"},"bold":true,"color":"green"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p2Dimension2","objective":"PZDiZS.p2Felder"},"bold":true,"color":"red"},{"text":"]","bold":true} ]

# Die aktuelle Position wird um eins erhöht.
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension1Anheben,scores={PZDiZS.p2Felder=..63}] unless score #VarDiZS.p2FelderErzeugen PZDiZS.p2Felder matches 1.. run scoreboard players add #VarDiZS.p2AktuellePositionDimension1 PZDiZS.p2Pos 1

# Verringert den Wert der Variable um eins, falls sie mindestens noch den Wert eins hat.
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension1Anheben,scores={PZDiZS.p2Felder=..63}] if score #VarDiZS.p2FelderErzeugen PZDiZS.p2Felder matches 1.. run scoreboard players remove #VarDiZS.p2FelderErzeugen PZDiZS.p2Felder 1

# Die aktuelle Feldanzahl wird ausgegeben.
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension1Ausgeben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.2:\n",{"text":"Feld.Länge == ","bold":true},{"score":{"name":"@s","objective":"PZDiZS.p2Felder"},"bold":true,"color":"green"} ]

# Das oberste Feld mit seinen Feldern wird zusammen gelöscht.
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension1Verringern,scores={PZDiZS.p2Felder=1..}] at @e[type=minecraft:armor_stand,tag=EtiDiZS.p2FeldDimension1,sort=furthest,limit=1] align xyz positioned ~-0.2 ~-0.2 ~-0.2 run kill @e[dx=64,dy=0.4,dz=0.4,tag=EtiDiZS.p2Inhalt,tag=EtiDiZS.p2Alle,tag=EtiDiZS.p2Dimensionen]
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension1Verringern,scores={PZDiZS.p2Felder=1..}] run kill @e[type=minecraft:armor_stand,tag=EtiDiZS.p2FeldDimension1,sort=furthest,limit=1]

# Danach wird die neue Anzahl Felder als Punktestand in der Güterlore gespeichert, welche somit immer die aktuelle Anzahl ihrer Felder gespeichert hat.
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension1Verringern] store result score @s PZDiZS.p2Felder if entity @e[type=minecraft:armor_stand,tag=EtiDiZS.p2FeldDimension1]
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension1Verringern] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.2:\n",{"text":"Feld.Länge - 1 = neues Feld[","bold":true},{"score":{"name":"@s","objective":"PZDiZS.p2Felder"},"bold":true,"color":"green"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p2Dimension2","objective":"PZDiZS.p2Felder"},"bold":true,"color":"red"},{"text":"]","bold":true} ]

# Falls die aktuelle ausgewählte Position das gelöschte Feld war, wird die aktuelle Position auf das nächst niedrigere Feld gesetzt.
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension1Verringern] if score #VarDiZS.p2AktuellePositionDimension1 PZDiZS.p2Pos > @s PZDiZS.p2Felder run scoreboard players remove #VarDiZS.p2AktuellePositionDimension1 PZDiZS.p2Pos 1
