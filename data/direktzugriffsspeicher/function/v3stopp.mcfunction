# Die drei Punkte-Ziele werden entfernt.
scoreboard objectives remove PZDiZS.3Ausl
scoreboard objectives remove PZDiZS.3Pos
scoreboard objectives remove PZDiZS.3Dim

# Der Datenspeicher wird geleert.
data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"
data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Laenge"
data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Position"

# Das Etikett zur Auswahl des Stockes wird entfernt.
tag @a[tag=EtiDiZS.3Auswahl] remove EtiDiZS.3Auswahl

# Der Stock wird aus dem Inventar entfernt.
clear @a minecraft:stick[minecraft:custom_data~{EigDiZS.3Alle:true}]

# Falls der Stock auf den Boden geworfen wurde, wird ebenfalls entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigDiZS.3Alle:true}] run kill @s
