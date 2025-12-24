# Das Feld an der aktuellen Position wird ausgewählt und erhält zur Erkennung ein Etikett.
execute as @e[type=minecraft:armor_stand,tag=EtiDiZS.p3FeldDimension1,tag=EtiDiZS.p3Alle,sort=nearest] if score @s PZDiZS.p3Pos = VarDiZS.p3AktuellePositionDimension1 PZDiZS.p3Pos at @s positioned ~-0.2 ~-0.5 ~-0.2 as @e[dx=64,dy=0.2,dz=0.2,type=minecraft:armor_stand,tag=EtiDiZS.p3FeldDimension2] if score @s PZDiZS.p3Pos = VarDiZS.p3AktuellePositionDimension2 PZDiZS.p3Pos at @s positioned ~-0.2 ~-0.5 ~-0.2 as @e[dx=0.2,dy=0.2,dz=64,type=minecraft:armor_stand,tag=EtiDiZS.p3Inhalt] if score @s PZDiZS.p3Pos = VarDiZS.p3AktuellePositionDimension3 PZDiZS.p3Pos run tag @s add EtiDiZS.p3Auswahl

# Erhöht den Wert des aktuellen Feldes um eins und speichert ihn zusätzlich in eine Variable um ihn in der tellraw-Nachricht nutzen zu können.
execute if entity @s[tag=EtiDiZS.p3WertAnheben] run scoreboard players add @n[type=minecraft:armor_stand,tag=EtiDiZS.p3Auswahl] PZDiZS.p3Wert 1
execute if entity @s[tag=EtiDiZS.p3WertAnheben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.3:\n",{text:"Feld[",bold:true},{score:{name:"VarDiZS.p3AktuellePositionDimension1",objective:"PZDiZS.p3Pos"},bold:true,color:"green"},{text:"][",bold:true},{score:{name:"VarDiZS.p3AktuellePositionDimension2",objective:"PZDiZS.p3Pos"},bold:true,color:"red"},{text:"][",bold:true},{score:{name:"VarDiZS.p3AktuellePositionDimension3",objective:"PZDiZS.p3Pos"},bold:true,color:"blue"},{text:"] + 1 = ",bold:true},{score:{name:"@n[type=minecraft:armor_stand,tag=EtiDiZS.p3Auswahl]",objective:"PZDiZS.p3Wert"},bold:true,color:"dark_purple"} ]

# Gibt den Wert des aktuellen Feldes aus.
execute if entity @s[tag=EtiDiZS.p3WertAusgeben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.3:\n",{text:"Feld[",bold:true},{score:{name:"VarDiZS.p3AktuellePositionDimension1",objective:"PZDiZS.p3Pos"},bold:true,color:"green"},{text:"][",bold:true},{score:{name:"VarDiZS.p3AktuellePositionDimension2",objective:"PZDiZS.p3Pos"},bold:true,color:"red"},{text:"][",bold:true},{score:{name:"VarDiZS.p3AktuellePositionDimension3",objective:"PZDiZS.p3Pos"},bold:true,color:"blue"},{text:"] == ",bold:true},{score:{name:"@n[type=minecraft:armor_stand,tag=EtiDiZS.p3Auswahl]",objective:"PZDiZS.p3Wert"},bold:true,color:"dark_purple"} ]

# Verringert den Wert des aktuellen Feldes.
execute if entity @s[tag=EtiDiZS.p3WertVerringern] run scoreboard players remove @n[type=minecraft:armor_stand,tag=EtiDiZS.p3Auswahl] PZDiZS.p3Wert 1
execute if entity @s[tag=EtiDiZS.p3WertVerringern] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.3:\n",{text:"Feld[",bold:true},{score:{name:"VarDiZS.p3AktuellePositionDimension1",objective:"PZDiZS.p3Pos"},bold:true,color:"green"},{text:"][",bold:true},{score:{name:"VarDiZS.p3AktuellePositionDimension2",objective:"PZDiZS.p3Pos"},bold:true,color:"red"},{text:"][",bold:true},{score:{name:"VarDiZS.p3AktuellePositionDimension3",objective:"PZDiZS.p3Pos"},bold:true,color:"blue"},{text:"] - 1 = ",bold:true},{score:{name:"@n[type=minecraft:armor_stand,tag=EtiDiZS.p3Auswahl]",objective:"PZDiZS.p3Wert"},bold:true,color:"dark_purple"} ]

# Wenn der Wert des Feldes geändert wurde, wird der Name des Feldes aktualisiert.
data modify entity @n[type=minecraft:text_display,tag=EtiDiZS.p3Text] text set value {score:{name:"@n[type=minecraft:armor_stand,tag=EtiDiZS.p3Auswahl]",objective:"PZDiZS.p3Wert"},color:"dark_purple",bold:true}
data modify entity @n[type=minecraft:armor_stand,tag=EtiDiZS.p3Auswahl] CustomName set from entity @n[type=minecraft:text_display,tag=EtiDiZS.p3Text] text

# Das Etikett zur Erkennung wird wieder entfernt.
tag @n[type=minecraft:armor_stand,tag=EtiDiZS.p3Auswahl] remove EtiDiZS.p3Auswahl
