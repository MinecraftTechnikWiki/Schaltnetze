# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZKNeur.1Ausl

# Der Datenspeicher wird geleert.
data remove storage kuenstliches_neuron:v1daten "EigKNeur.1Neuron"

# Das Etikett zur Auswahl des Stockes wird entfernt.
tag @a[tag=EtiKNeur.1Auswahl] remove EtiKNeur.1Auswahl

# Der Stock wird aus dem Inventar entfernt.
clear @a minecraft:stick[minecraft:custom_data~{EigKNeur.1Alle:true}]

# Falls der Stock auf den Boden geworfen wurde, wird er ebenfalls entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigKNeur.1Alle:true}] run kill @s
