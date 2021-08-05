# Gibt die neue erhöhte Position aus.
execute if entity @s[tag=EtiDiZS.p1PositionAufsteigen] run scoreboard players add #VarDiZS.p1AktuellePosition PZDiZS.p1Pos 1
execute if entity @s[tag=EtiDiZS.p1PositionAufsteigen] if score #VarDiZS.p1AktuellePosition PZDiZS.p1Pos > @s PZDiZS.p1Pos run scoreboard players set #VarDiZS.p1AktuellePosition PZDiZS.p1Pos 1
execute if entity @s[tag=EtiDiZS.p1PositionAufsteigen] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.1:\n",{"text":"Feld.Position + 1 = ","bold":true},{"score":{"name":"#VarDiZS.p1AktuellePosition","objective":"PZDiZS.p1Pos"},"bold":true,"color":"green"} ]

# Gibt die aktuelle Position aus.
execute if entity @s[tag=EtiDiZS.p1PositionAusgeben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.1:\n",{"text":"Feld.Position == ","bold":true},{"score":{"name":"#VarDiZS.p1AktuellePosition","objective":"PZDiZS.p1Pos"},"bold":true,"color":"green"} ]

# Gibt die neue verringerte Position aus.
execute if entity @s[tag=EtiDiZS.p1PositionAbsteigen] run scoreboard players remove #VarDiZS.p1AktuellePosition PZDiZS.p1Pos 1
execute if entity @s[tag=EtiDiZS.p1PositionAbsteigen] if score #VarDiZS.p1AktuellePosition PZDiZS.p1Pos matches ..0 run scoreboard players operation #VarDiZS.p1AktuellePosition PZDiZS.p1Pos = @s PZDiZS.p1Pos
execute if entity @s[tag=EtiDiZS.p1PositionAbsteigen] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.1:\n",{"text":"Feld.Position - 1 = ","bold":true},{"score":{"name":"#VarDiZS.p1AktuellePosition","objective":"PZDiZS.p1Pos"},"bold":true,"color":"green"} ]
