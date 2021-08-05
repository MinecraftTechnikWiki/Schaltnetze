# Erhöht die aktuelle Position der zweiten Dimension um eins und falls die aktuelle Position der zweiten Dimension über dem Maximum ist, wird sie wieder auf eins zurückgesetzt.
execute if entity @s[tag=EtiDiZS.p2PositionAufsteigen] run scoreboard players add #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos 1
execute if entity @s[tag=EtiDiZS.p2PositionAufsteigen] if score #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos > #VarDiZS.p2Dimension2 PZDiZS.p2Felder run scoreboard players set #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos 1

# Falls die Position der zweiten Dimension aktuell auf eins gesetzt wurde, wird die Position der zweiten Dimension um eins erhöht und anschließend geprüft ob sie über das Maximum gelangt ist, dann wird sie auch auf eins zurük gesetzt.
execute if entity @s[tag=EtiDiZS.p2PositionAufsteigen] if score #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos matches 1 run scoreboard players add #VarDiZS.p2AktuellePositionDimension1 PZDiZS.p2Pos 1
execute if entity @s[tag=EtiDiZS.p2PositionAufsteigen] if score #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos matches 1 if score #VarDiZS.p2AktuellePositionDimension1 PZDiZS.p2Pos > @s PZDiZS.p2Felder run scoreboard players set #VarDiZS.p2AktuellePositionDimension1 PZDiZS.p2Pos 1

# Gibt die veränderten Positionen als tellraw-Nachrichten aus.
execute if entity @s[tag=EtiDiZS.p2PositionAufsteigen] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.2:"]
execute if entity @s[tag=EtiDiZS.p2PositionAufsteigen] if score #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos matches 1 run tellraw @a[distance=..25] ["",{"text":"Feld.Position + 1 = ","bold":true},{"score":{"name":"#VarDiZS.p2AktuellePositionDimension1","objective":"PZDiZS.p2Pos"},"bold":true,"color":"green"}]
execute if entity @s[tag=EtiDiZS.p2PositionAufsteigen] run tellraw @a[distance=..25] ["",{"text":"Feld[","bold":true},{"score":{"name":"#VarDiZS.p2AktuellePositionDimension1","objective":"PZDiZS.p2Pos"},"bold":true,"color":"green"},{"text":"].Position + 1 = ","bold":true},{"score":{"name":"#VarDiZS.p2AktuellePositionDimension2","objective":"PZDiZS.p2Pos"},"bold":true,"color":"red"} ]

# Gibt die aktuelle Position aus.
execute if entity @s[tag=EtiDiZS.p2PositionAusgeben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.2:\n",{"text":"Feld[","bold":true},{"score":{"name":"#VarDiZS.p2AktuellePositionDimension1","objective":"PZDiZS.p2Pos"},"bold":true,"color":"green"},{"text":"].Position == ","bold":true},{"score":{"name":"#VarDiZS.p2AktuellePositionDimension2","objective":"PZDiZS.p2Pos"},"bold":true,"color":"red"} ]

# Gibt die neue verringerte Position der zweiten Dimension aus.
execute if entity @s[tag=EtiDiZS.p2PositionAbsteigen] run scoreboard players remove #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos 1
execute if entity @s[tag=EtiDiZS.p2PositionAbsteigen] if score #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos matches ..0 run scoreboard players operation #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos = #VarDiZS.p2Dimension2 PZDiZS.p2Felder

# Falls Position der zweiten Dimension wieder beim Ende ist, wird die Position der ersten Dimension um eins verringert, falls sie dann auch unter eins sein sollte, wird sie wieder auf das Ende gesetzt.
execute if entity @s[tag=EtiDiZS.p2PositionAbsteigen] if score #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos = #VarDiZS.p2Dimension2 PZDiZS.p2Felder run scoreboard players remove #VarDiZS.p2AktuellePositionDimension1 PZDiZS.p2Pos 1
execute if entity @s[tag=EtiDiZS.p2PositionAbsteigen] if score #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos = #VarDiZS.p2Dimension2 PZDiZS.p2Felder if score #VarDiZS.p2AktuellePositionDimension1 PZDiZS.p2Pos matches ..0 run scoreboard players operation #VarDiZS.p2AktuellePositionDimension1 PZDiZS.p2Pos = @s PZDiZS.p2Felder

# Gibt die veränderten Positionen als tellraw-Nachrichten aus.
execute if entity @s[tag=EtiDiZS.p2PositionAbsteigen] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.2:"]
execute if entity @s[tag=EtiDiZS.p2PositionAbsteigen] if score #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos = #VarDiZS.p2Dimension2 PZDiZS.p2Felder run tellraw @a[distance=..25] ["",{"text":"Feld.Position - 1 = ","bold":true},{"score":{"name":"#VarDiZS.p2AktuellePositionDimension1","objective":"PZDiZS.p2Pos"},"bold":true,"color":"green"}]
execute if entity @s[tag=EtiDiZS.p2PositionAbsteigen] run tellraw @a[distance=..25] ["",{"text":"Feld[","bold":true},{"score":{"name":"#VarDiZS.p2AktuellePositionDimension1","objective":"PZDiZS.p2Pos"},"bold":true,"color":"green"},{"text":"].Position - 1 = ","bold":true},{"score":{"name":"#VarDiZS.p2AktuellePositionDimension2","objective":"PZDiZS.p2Pos"},"bold":true,"color":"red"} ]
