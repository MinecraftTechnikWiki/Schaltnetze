# Wenn die vom Spieler eingestellte Position erreicht wurde, wird der Wert an dieser Position aus der Felderreihe ausgelesen und anschließend wird der Wert um eins verringert oder erhöht und wieder in die Felderreihe gespeichert.
execute if score VarDiZS.3Position3 PZDiZS.3Pos = VarDiZS.3AktuellePosition3 PZDiZS.3Pos store result score VarDiZS.3Wert PZDiZS.3Pos run data get storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[0][0][0]
execute if entity @s[scores={PZDiZS.3Ausl=4}] if score VarDiZS.3Position3 PZDiZS.3Pos = VarDiZS.3AktuellePosition3 PZDiZS.3Pos store result storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[0][0][0] int 1 run scoreboard players add VarDiZS.3Wert PZDiZS.3Pos 1
execute if entity @s[scores={PZDiZS.3Ausl=-4}] if score VarDiZS.3Position3 PZDiZS.3Pos = VarDiZS.3AktuellePosition3 PZDiZS.3Pos store result storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[0][0][0] int 1 run scoreboard players remove VarDiZS.3Wert PZDiZS.3Pos 1

# Das erste Feld wird an die letzte Position der Felderreihe verschoben.
data modify storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[0][0] append from storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[0][0][0]
data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[0][0][0]

# Die aktuelle Position wird um eins erhöht und wenn sie damit noch nicht die komplette Felderreihe durchlaufen hat, wird die Felder-Funktion selbst nochmal aufgerufen.
scoreboard players add VarDiZS.3AktuellePosition3 PZDiZS.3Pos 1
execute if score VarDiZS.3AktuellePosition3 PZDiZS.3Pos < VarDiZS.3Dimension3 PZDiZS.3Pos run function direktzugriffsspeicher:v3dimension3
