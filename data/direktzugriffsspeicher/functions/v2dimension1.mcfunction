# Die Variable für die zweite Dimension wird auf null gesetzt und wird für die nachfolgende Funktion verwendet. Die Funktion wird nur dann geladen wenn die aktuelle Position mit der vom Spieler eingestellten Position übereinstimmt.
scoreboard players set VarDiZS.2AktuellePosition2 PZDiZS.2Pos 0
execute if score VarDiZS.2Position1 PZDiZS.2Pos = VarDiZS.2AktuellePosition1 PZDiZS.2Pos run function direktzugriffsspeicher:v2dimension2

# Die Felderreihe der zweiten Dimension wird von ganz vorne nach ganz hinten verschoben.
data modify storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder" append from storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder"[0]
data remove storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder"[0]

# Die Variable der ersten Dimension wird um eins erhöht und solange die Felderreihe nicht komplett durch gearbeitet wurde, wird diese Funktion selbst erneut aufgerufen.
scoreboard players add VarDiZS.2AktuellePosition1 PZDiZS.2Pos 1
execute if score VarDiZS.2AktuellePosition1 PZDiZS.2Pos < VarDiZS.2Dimension1 PZDiZS.2Pos run function direktzugriffsspeicher:v2dimension1
