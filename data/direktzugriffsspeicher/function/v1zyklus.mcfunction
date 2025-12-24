# Wenn Spieler den Stock ausgewählt haben, erhalten sie ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigDiZS.1Felder:true}] run tag @s add EtiDiZS.1Ausgewaehlt

# Wenn Spieler den Stock gerade erst ausgewählt haben, wird ihnen der Auslöser-Wert und die Position gesetzt.
scoreboard players set @a[tag=EtiDiZS.1Ausgewaehlt,tag=!EtiDiZS.1Auswahl] PZDiZS.1Ausl -99
scoreboard players add @a[tag=EtiDiZS.1Ausgewaehlt,tag=!EtiDiZS.1Auswahl] PZDiZS.1Pos 0

# Wenn Spieler den Stock ausgewählt haben und irgend einen Auslöser angeklickt haben, wird die Auslöser-Funktion gestartet.
execute as @a[tag=EtiDiZS.1Ausgewaehlt] unless entity @s[scores={PZDiZS.1Ausl=0}] run function direktzugriffsspeicher:v1ausloeser

# Es wird ein Etikett gegeben oder genommen, je nach dem ob man gerade Stock ausgewählt hat, oder nicht.
tag @a[tag=EtiDiZS.1Ausgewaehlt,tag=!EtiDiZS.1Auswahl] add EtiDiZS.1Auswahl
tag @a[tag=!EtiDiZS.1Ausgewaehlt,tag=EtiDiZS.1Auswahl] remove EtiDiZS.1Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiDiZS.1Ausgewaehlt] remove EtiDiZS.1Ausgewaehlt
