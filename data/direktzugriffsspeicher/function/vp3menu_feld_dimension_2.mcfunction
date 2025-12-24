# Allen Rüstungsständern der 1. Dimension wird der Punktestand für die 2. Dimension um eins erhöht, um für diese die Rüstungsständer später zu spawnen.
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension2Anheben] if score VarDiZS.p3Dimension2 PZDiZS.p3Felder matches ..63 run scoreboard players add @e[type=minecraft:armor_stand,tag=EtiDiZS.p3FeldDimension1,tag=EtiDiZS.p3Alle,tag=EtiDiZS.p3Dimensionen] PZDiZS.p3Felder 1
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension2Anheben] if score VarDiZS.p3Dimension2 PZDiZS.p3Felder matches ..63 run scoreboard players add VarDiZS.p3Dimension2 PZDiZS.p3Felder 1
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension2Anheben] if score VarDiZS.p3Dimension2 PZDiZS.p3Felder matches ..63 run scoreboard players add VarDiZS.p3AktuellePositionDimension2 PZDiZS.p3Pos 1

execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension2Anheben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.3:\n",{text:"Feld[",bold:true},{score:{name:"@s",objective:"PZDiZS.p3Felder"},bold:true,color:"green"},{text:"].Länge + 1 = neues Feld[",bold:true},{score:{name:"@s",objective:"PZDiZS.p3Felder"},bold:true,color:"green"},{text:"][",bold:true},{score:{name:"VarDiZS.p3Dimension2",objective:"PZDiZS.p3Felder"},bold:true,color:"red"},{text:"][",bold:true},{score:{name:"VarDiZS.p3Dimension3",objective:"PZDiZS.p3Felder"},bold:true,color:"blue"},{text:"]",bold:true} ]

# Die aktuelle Feldanzahl wird ausgegeben.
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension2Ausgeben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.3:\n",{text:"Feld[",bold:true},{score:{name:"VarDiZS.p3AktuellePositionDimension1",objective:"PZDiZS.p3Pos"},bold:true,color:"green"},{text:"].Länge == ",bold:true},{score:{name:"VarDiZS.p3Dimension2",objective:"PZDiZS.p3Felder"},bold:true,color:"red"} ]

# Allen Feldern der 1. Dimension wird der Punktestand für die 2. Dimension um eins erniedrigt, solange der Wert über eins ist.
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension2Verringern] if score VarDiZS.p3Dimension2 PZDiZS.p3Felder matches 1.. run scoreboard players remove @e[type=minecraft:armor_stand,tag=EtiDiZS.p3FeldDimension1,tag=EtiDiZS.p3Alle,tag=EtiDiZS.p3Dimensionen] PZDiZS.p3Felder 1
execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension2Verringern] if score VarDiZS.p3Dimension2 PZDiZS.p3Felder matches 1.. run scoreboard players remove VarDiZS.p3Dimension2 PZDiZS.p3Felder 1

execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension2Verringern] if score VarDiZS.p3AktuellePositionDimension2 PZDiZS.p3Pos > VarDiZS.p3Dimension2 PZDiZS.p3Felder run scoreboard players remove VarDiZS.p3AktuellePositionDimension2 PZDiZS.p3Pos 1

execute if entity @s[tag=EtiDiZS.p3FeldAnzahlDimension2Verringern] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.3:\n",{text:"Feld[",bold:true},{score:{name:"@s",objective:"PZDiZS.p3Felder"},bold:true,color:"green"},{text:"].Länge - 1 = neues Feld[",bold:true},{score:{name:"@s",objective:"PZDiZS.p3Felder"},bold:true,color:"green"},{text:"][",bold:true},{score:{name:"VarDiZS.p3Dimension2",objective:"PZDiZS.p3Felder"},bold:true,color:"red"},{text:"][",bold:true},{score:{name:"VarDiZS.p3Dimension3",objective:"PZDiZS.p3Felder"},bold:true,color:"blue"},{text:"]",bold:true} ]
