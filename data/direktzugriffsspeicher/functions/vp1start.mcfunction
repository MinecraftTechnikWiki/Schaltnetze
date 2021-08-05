# Punkte-Ziele werden erstellt.
scoreboard objectives add PZDiZS.p1Wert dummy ["Direktzugriffsspeicher.erweitert.1: ",{"text":"Feldwert","bold":true}]
scoreboard objectives add PZDiZS.p1Pos dummy ["Direktzugriffsspeicher.erweitert.1: ",{"text":"Feldposition","bold":true}]

# Eine Güterlore (Benutzeroberfläche) mit einer grünen Shulkerkiste wird als Startposition für die Felder gespawnt.
summon minecraft:armor_stand ~ ~2 ~ {NoGravity:true,Small:true,Invisible:true,Marker:true,Tags:["EtiDiZS.p1Alle"],Passengers:[{id:"minecraft:chest_minecart",NoGravity:true,Invulnerable:true,CustomDisplayTile:true,DisplayOffset:6,DisplayState:{Name:"minecraft:lime_shulker_box"},CustomName:'{"text":"Optionen","color":"dark_purple","bold":true}',Tags:["EtiDiZS.p1Alle","EtiDiZS.p1GUI"]},{id:"minecraft:armor_stand",NoGravity:true,Small:true,Invisible:true,Tags:["EtiDiZS.p1Alle"],CustomNameVisible:true,CustomName:'{"text":"Optionen","color":"dark_purple","bold":true}'}]}

# Der Güterlore werden die Punktestandswerte null gegeben, damit diese in den Funktionen abgefragt werden können.
scoreboard players set @e[type=minecraft:chest_minecart,tag=EtiDiZS.p1GUI] PZDiZS.p1Pos 0
scoreboard players set @e[type=minecraft:chest_minecart,tag=EtiDiZS.p1GUI] PZDiZS.p1Wert 0

# Es wird eine Partikelwolke erzeugt, an deren Position ein Schild platziert wird, um den Wert der Felder in deren Anzeige-Namen speichern zu können.
summon minecraft:area_effect_cloud ~ ~1 ~ {Duration:-1,Age:-2147483648,WaitTime:-2147483648,Particle:"minecraft:block minecraft:air",Tags:["EtiDiZS.p1Alle","EtiDiZS.p1Schild"]}
execute at @e[type=minecraft:area_effect_cloud,tag=EtiDiZS.p1Schild] run setblock ~ ~ ~ minecraft:oak_sign[rotation=8] replace
