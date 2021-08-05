# Allen Rüstungsständern der 1. Dimension wird der Punktestand für die 2. Dimension um eins erhöht, um für diese die Rüstungsständer später zu spawnen.
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension2Anheben] if score #VarDiZS.p2Dimension2 PZDiZS.p2Felder matches ..63 run scoreboard players add @e[type=minecraft:armor_stand,tag=EtiDiZS.p2FeldDimension1,tag=EtiDiZS.p2Alle,tag=EtiDiZS.p2Dimensionen] PZDiZS.p2Felder 1
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension2Anheben] if score #VarDiZS.p2Dimension2 PZDiZS.p2Felder matches ..63 run scoreboard players add #VarDiZS.p2Dimension2 PZDiZS.p2Felder 1
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension2Anheben] if score #VarDiZS.p2Dimension2 PZDiZS.p2Felder matches ..63 run scoreboard players add #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos 1

execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension2Anheben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.2:\n",{"text":"Feld[","bold":true},{"score":{"name":"@s","objective":"PZDiZS.p2Felder"},"bold":true,"color":"green"},{"text":"].Länge + 1 = neues Feld[","bold":true},{"score":{"name":"@s","objective":"PZDiZS.p2Felder"},"bold":true,"color":"green"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p2Dimension2","objective":"PZDiZS.p2Felder"},"bold":true,"color":"red"},{"text":"]","bold":true} ]

# Die aktuelle Feldanzahl wird ausgegeben.
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension2Ausgeben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.2:\n",{"text":"Feld[","bold":true},{"score":{"name":"#VarDiZS.p2AktuellePositionDimension1","objective":"PZDiZS.p2Pos"},"bold":true,"color":"green"},{"text":"].Länge == ","bold":true},{"score":{"name":"#VarDiZS.p2Dimension2","objective":"PZDiZS.p2Felder"},"bold":true,"color":"red"} ]

# Allen Feldern der 1. Dimension wird der Punktestand für die 2. Dimension um eins erniedrigt, solange der Wert über eins ist.
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension2Verringern] if score #VarDiZS.p2Dimension2 PZDiZS.p2Felder matches 1.. run scoreboard players remove @e[type=minecraft:armor_stand,tag=EtiDiZS.p2FeldDimension1,tag=EtiDiZS.p2Alle,tag=EtiDiZS.p2Dimensionen] PZDiZS.p2Felder 1
execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension2Verringern] if score #VarDiZS.p2Dimension2 PZDiZS.p2Felder matches 1.. run scoreboard players remove #VarDiZS.p2Dimension2 PZDiZS.p2Felder 1

execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension2Verringern] if score #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos > #VarDiZS.p2Dimension2 PZDiZS.p2Felder run scoreboard players remove #VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos 1

execute if entity @s[tag=EtiDiZS.p2FeldAnzahlDimension2Verringern] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.2:\n",{"text":"Feld.Länge - 1 = neues Feld[","bold":true},{"score":{"name":"@s","objective":"PZDiZS.p2Felder"},"bold":true,"color":"green"},{"text":"][","bold":true},{"score":{"name":"#VarDiZS.p2Dimension2","objective":"PZDiZS.p2Felder"},"bold":true,"color":"red"},{"text":"]","bold":true} ]
