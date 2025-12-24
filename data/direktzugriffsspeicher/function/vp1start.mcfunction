# Punkte-Ziele werden erstellt.
scoreboard objectives add PZDiZS.p1Wert dummy ["Direktzugriffsspeicher.erweitert.1: ",{text:"Feldwert",bold:true}]
scoreboard objectives add PZDiZS.p1Pos dummy ["Direktzugriffsspeicher.erweitert.1: ",{text:"Feldposition",bold:true}]

# Eine Güterlore (Benutzeroberfläche) mit einer grünen Shulker-Kiste wird als Startposition für die Felder gespawnt.
summon minecraft:armor_stand ~ ~2 ~ {NoGravity:true,Small:true,Invisible:true,Marker:true,Tags:["EtiDiZS.p1Alle"],Passengers:[{id:"minecraft:chest_minecart",NoGravity:true,Invulnerable:true,DisplayOffset:6,DisplayState:{Name:"minecraft:lime_shulker_box"},CustomName:{text:"Optionen",color:"dark_purple",bold:true},Tags:["EtiDiZS.p1Alle","EtiDiZS.p1GUI"]},{id:"minecraft:text_display",text:"",Tags:["EtiDiZS.p1Alle","EtiDiZS.p1Text"]}]}

# Der Güterlore werden die Punktestandswerte null gegeben, damit diese in den Funktionen abgefragt werden können.
scoreboard players set @e[type=minecraft:chest_minecart,tag=EtiDiZS.p1GUI] PZDiZS.p1Pos 0
scoreboard players set @e[type=minecraft:chest_minecart,tag=EtiDiZS.p1GUI] PZDiZS.p1Wert 0
