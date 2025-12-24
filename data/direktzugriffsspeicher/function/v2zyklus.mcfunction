# Wenn Spieler den Stock ausgewählt haben, erhalten sie ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigDiZS.2Felder:true}] run tag @s add EtiDiZS.2Ausgewaehlt

# Wenn Spieler den Stock gerade erst ausgewählt haben, wird ihnen der Auslöser-Wert, die Position und die Dimension gesetzt.
scoreboard players set @a[tag=EtiDiZS.2Ausgewaehlt,tag=!EtiDiZS.2Auswahl] PZDiZS.2Ausl -99
scoreboard players add @a[tag=EtiDiZS.2Ausgewaehlt,tag=!EtiDiZS.2Auswahl] PZDiZS.2Pos 0
scoreboard players add @a[tag=EtiDiZS.2Ausgewaehlt,tag=!EtiDiZS.2Auswahl] PZDiZS.2Dim 0

# Wenn Spieler den Stock ausgewählt haben und irgend einen Auslöser angeklickt haben, wird die Auslöser-Funktion gestartet.
execute as @a[tag=EtiDiZS.2Ausgewaehlt] unless entity @s[scores={PZDiZS.2Ausl=0}] run function direktzugriffsspeicher:v2ausloeser

# Es wird ein Etikett gegeben oder genommen, je nach dem ob man gerade Stock ausgewählt hat, oder nicht.
tag @a[tag=EtiDiZS.2Ausgewaehlt,tag=!EtiDiZS.2Auswahl] add EtiDiZS.2Auswahl
tag @a[tag=!EtiDiZS.2Ausgewaehlt,tag=EtiDiZS.2Auswahl] remove EtiDiZS.2Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiDiZS.2Ausgewaehlt] remove EtiDiZS.2Ausgewaehlt
