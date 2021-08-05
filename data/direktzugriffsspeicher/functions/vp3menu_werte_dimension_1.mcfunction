# Die aktuelle Position wird zwischengespeichert und der Kopfteil der tellraw-Nachricht wird ausgegeben.
scoreboard players add #VarDiZS.p3PositionAusgebenDimension1 PZDiZS.p3Pos 1
scoreboard players set #VarDiZS.p3PositionAusgebenDimension2 PZDiZS.p3Pos 0
execute if score #VarDiZS.p3PositionAusgebenDimension1 PZDiZS.p3Pos <= @s PZDiZS.p3Felder run function direktzugriffsspeicher:vp3menu_werte_dimension_2
execute if score #VarDiZS.p3PositionAusgebenDimension1 PZDiZS.p3Pos <= @s PZDiZS.p3Felder run function direktzugriffsspeicher:vp3menu_werte_dimension_1
