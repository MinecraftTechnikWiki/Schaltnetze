# Die zwei Punkte-Ziele werden entfernt.
scoreboard objectives remove PZDiZS.1Ausl
scoreboard objectives remove PZDiZS.1Pos

# Der Datenspeicher wird geleert.
data remove storage direktzugriffsspeicher:v1daten "EigDiZS.1Felder"

# Das Etikett zur Auswahl des Stockes wird entfernt.
tag @a[tag=EtiDiZS.1Auswahl] remove EtiDiZS.1Auswahl

# Der Stock wird aus dem Inventar entfernt.
clear @a minecraft:stick[minecraft:custom_data~{EigDiZS.1Alle:true}]

# Falls der Stock auf den Boden geworfen wurde, wird ebenfalls entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigDiZS.1Alle:true}] run kill @s
