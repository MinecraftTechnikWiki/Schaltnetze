# Die aktuelle Position wird zwischengespeichert und der Kopfteil der tellraw-Nachricht wird ausgegeben.
scoreboard players add #VarDiZS.p3PositionAusgebenDimension2 PZDiZS.p3Pos 1
scoreboard players set #VarDiZS.p3PositionAusgebenDimension3 PZDiZS.p3Pos 1
execute if score #VarDiZS.p3PositionAusgebenDimension2 PZDiZS.p3Pos <= #VarDiZS.p3Dimension2 PZDiZS.p3Felder run function direktzugriffsspeicher:vp3menu_werte_dimension_3
execute if score #VarDiZS.p3PositionAusgebenDimension2 PZDiZS.p3Pos <= #VarDiZS.p3Dimension2 PZDiZS.p3Felder run function direktzugriffsspeicher:vp3menu_werte_dimension_2
