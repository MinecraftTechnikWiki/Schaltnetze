# Das Feld an der aktuellen Position wird ausgewählt und erhält zur Erkennung ein Etikett.
execute as @e[type=minecraft:armor_stand,tag=EtiDiZS.p2FeldDimension1] if score @s PZDiZS.p2Pos = VarDiZS.p2AktuellePositionDimension1 PZDiZS.p2Pos at @s align xyz positioned ~-0.2 ~-0.5 ~-0.2 as @e[dx=64,dy=0.4,dz=0.4,type=minecraft:armor_stand,tag=EtiDiZS.p2Inhalt] if score @s PZDiZS.p2Pos = VarDiZS.p2AktuellePositionDimension2 PZDiZS.p2Pos run tag @s add EtiDiZS.p2Auswahl

# Erhöht den Wert des aktuellen Feldes um eins und speichert ihn zusätzlich in eine Variable um ihn in der tellraw-Nachricht nutzen zu können.
execute if entity @s[tag=EtiDiZS.p2WertAnheben] run scoreboard players add @n[type=minecraft:armor_stand,tag=EtiDiZS.p2Auswahl] PZDiZS.p2Wert 1
execute if entity @s[tag=EtiDiZS.p2WertAnheben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.2:\n",{text:"Feld[",bold:true},{score:{name:"VarDiZS.p2AktuellePositionDimension1",objective:"PZDiZS.p2Pos"},bold:true,color:"green"},{text:"][",bold:true},{score:{name:"VarDiZS.p2AktuellePositionDimension2",objective:"PZDiZS.p2Pos"},bold:true,color:"red"},{text:"] + 1 = ",bold:true},{score:{name:"@n[type=minecraft:armor_stand,tag=EtiDiZS.p2Auswahl]",objective:"PZDiZS.p2Wert"},bold:true,color:"dark_purple"} ]

# Gibt den Wert des aktuellen Feldes aus.
execute if entity @s[tag=EtiDiZS.p2WertAusgeben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.2:\n",{text:"Feld[",bold:true},{score:{name:"VarDiZS.p2AktuellePositionDimension1",objective:"PZDiZS.p2Pos"},bold:true,color:"green"},{text:"][",bold:true},{score:{name:"VarDiZS.p2AktuellePositionDimension2",objective:"PZDiZS.p2Pos"},bold:true,color:"red"},{text:"] == ",bold:true},{score:{name:"@n[type=minecraft:armor_stand,tag=EtiDiZS.p2Auswahl]",objective:"PZDiZS.p2Wert"},bold:true,color:"dark_purple"} ]

# Verringert den Wert des aktuellen Feldes.
execute if entity @s[tag=EtiDiZS.p2WertVerringern] run scoreboard players remove @n[type=minecraft:armor_stand,tag=EtiDiZS.p2Auswahl] PZDiZS.p2Wert 1
execute if entity @s[tag=EtiDiZS.p2WertVerringern] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.2:\n",{text:"Feld[",bold:true},{score:{name:"VarDiZS.p2AktuellePositionDimension1",objective:"PZDiZS.p2Pos"},bold:true,color:"green"},{text:"][",bold:true},{score:{name:"VarDiZS.p2AktuellePositionDimension2",objective:"PZDiZS.p2Pos"},bold:true,color:"red"},{text:"] - 1 = ",bold:true},{score:{name:"@n[type=minecraft:armor_stand,tag=EtiDiZS.p2Auswahl]",objective:"PZDiZS.p2Wert"},bold:true,color:"dark_purple"} ]

# Wenn der Wert des Feldes geändert wurde, wird der Name des Feldes aktualisiert.
data modify entity @n[type=minecraft:text_display,tag=EtiDiZS.p2Text] text set value {score:{name:"@n[type=minecraft:armor_stand,tag=EtiDiZS.p2Auswahl]",objective:"PZDiZS.p2Wert"},color:"dark_purple",bold:true}
data modify entity @n[type=minecraft:armor_stand,tag=EtiDiZS.p2Auswahl] CustomName set from entity @n[type=minecraft:text_display,tag=EtiDiZS.p2Text] text

# Das Etikett zur Erkennung wird wieder entfernt.
tag @n[type=minecraft:armor_stand,tag=EtiDiZS.p2Auswahl] remove EtiDiZS.p2Auswahl
