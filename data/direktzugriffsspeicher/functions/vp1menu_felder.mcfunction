# Alle vorhandenen Felder werden um einen Block nach oben teleportiert, falls es nicht über 127 Felder sind.
execute if entity @s[tag=EtiDiZS.p1FeldAnzahlAnheben,scores={PZDiZS.p1Pos=..63}] as @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Inhalt] at @s run teleport @s ~ ~1 ~

# Ein neues Feld in Form eines Rüstungsständer mit einer Shulker-Kiste wird über dem Hauptfeld gespawnt und alle Felder bekommen ihre Position um eins erhöht.
execute if entity @s[tag=EtiDiZS.p1FeldAnzahlAnheben,scores={PZDiZS.p1Pos=..63}] run summon minecraft:armor_stand ~ ~1.5 ~ {NoGravity:true,Small:true,Invisible:true,Marker:true,CustomNameVisible:true,CustomName:'{"text":"0","color":"dark_purple","bold":true}',Tags:["EtiDiZS.p1Alle","EtiDiZS.p1Inhalt"],ArmorItems:[{},{},{},{id:"minecraft:chest",count:1} ] }
scoreboard players add @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Inhalt] PZDiZS.p1Wert 0
execute if entity @s[tag=EtiDiZS.p1FeldAnzahlAnheben,scores={PZDiZS.p1Pos=..63}] run scoreboard players add @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Inhalt] PZDiZS.p1Pos 1

# Danach wird die neue Anzahl der Felder als Wert in der Güterlore gespeichert, welche somit immer die aktuelle Anzahl ihrer Felder gespeichert hat.
execute if entity @s[tag=EtiDiZS.p1FeldAnzahlAnheben] store result score @s PZDiZS.p1Pos if entity @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Inhalt]
execute if entity @s[tag=EtiDiZS.p1FeldAnzahlAnheben,scores={PZDiZS.p1Pos=..63}] unless score #VarDiZS.p1FelderErzeugen PZDiZS.p1Wert matches 1.. run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.1:\n",{"text":"Feld.Länge + 1 = neues Feld[","bold":true},{"score":{"name":"@s","objective":"PZDiZS.p1Pos"},"bold":true,"color":"green"},{"text":"]","bold":true} ]

# Die aktuelle Position wird um eins erhöht.
execute if entity @s[tag=EtiDiZS.p1FeldAnzahlAnheben,scores={PZDiZS.p1Pos=..63}] unless score #VarDiZS.p1FelderErzeugen PZDiZS.p1Wert matches 1.. run scoreboard players add #VarDiZS.p1AktuellePosition PZDiZS.p1Pos 1

# Verringert den Wert der Variable um eins, falls sie mindestens noch den Wert eins hat.
execute if entity @s[tag=EtiDiZS.p1FeldAnzahlAnheben,scores={PZDiZS.p1Pos=..63}] if score #VarDiZS.p1FelderErzeugen PZDiZS.p1Wert matches 1.. run scoreboard players remove #VarDiZS.p1FelderErzeugen PZDiZS.p1Wert 1

# Die aktuelle Feldanzahl wird ausgegeben.
execute if entity @s[tag=EtiDiZS.p1FeldAnzahlAusgeben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.1:\n",{"text":"Feld.Länge == ","bold":true},{"score":{"name":"@s","objective":"PZDiZS.p1Pos"},"bold":true,"color":"green"} ]

# Das oberste Feld wird gelöscht.
execute if entity @s[tag=EtiDiZS.p1FeldAnzahlVerringern,scores={PZDiZS.p1Pos=1..}] run kill @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Inhalt,sort=furthest,limit=1]

# Danach wird die neue Anzahl Felder als Punktestand in der Güterlore gespeichert, welche somit immer die aktuelle Anzahl ihrer Felder gespeichert hat.
execute if entity @s[tag=EtiDiZS.p1FeldAnzahlVerringern] store result score @s PZDiZS.p1Pos if entity @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Inhalt]
execute if entity @s[tag=EtiDiZS.p1FeldAnzahlVerringern] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.1:\n",{"text":"Feld.Länge - 1 = neues Feld[","bold":true},{"score":{"name":"@s","objective":"PZDiZS.p1Pos"},"bold":true,"color":"green"},{"text":"]","bold":true} ]

# Falls die aktuelle ausgewählte Position das gelöschte Feld war, wird die aktuelle Position auf das nächst niedrigere Feld gesetzt.
execute if entity @s[tag=EtiDiZS.p1FeldAnzahlVerringern] if score #VarDiZS.p1AktuellePosition PZDiZS.p1Pos > @s PZDiZS.p1Pos run scoreboard players remove #VarDiZS.p1AktuellePosition PZDiZS.p1Pos 1
