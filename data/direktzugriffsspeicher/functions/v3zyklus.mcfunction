# Wenn Spieler den Stock ausgewählt haben, erhalten sie ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigDiZS.3Felder:true}] run tag @s add EtiDiZS.3Ausgewaehlt

# Wenn Spieler den Stock gerade erst ausgewählt haben, wird ihnen der Auslöser-Wert, die Position und die Dimension gesetzt.
scoreboard players set @a[tag=EtiDiZS.3Ausgewaehlt,tag=!EtiDiZS.3Auswahl] PZDiZS.3Ausl -99
scoreboard players add @a[tag=EtiDiZS.3Ausgewaehlt,tag=!EtiDiZS.3Auswahl] PZDiZS.3Pos 0
scoreboard players add @a[tag=EtiDiZS.3Ausgewaehlt,tag=!EtiDiZS.3Auswahl] PZDiZS.3Dim 0

# Wenn Spieler den Stock ausgewählt haben und irgend einen Auslöser angeklickt haben, wird die Auslöser-Funktion gestartet.
execute as @a[tag=EtiDiZS.3Ausgewaehlt] unless entity @s[scores={PZDiZS.3Ausl=0}] run function direktzugriffsspeicher:v3ausloeser

# Es wird ein Etikett gegeben oder genommen, je nach dem ob man gerade Stock ausgewählt hat, oder nicht.
tag @a[tag=EtiDiZS.3Ausgewaehlt,tag=!EtiDiZS.3Auswahl] add EtiDiZS.3Auswahl
tag @a[tag=!EtiDiZS.3Ausgewaehlt,tag=EtiDiZS.3Auswahl] remove EtiDiZS.3Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiDiZS.3Ausgewaehlt] remove EtiDiZS.3Ausgewaehlt
