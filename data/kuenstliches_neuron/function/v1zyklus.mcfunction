# Wenn Spieler den Stock ausgewählt haben, erhalten sie ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigKNeur.1Neuron:true}] run tag @s add EtiKNeur.1Ausgewaehlt

# Wenn Spieler den Stock gerade erst ausgewählt haben, wird ihr Auslöser-Wert auf -99 gesetzt.
scoreboard players set @a[tag=EtiKNeur.1Ausgewaehlt,tag=!EtiKNeur.1Auswahl] PZKNeur.1Ausl -99

# Spieler, die den Stock ausgewählt haben, erhalten die Auslöser-Funktion.
execute as @a[tag=EtiKNeur.1Ausgewaehlt] unless entity @s[scores={PZKNeur.1Ausl=0}] at @s run function kuenstliches_neuron:v1ausloeser

# Das Etikett wird gegeben oder entfernt, je nachdem, ob der Stock gerade ausgewählt wurde.
tag @a[tag=EtiKNeur.1Ausgewaehlt,tag=!EtiKNeur.1Auswahl] add EtiKNeur.1Auswahl
tag @a[tag=!EtiKNeur.1Ausgewaehlt,tag=EtiKNeur.1Auswahl] remove EtiKNeur.1Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiKNeur.1Ausgewaehlt] remove EtiKNeur.1Ausgewaehlt
