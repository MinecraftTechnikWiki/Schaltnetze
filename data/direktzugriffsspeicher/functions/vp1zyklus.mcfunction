# Falls die Option Felder erzeugen angeklickt wurde, besitzt die Variable einen Wert ab eins oder höher, wenn dass der Fall ist, wird von der Güterlore der Gegenstand fürs "Feld hinzufügen" entfernt, sodass diese Option aktiviert wird. Damit der Spieler dies angezeigt bekommt, wird sein Wert auf eins gesetzt.
execute if score #VarDiZS.p1FelderErzeugen PZDiZS.p1Wert matches 1.. as @e[type=minecraft:chest_minecart,tag=EtiDiZS.p1GUI,sort=nearest,limit=1] at @s store result score @p[distance=..5] PZDiZS.p1Pos run data remove entity @s Items[{Slot:3b}]

# Die Anzahl der belegten Slots, in der schwebende Güterlore mit Shulker-Kiste, wird ausgelesen und nur wenn sie nicht übereinstimmt, wird die Funktion geladen.
execute as @e[type=minecraft:chest_minecart,tag=EtiDiZS.p1GUI,sort=nearest,limit=1] store result score @s PZDiZS.p1Wert run data get entity @s Items
execute as @e[type=minecraft:chest_minecart,tag=EtiDiZS.p1GUI,sort=nearest,limit=1] unless entity @s[scores={PZDiZS.p1Wert=11}] at @s run function direktzugriffsspeicher:vp1menu

# Das ausgewählte Feld erhält Leucht- und Partikeleffekte, um es sofort ausfindig machen zu können.
execute as @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Inhalt] unless score @s PZDiZS.p1Pos = #VarDiZS.p1AktuellePosition PZDiZS.p1Pos run effect clear @s minecraft:glowing
execute as @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Inhalt] if score @s PZDiZS.p1Pos = #VarDiZS.p1AktuellePosition PZDiZS.p1Pos run effect give @s minecraft:glowing 1 1
execute as @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Inhalt] if score @s PZDiZS.p1Pos = #VarDiZS.p1AktuellePosition PZDiZS.p1Pos at @s run particle minecraft:block{block_state:{Name:"minecraft:lime_concrete"} } ~ ~1.1 ~ 0 0 0 0.1 1 normal @a[distance=..25]
