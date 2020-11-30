
tag @a[nbt={SelectedItem:{tag:{EigDiZS.2Felder:true} } }] add EtiDiZS.2Felder

scoreboard players set @a[tag=EtiDiZS.2Felder,tag=!EtiDiZS.2Nachricht] PZDiZS.2Ausl -99
scoreboard players add @a[tag=EtiDiZS.2Felder,tag=!EtiDiZS.2Nachricht] PZDiZS.2Pos 0
scoreboard players add @a[tag=EtiDiZS.2Felder,tag=!EtiDiZS.2Nachricht] PZDiZS.2Dim 0

execute as @a[tag=EtiDiZS.2Felder] unless entity @s[scores={PZDiZS.2Ausl=0}] run function direktzugriffsspeicher:v2ausloeser

tag @a[tag=EtiDiZS.2Felder,tag=!EtiDiZS.2Nachricht] add EtiDiZS.2Nachricht
tag @a[tag=!EtiDiZS.2Felder,tag=EtiDiZS.2Nachricht] remove EtiDiZS.2Nachricht

tag @a[tag=EtiDiZS.2Felder] remove EtiDiZS.2Felder
