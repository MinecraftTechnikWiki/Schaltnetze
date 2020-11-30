
scoreboard players set VarDiZS.2AktuellePosition2 PZDiZS.2Pos 0
function direktzugriffsspeicher:v2dimension2

data modify storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder" append from storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder"[0]
data remove storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder"[0]

scoreboard players add VarDiZS.2AktuellePosition1 PZDiZS.2Pos 1
execute if score VarDiZS.2AktuellePosition1 PZDiZS.2Pos < VarDiZS.2Dimension1 PZDiZS.2Pos run function direktzugriffsspeicher:v2dimension1
