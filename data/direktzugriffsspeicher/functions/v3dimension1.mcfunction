# Die Variable für die zweite Dimension wird auf null gesetzt und wird für die nachfolgende Funktion verwendet. Die Funktion wird nur dann geladen wenn die aktuelle Position mit der vom Spieler eingestellten Position übereinstimmt.
scoreboard players set VarDiZS.3AktuellePosition2 PZDiZS.3Pos 0
execute if score VarDiZS.3Position1 PZDiZS.3Pos = VarDiZS.3AktuellePosition1 PZDiZS.3Pos run function direktzugriffsspeicher:v3dimension2

# Die Felderreihe der zweiten Dimension wird von ganz vorne nach ganz hinten verschoben.
data modify storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder" append from storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[0]
data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[0]

# Die Variable der ersten Dimension wird um eins erhöht und solange die Felderreihe nicht komplett durch gearbeitet wurde, wird diese Funktion selbst erneut aufgerufen.
scoreboard players add VarDiZS.3AktuellePosition1 PZDiZS.3Pos 1
execute if score VarDiZS.3AktuellePosition1 PZDiZS.3Pos < VarDiZS.3Dimension1 PZDiZS.3Pos run function direktzugriffsspeicher:v3dimension1
