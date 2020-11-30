# Punktestand-Ziele werden erstellt.
scoreboard objectives add PZDiZS.p3Wert dummy ["Direktzugriffsspeicher.erweitert.3: ",{"text":"Feldwert","bold":true}]
scoreboard objectives add PZDiZS.p3Pos dummy ["Direktzugriffsspeicher.erweitert.3: ",{"text":"Feld-Position","bold":true}]
scoreboard objectives add PZDiZS.p3Felder dummy ["Direktzugriffsspeicher.erweitert.3: ",{"text":"Felder eines Feldes","bold":true}]

# Eine Güterlore mit einer grünen Shulkerkiste wird als Startposition für die Felder gespawnt.
summon minecraft:armor_stand ~ ~2 ~ {NoGravity:true,Small:true,Invisible:true,Marker:true,Tags:["EtiDiZS.p3AlleFelder"],Passengers:[{id:"minecraft:chest_minecart",NoGravity:true,Invulnerable:true,CustomDisplayTile:true,DisplayOffset:6,DisplayState:{Name:"minecraft:lime_shulker_box"},CustomName:'{"text":"Optionen"}',Tags:["EtiDiZS.p3Start","EtiDiZS.p3AlleFelder"]},{id:"minecraft:armor_stand",NoGravity:true,Small:true,Invisible:true,Tags:["EtiDiZS.p3AlleFelder"],CustomNameVisible:true,CustomName:'{"text":"Optionen","bold":true}'}]}

# Der Güterlore werden die Punktestandswerte gegeben, damit diese in den Funktionen abgefragt werden können.
scoreboard players set @e[type=minecraft:chest_minecart,tag=EtiDiZS.p3Start] PZDiZS.p3Felder 0
scoreboard players set @e[type=minecraft:chest_minecart,tag=EtiDiZS.p3Start] PZDiZS.p3Wert 0

# Es wird eine Partikelwolke erzeugt, an deren Position ein Schild platziert wird, um den Punktestand der Felder in deren Namen speichern zu können.
summon minecraft:area_effect_cloud ~ ~1 ~ {Duration:-1,Age:-2147483648,WaitTime:-2147483648,Particle:"minecraft:block minecraft:air",Tags:["EtiDiZS.p3AlleFelder","EtiDiZS.p3Schild"]}
execute at @e[type=minecraft:area_effect_cloud,tag=EtiDiZS.p3Schild] run setblock ~ ~ ~ minecraft:oak_sign replace
