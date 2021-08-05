# Die aktuelle Position wird zwischengespeichert und der Kopfteil der tellraw-Nachricht wird ausgegeben.
scoreboard players add #VarDiZS.p2PositionAusgebenDimension1 PZDiZS.p2Pos 1
scoreboard players set #VarDiZS.p2PositionAusgebenDimension2 PZDiZS.p2Pos 1
execute if score #VarDiZS.p2PositionAusgebenDimension1 PZDiZS.p2Pos <= @s PZDiZS.p2Felder run function direktzugriffsspeicher:vp2menu_werte_dimension_2
execute if score #VarDiZS.p2PositionAusgebenDimension1 PZDiZS.p2Pos <= @s PZDiZS.p2Felder run function direktzugriffsspeicher:vp2menu_werte_dimension_1
