# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZKNeur.2Ausl

# Der Datenspeicher wird geleert.
data remove storage kuenstliches_neuron:v2daten "EigKNeur.2Neuron"

# Das Etikett zur Auswahl des Stockes wird entfernt.
tag @a[tag=EtiKNeur.2Auswahl] remove EtiKNeur.2Auswahl

# Der Stock wird aus dem Inventar entfernt.
clear @a minecraft:stick[minecraft:custom_data~{EigKNeur.2Alle:true}]

# Falls der Stock auf den Boden geworfen wurde, wird er ebenfalls entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigKNeur.2Alle:true}] run kill @s
