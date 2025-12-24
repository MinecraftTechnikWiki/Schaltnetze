# Wenn die vom Spieler eingestellte Position erreicht wurde, wird der Wert an dieser Position aus der Felderreihe ausgelesen und anschließend wird der Wert um eins verringert oder erhöht und wieder in die Felderreihe gespeichert.
execute if score @s PZDiZS.1Pos = VarDiZS.1AktuellePosition PZDiZS.1Pos store result score VarDiZS.1Wert PZDiZS.1Pos run data get storage direktzugriffsspeicher:v1daten "EigDiZS.1Felder"[0]
execute if score @s[scores={PZDiZS.1Ausl=3}] PZDiZS.1Pos = VarDiZS.1AktuellePosition PZDiZS.1Pos store result storage direktzugriffsspeicher:v1daten "EigDiZS.1Felder"[0] int 1 run scoreboard players add VarDiZS.1Wert PZDiZS.1Pos 1
execute if score @s[scores={PZDiZS.1Ausl=-3}] PZDiZS.1Pos = VarDiZS.1AktuellePosition PZDiZS.1Pos store result storage direktzugriffsspeicher:v1daten "EigDiZS.1Felder"[0] int 1 run scoreboard players remove VarDiZS.1Wert PZDiZS.1Pos 1

# Das erste Feld wird an die letzte Position der Felderreihe verschoben.
data modify storage direktzugriffsspeicher:v1daten "EigDiZS.1Felder" append from storage direktzugriffsspeicher:v1daten "EigDiZS.1Felder"[0]
data remove storage direktzugriffsspeicher:v1daten "EigDiZS.1Felder"[0]

# Die aktuelle Position wird um eins erhöht und wenn sie damit noch nicht die komplette Felderreihe durchlaufen hat, wird die Felder-Funktion selbst nochmal aufgerufen.
scoreboard players add VarDiZS.1AktuellePosition PZDiZS.1Pos 1
execute if score VarDiZS.1AktuellePosition PZDiZS.1Pos < VarDiZS.1Laenge PZDiZS.1Pos run function direktzugriffsspeicher:v1felder
