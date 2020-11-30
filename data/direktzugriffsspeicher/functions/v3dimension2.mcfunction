
scoreboard players set VarDiZS.3AktuellePosition3 PZDiZS.3Pos 0
function direktzugriffsspeicher:v3dimension3

data modify storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[0] append from storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[0][0]
data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[0][0]

scoreboard players add VarDiZS.3AktuellePosition2 PZDiZS.3Pos 1
execute if score VarDiZS.3AktuellePosition2 PZDiZS.3Pos < VarDiZS.3Dimension2 PZDiZS.3Pos run function direktzugriffsspeicher:v3dimension2
