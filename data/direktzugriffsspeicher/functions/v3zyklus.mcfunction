
tag @a[nbt={SelectedItem:{tag:{EigDiZS.3Felder:true} } }] add EtiDiZS.3Felder

scoreboard players set @a[tag=EtiDiZS.3Felder,tag=!EtiDiZS.3Nachricht] PZDiZS.3Ausl -99
scoreboard players add @a[tag=EtiDiZS.3Felder,tag=!EtiDiZS.3Nachricht] PZDiZS.3Pos 0
scoreboard players add @a[tag=EtiDiZS.3Felder,tag=!EtiDiZS.3Nachricht] PZDiZS.3Dim 0

execute as @a[tag=EtiDiZS.3Felder] unless entity @s[scores={PZDiZS.3Ausl=0}] run function direktzugriffsspeicher:v3ausloeser

tag @a[tag=EtiDiZS.3Felder,tag=!EtiDiZS.3Nachricht] add EtiDiZS.3Nachricht
tag @a[tag=!EtiDiZS.3Felder,tag=EtiDiZS.3Nachricht] remove EtiDiZS.3Nachricht

tag @a[tag=EtiDiZS.3Felder] remove EtiDiZS.3Felder
