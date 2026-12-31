# Wenn Spieler den Stock ausgewählt haben, erhalten sie ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigKNeur.2Neuron:true}] run tag @s add EtiKNeur.2Ausgewaehlt

# Wenn Spieler den Stock gerade erst ausgewählt haben, wird ihr Auslöser-Wert auf -99 gesetzt.
scoreboard players set @a[tag=EtiKNeur.2Ausgewaehlt,tag=!EtiKNeur.2Auswahl] PZKNeur.2Ausl -99

# Spieler, die den Stock ausgewählt haben, erhalten die Auslöser-Funktion.
execute as @a[tag=EtiKNeur.2Ausgewaehlt] unless entity @s[scores={PZKNeur.2Ausl=0}] at @s run function kuenstliches_neuron:v2ausloeser

# Das Etikett wird gegeben oder entfernt, je nachdem, ob der Stock gerade ausgewählt wurde.
tag @a[tag=EtiKNeur.2Ausgewaehlt,tag=!EtiKNeur.2Auswahl] add EtiKNeur.2Auswahl
tag @a[tag=!EtiKNeur.2Ausgewaehlt,tag=EtiKNeur.2Auswahl] remove EtiKNeur.2Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiKNeur.2Ausgewaehlt] remove EtiKNeur.2Ausgewaehlt
