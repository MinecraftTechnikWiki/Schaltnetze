# Wenn die vom Spieler eingestellte Position erreicht wurde, wird der Wert an dieser Position aus der Felderreihe ausgelesen und anschließend wird der Wert um eins verringert oder erhöht und wieder in die Felderreihe gespeichert.
execute if score VarDiZS.2Position2 PZDiZS.2Pos = VarDiZS.2AktuellePosition2 PZDiZS.2Pos store result score VarDiZS.2Wert PZDiZS.2Pos run data get storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder"[0][0]
execute if entity @s[scores={PZDiZS.2Ausl=4}] if score VarDiZS.2Position2 PZDiZS.2Pos = VarDiZS.2AktuellePosition2 PZDiZS.2Pos store result storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder"[0][0] int 1 run scoreboard players add VarDiZS.2Wert PZDiZS.2Pos 1
execute if entity @s[scores={PZDiZS.2Ausl=-4}] if score VarDiZS.2Position2 PZDiZS.2Pos = VarDiZS.2AktuellePosition2 PZDiZS.2Pos store result storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder"[0][0] int 1 run scoreboard players remove VarDiZS.2Wert PZDiZS.2Pos 1

# Das erste Feld wird an die letzte Position der Felderreihe verschoben.
data modify storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder"[0] append from storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder"[0][0]
data remove storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder"[0][0]

# Die aktuelle Position wird um eins erhöht und wenn sie damit noch nicht die komplette Felderreihe durchlaufen hat, wird die Felder-Funktion selbst nochmal aufgerufen.
scoreboard players add VarDiZS.2AktuellePosition2 PZDiZS.2Pos 1
execute if score VarDiZS.2AktuellePosition2 PZDiZS.2Pos < VarDiZS.2Dimension2 PZDiZS.2Pos run function direktzugriffsspeicher:v2dimension2
