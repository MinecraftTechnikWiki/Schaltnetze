# Wenn der Spieler Gegenstände im Inventar hat, die vom Menü der Güterlore stammen, werden sie entfernt und der Spieler erhält den Wert eins dafür. Falls der Spieler stattdessen den Gegenstand mit der Taste Q aus der Güterlore herausbefördert hat, wird der gedroppte Gegenstand gelöscht und der Spieler erhält dafür den Wert eins. Falls er durch die Zyklus-Funktion den Positions-Wert eins besitzt, so wird dieser auf null gesetzt und der andere Wert wird dadurch auf eins gesetzt.
execute as @a[distance=..5] store result score @s PZDiZS.p3Wert run clear @s *[minecraft:custom_data~{EigDiZS.p3Alle:true}]
execute as @a[distance=..5,scores={PZDiZS.p3Wert=0}] store success score @s PZDiZS.p3Wert run kill @e[distance=..5,type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{EigDiZS.p3Alle:true} } } }]
execute as @a[distance=..5,scores={PZDiZS.p3Wert=0,PZDiZS.p3Pos=1}] store success score @s PZDiZS.p3Wert run scoreboard players set @s PZDiZS.p3Pos 0

# Wenn der Gegenstand für das Neuerzeugen aller Felder angeklickt wurde, wird die Felder-Erzeugen-Funktion geladen.
execute if entity @p[distance=..5,scores={PZDiZS.p3Wert=1}] if entity @s[nbt=!{Items:[{Slot:10b,count:1}]}] run function direktzugriffsspeicher:vp3menu_felder_erzeugen

# Wenn einer der Gegenstände für die Feldanzahl angeklickt wurde, so erhält die Güterlore ein Etikett, wodurch die Feldanzahl-Option-Funktion geladen wird.
tag @s[nbt=!{Items:[{Slot:2b,count:1}]}] add EtiDiZS.p3FeldAnzahlDimension1Anheben
tag @s[nbt=!{Items:[{Slot:11b,count:1}]}] add EtiDiZS.p3FeldAnzahlDimension1Ausgeben
tag @s[nbt=!{Items:[{Slot:20b,count:1}]}] add EtiDiZS.p3FeldAnzahlDimension1Verringern
execute if entity @p[distance=..5,scores={PZDiZS.p3Wert=1}] unless entity @s[tag=!EtiDiZS.p3FeldAnzahlDimension1Anheben,tag=!EtiDiZS.p3FeldAnzahlDimension1Ausgeben,tag=!EtiDiZS.p3FeldAnzahlDimension1Verringern] run function direktzugriffsspeicher:vp3menu_feld_dimension_1

# Wenn einer der Gegenstände für die Feldanzahl angeklickt wurde, so erhält die Güterlore ein Etikett, wodurch die Feldanzahl-Option-Funktion geladen wird.
tag @s[nbt=!{Items:[{Slot:3b,count:1}]}] add EtiDiZS.p3FeldAnzahlDimension2Anheben
tag @s[nbt=!{Items:[{Slot:12b,count:1}]}] add EtiDiZS.p3FeldAnzahlDimension2Ausgeben
tag @s[nbt=!{Items:[{Slot:21b,count:1}]}] add EtiDiZS.p3FeldAnzahlDimension2Verringern
execute if entity @p[distance=..5,scores={PZDiZS.p3Wert=1}] unless entity @s[tag=!EtiDiZS.p3FeldAnzahlDimension2Anheben,tag=!EtiDiZS.p3FeldAnzahlDimension2Ausgeben,tag=!EtiDiZS.p3FeldAnzahlDimension2Verringern] run function direktzugriffsspeicher:vp3menu_feld_dimension_2

# Wenn einer der Gegenstände für die Feldanzahl angeklickt wurde, so erhält die Güterlore ein Etikett, wodurch die Feldanzahl-Option-Funktion geladen wird.
tag @s[nbt=!{Items:[{Slot:4b,count:1}]}] add EtiDiZS.p3FeldAnzahlDimension3Anheben
tag @s[nbt=!{Items:[{Slot:13b,count:1}]}] add EtiDiZS.p3FeldAnzahlDimension3Ausgeben
tag @s[nbt=!{Items:[{Slot:22b,count:1}]}] add EtiDiZS.p3FeldAnzahlDimension3Verringern
execute if entity @p[distance=..5,scores={PZDiZS.p3Wert=1}] unless entity @s[tag=!EtiDiZS.p3FeldAnzahlDimension3Anheben,tag=!EtiDiZS.p3FeldAnzahlDimension3Ausgeben,tag=!EtiDiZS.p3FeldAnzahlDimension3Verringern] run function direktzugriffsspeicher:vp3menu_feld_dimension_3

# Wenn einer der Gegenstände für die Position angeklickt wurde, so erhält die Güterlore ein Etikett, wodurch die Position-Option-Funktion geladen wird.
tag @s[nbt=!{Items:[{Slot:5b,count:1}]}] add EtiDiZS.p3PositionAufsteigen
tag @s[nbt=!{Items:[{Slot:14b,count:1}]}] add EtiDiZS.p3PositionAusgeben
tag @s[nbt=!{Items:[{Slot:23b,count:1}]}] add EtiDiZS.p3PositionAbsteigen
execute if entity @p[distance=..5,scores={PZDiZS.p3Wert=1}] unless entity @s[tag=!EtiDiZS.p3PositionAufsteigen,tag=!EtiDiZS.p3PositionAusgeben,tag=!EtiDiZS.p3PositionAbsteigen] run function direktzugriffsspeicher:vp3menu_position

# Wenn einer der Gegenstände für die Wertangabe angeklickt wurde, so erhält die Güterlore ein Etikett, wodurch die Wert-Option-Funktion geladen wird.
tag @s[nbt=!{Items:[{Slot:6b,count:1}]}] add EtiDiZS.p3WertAnheben
tag @s[nbt=!{Items:[{Slot:15b,count:1}]}] add EtiDiZS.p3WertAusgeben
tag @s[nbt=!{Items:[{Slot:24b,count:1}]}] add EtiDiZS.p3WertVerringern
execute if entity @p[distance=..5,scores={PZDiZS.p3Wert=1}] unless entity @s[tag=!EtiDiZS.p3WertAnheben,tag=!EtiDiZS.p3WertAusgeben,tag=!EtiDiZS.p3WertVerringern] run function direktzugriffsspeicher:vp3menu_wert

# Wenn der Gegenstand für das Ausgeben aller Werte der Felder angeklickt wurde, wird die Werte-Funktion geladen.
execute if entity @p[distance=..5,scores={PZDiZS.p3Wert=1}] if entity @s[scores={PZDiZS.p3Felder=1..},nbt=!{Items:[{Slot:16b,count:1}]}] run function direktzugriffsspeicher:vp3menu_werte

# Die Güterlore wird dann vom Menü her mit all ihren Gegenständen wieder zurückgesetzt und sie bekommt alle Etiketten gelöscht, in dem die Etikette neu gesetzt werden.
data merge entity @s {Tags:["EtiDiZS.p3Alle","EtiDiZS.p3GUI"],Items:[{Slot:2b,id:"minecraft:lime_concrete_powder",count:1,components:{"minecraft:custom_data":{EigDiZS.p3Alle:true},"minecraft:custom_name":'{"text":"Anzahl erhöhen (1. D)","color":"green","bold":true}'} },{Slot:3b,id:"minecraft:lime_concrete_powder",count:1,components:{"minecraft:custom_data":{EigDiZS.p3Alle:true},"minecraft:custom_name":'{"text":"Anzahl erhöhen (2. D)","color":"green","bold":true}'} },{Slot:4b,id:"minecraft:lime_concrete_powder",count:1,components:{"minecraft:custom_data":{EigDiZS.p3Alle:true},"minecraft:custom_name":'{"text":"Anzahl erhöhen (3. D)","color":"green","bold":true}'} },{Slot:5b,id:"minecraft:lime_concrete_powder",count:1,components:{"minecraft:custom_data":{EigDiZS.p3Alle:true},"minecraft:custom_name":'{"text":"Zur höheren Position","color":"green","bold":true}'} },{Slot:6b,id:"minecraft:lime_concrete_powder",count:1,components:{"minecraft:custom_data":{EigDiZS.p3Alle:true},"minecraft:custom_name":'{"text":"Wert erhöhen","color":"green","bold":true}'} },{Slot:10b,id:"minecraft:lime_shulker_box",count:1,components:{"minecraft:custom_data":{EigDiZS.p3Alle:true},"minecraft:custom_name":'{"text":"Felder löschen und neu erzeugen","color":"dark_purple","bold":true}'} },{Slot:11b,id:"minecraft:red_shulker_box",count:1,components:{"minecraft:custom_data":{EigDiZS.p3Alle:true},"minecraft:custom_name":'{"text":"Aktuelle Feldanzahl ausgeben (1. D)","color":"gold","bold":true}'} },{Slot:12b,id:"minecraft:blue_shulker_box",count:1,components:{"minecraft:custom_data":{EigDiZS.p3Alle:true},"minecraft:custom_name":'{"text":"Aktuelle Feldanzahl ausgeben (2. D)","color":"gold","bold":true}'} },{Slot:13b,id:"minecraft:chest",count:1,components:{"minecraft:custom_data":{EigDiZS.p3Alle:true},"minecraft:custom_name":'{"text":"Aktuelle Feldanzahl ausgeben (3. D)","color":"gold","bold":true}'} },{Slot:14b,id:"minecraft:daylight_detector",count:1,components:{"minecraft:custom_data":{EigDiZS.p3Alle:true},"minecraft:custom_name":'{"text":"Aktuelle Position ausgeben","color":"gold","bold":true}'} },{Slot:15b,id:"minecraft:book",count:1,components:{"minecraft:custom_data":{EigDiZS.p3Alle:true},"minecraft:custom_name":'{"text":"Aktuellen Wert ausgeben","color":"gold","bold":true}'} },{Slot:16b,id:"minecraft:bookshelf",count:1,components:{"minecraft:custom_data":{EigDiZS.p3Alle:true},"minecraft:custom_name":'{"text":"Werte aller Felder ausgeben","color":"dark_purple","bold":true}'} },{Slot:20b,id:"minecraft:red_concrete_powder",count:1,components:{"minecraft:custom_data":{EigDiZS.p3Alle:true},"minecraft:custom_name":'{"text":"Anzahl verringern (1. D)","color":"red","bold":true}'} },{Slot:21b,id:"minecraft:red_concrete_powder",count:1,components:{"minecraft:custom_data":{EigDiZS.p3Alle:true},"minecraft:custom_name":'{"text":"Anzahl verringern (2. D)","color":"red","bold":true}'} },{Slot:22b,id:"minecraft:red_concrete_powder",count:1,components:{"minecraft:custom_data":{EigDiZS.p3Alle:true},"minecraft:custom_name":'{"text":"Anzahl verringern (3. D)","color":"red","bold":true}'} },{Slot:23b,id:"minecraft:red_concrete_powder",count:1,components:{"minecraft:custom_data":{EigDiZS.p3Alle:true},"minecraft:custom_name":'{"text":"Zur niedrigeren Position","color":"red","bold":true}'} },{Slot:24b,id:"minecraft:red_concrete_powder",count:1,components:{"minecraft:custom_data":{EigDiZS.p3Alle:true},"minecraft:custom_name":'{"text":"Wert verringern","color":"red","bold":true}'} } ]}
