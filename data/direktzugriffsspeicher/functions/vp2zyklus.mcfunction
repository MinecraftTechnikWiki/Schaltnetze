# Falls die Option Felder erzeugen angeklickt wurde, besitzt die Variable einen Wert ab eins oder höher, wenn dass der Fall ist, wird von der Güterlore der Gegenstand fürs "Feld hinzufügen" entfernt, sodass diese Option aktiviert wird. Damit der Spieler dies angezeigt bekommt, wird sein Wert auf eins gesetzt.
execute if score #VarDiZS.p2FelderErzeugen PZDiZS.p2Felder matches 1.. as @e[type=minecraft:chest_minecart,tag=EtiDiZS.p2GUI,sort=nearest,limit=1] at @s store result score @p[distance=..5] PZDiZS.p2Pos run data remove entity @s Items[{Slot:2b}]

# Die Anzahl der belegten Slots, in der schwebende Güterlore mit Shulker-Kiste, wird ausgelesen und nur wenn sie nicht übereinstimmt, wird die Funktion geladen.
execute as @e[type=minecraft:chest_minecart,tag=EtiDiZS.p2GUI,sort=nearest,limit=1] store result score @s PZDiZS.p2Wert run data get entity @s Items
execute as @e[type=minecraft:chest_minecart,tag=EtiDiZS.p2GUI,sort=nearest,limit=1] unless entity @s[scores={PZDiZS.p2Wert=14}] at @s run function direktzugriffsspeicher:vp2menu

# Von der Güterlore aus, werden in einem Radius von maximal 128 Blöcken, alle Felder der ersten Dimension ausgewählt und geprüft ob sie noch Felder beantragen, falls ja wird die Funktion für die zweite Dimension aufgerufen.
execute at @e[type=minecraft:chest_minecart,tag=EtiDiZS.p2GUI,sort=nearest,limit=1] as @e[distance=..128,sort=nearest,type=minecraft:armor_stand,tag=EtiDiZS.p2FeldDimension1,tag=EtiDiZS.p2Dimensionen] unless score @s PZDiZS.p2Felder matches 0 at @s run function direktzugriffsspeicher:vp2dimension_2

# Alle Felder bekommen den Leuchteffekt entfernt.
effect clear @e[tag=EtiDiZS.p2Dimensionen] minecraft:glowing

# Das ausgewählte Feld der ersten Dimension erhält Leucht- und Partikeleffekte, um es sofort ausfindig machen zu können.
execute as @e[type=minecraft:armor_stand,tag=EtiDiZS.p2FeldDimension1] if score @s PZDiZS.p2Pos = #VarDiZS.p2AktuellePositionDimension1 PZDiZS.p2Pos run effect give @s minecraft:glowing 1 1
execute as @e[type=minecraft:armor_stand,tag=EtiDiZS.p2FeldDimension1] if score @s PZDiZS.p2Pos = #VarDiZS.p2AktuellePositionDimension1 PZDiZS.p2Pos at @s run particle minecraft:block{block_state:{Name:"minecraft:lime_concrete"} } ~ ~1.1 ~ 0 0 0 0.1 1 normal @a[distance=..25]

# Das ausgewählte Feld der zweiten Dimension erhält Leucht- und Partikeleffekte, um es sofort ausfindig machen zu können.
execute as @e[type=minecraft:armor_stand,tag=EtiDiZS.p2FeldDimension1] if score @s PZDiZS.p2Pos = #VarDiZS.p2AktuellePositionDimension1 PZDiZS.p2Pos at @s align xyz positioned ~-0.2 ~-0.5 ~-0.2 as @e[dx=64,dy=0.4,dz=0.4,type=minecraft:armor_stand,tag=EtiDiZS.p2Inhalt] if score @s PZDiZS.p2Pos = #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos run effect give @s minecraft:glowing 1 1
execute as @e[type=minecraft:armor_stand,tag=EtiDiZS.p2FeldDimension1] if score @s PZDiZS.p2Pos = #VarDiZS.p2AktuellePositionDimension1 PZDiZS.p2Pos at @s align xyz positioned ~-0.2 ~-0.5 ~-0.2 as @e[dx=64,dy=0.4,dz=0.4,type=minecraft:armor_stand,tag=EtiDiZS.p2Inhalt] if score @s PZDiZS.p2Pos = #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos at @s run particle minecraft:block{block_state:{Name:"minecraft:red_concrete"} } ~ ~1.1 ~ 0 0 0 0.1 1 normal @a[distance=..25]
