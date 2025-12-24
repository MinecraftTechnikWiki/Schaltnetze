# Das Feld an der aktuellen Position wird ausgewählt und erhält zur Erkennung ein Etikett.
execute as @e[type=minecraft:armor_stand,tag=EtiDiZS.p1Inhalt] if score @s PZDiZS.p1Pos = VarDiZS.p1AktuellePosition PZDiZS.p1Pos run tag @s add EtiDiZS.p1Auswahl

# Erhöht den Wert des aktuellen Feldes um eins.
execute if entity @s[tag=EtiDiZS.p1WertAnheben] run scoreboard players add @n[type=minecraft:armor_stand,tag=EtiDiZS.p1Auswahl] PZDiZS.p1Wert 1
execute if entity @s[tag=EtiDiZS.p1WertAnheben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.1:\n",{text:"Feld[",bold:true},{score:{name:"VarDiZS.p1AktuellePosition",objective:"PZDiZS.p1Pos"},bold:true,color:"green"},{text:"] + 1 = ",bold:true},{score:{name:"@n[type=minecraft:armor_stand,tag=EtiDiZS.p1Auswahl]",objective:"PZDiZS.p1Wert"},bold:true,color:"dark_purple"} ]

# Gibt den Wert des aktuellen Feldes aus.
execute if entity @s[tag=EtiDiZS.p1WertAusgeben] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.1:\n",{text:"Feld[",bold:true},{score:{name:"VarDiZS.p1AktuellePosition",objective:"PZDiZS.p1Pos"},bold:true,color:"green"},{text:"] == ",bold:true},{score:{name:"@n[type=minecraft:armor_stand,tag=EtiDiZS.p1Auswahl]",objective:"PZDiZS.p1Wert"},bold:true,color:"dark_purple"} ]

# Verringert den Wert des aktuellen Feldes.
execute if entity @s[tag=EtiDiZS.p1WertVerringern] run scoreboard players remove @n[type=minecraft:armor_stand,tag=EtiDiZS.p1Auswahl] PZDiZS.p1Wert 1
execute if entity @s[tag=EtiDiZS.p1WertVerringern] run tellraw @a[distance=..25] ["Direktzugriffsspeicher.erweitert.1:\n",{text:"Feld[",bold:true},{score:{name:"VarDiZS.p1AktuellePosition",objective:"PZDiZS.p1Pos"},bold:true,color:"green"},{text:"] - 1 = ",bold:true},{score:{name:"@n[type=minecraft:armor_stand,tag=EtiDiZS.p1Auswahl]",objective:"PZDiZS.p1Wert"},bold:true,color:"dark_purple"} ]

# Wenn der Wert des Feldes geändert wurde, wird der Text des Textdarsteller für das Feld aktualisiert.
data modify entity @n[type=minecraft:text_display,tag=EtiDiZS.p1Text] text set value {score:{name:"@n[type=minecraft:armor_stand,tag=EtiDiZS.p1Auswahl]",objective:"PZDiZS.p1Wert"},color:"dark_purple",bold:true}
data modify entity @n[type=minecraft:armor_stand,tag=EtiDiZS.p1Auswahl] CustomName set from entity @n[type=minecraft:text_display,tag=EtiDiZS.p1Text] text

# Das Etikett zur Erkennung wird wieder entfernt.
tag @n[type=minecraft:armor_stand,tag=EtiDiZS.p1Auswahl] remove EtiDiZS.p1Auswahl
