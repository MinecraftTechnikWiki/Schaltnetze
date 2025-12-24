# Punkte-Ziele werden erstellt.
scoreboard objectives add PZDiZS.p3Wert dummy ["Direktzugriffsspeicher.erweitert.3: ",{text:"Feldwert",bold:true}]
scoreboard objectives add PZDiZS.p3Pos dummy ["Direktzugriffsspeicher.erweitert.3: ",{text:"Feld-Position",bold:true}]
scoreboard objectives add PZDiZS.p3Felder dummy ["Direktzugriffsspeicher.erweitert.3: ",{text:"Felder eines Feldes",bold:true}]

# Eine Güterlore mit einer grünen Shulker-Kiste wird als Startposition für die Felder gespawnt.
summon minecraft:armor_stand ~ ~2 ~ {NoGravity:true,Small:true,Invisible:true,Marker:true,Tags:["EtiDiZS.p3Alle"],Passengers:[{id:"minecraft:chest_minecart",NoGravity:true,Invulnerable:true,DisplayOffset:6,DisplayState:{Name:"minecraft:lime_shulker_box"},CustomName:{text:"Optionen",color:"dark_purple",bold:true},Tags:["EtiDiZS.p3Alle","EtiDiZS.p3GUI"]},{id:"minecraft:text_display",text:"",Tags:["EtiDiZS.p3Alle","EtiDiZS.p3Text"]}]}

# Der Güterlore werden die Punktestandswerte gegeben, damit diese in den Funktionen abgefragt werden können.
scoreboard players set @e[type=minecraft:chest_minecart,tag=EtiDiZS.p3GUI] PZDiZS.p3Felder 0
scoreboard players set @e[type=minecraft:chest_minecart,tag=EtiDiZS.p3GUI] PZDiZS.p3Wert 0
