# Wenn Spieler den Stock ausgewählt haben, erhalten sie ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigKNeur.3Neuron:true}] run tag @s add EtiKNeur.3Ausgewaehlt

# Wenn Spieler den Stock gerade erst ausgewählt haben, wird ihr Auslöser-Wert auf -99 gesetzt.
scoreboard players set @a[tag=EtiKNeur.3Ausgewaehlt,tag=!EtiKNeur.3Auswahl] PZKNeur.3Ausl -99

# Spieler, die den Stock ausgewählt haben, erhalten die Auslöser-Funktion.
execute as @a[tag=EtiKNeur.3Ausgewaehlt] unless entity @s[scores={PZKNeur.3Ausl=0}] at @s run function kuenstliches_neuron:v3ausloeser

# Das Etikett wird gegeben oder entfernt, je nachdem, ob der Stock gerade ausgewählt wurde.
tag @a[tag=EtiKNeur.3Ausgewaehlt,tag=!EtiKNeur.3Auswahl] add EtiKNeur.3Auswahl
tag @a[tag=!EtiKNeur.3Ausgewaehlt,tag=EtiKNeur.3Auswahl] remove EtiKNeur.3Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiKNeur.3Ausgewaehlt] remove EtiKNeur.3Ausgewaehlt
