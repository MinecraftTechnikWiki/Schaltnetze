
tag @a[distance=..25,nbt={SelectedItem:{tag:{EigDiZS.1Felder:true} } }] add EtiDiZS.1Felder

scoreboard players set @a[tag=EtiDiZS.1Felder,tag=!EtiDiZS.1Nachricht] PZDiZS.1Ausl -99
scoreboard players add @a[tag=EtiDiZS.1Felder,tag=!EtiDiZS.1Nachricht] PZDiZS.1Pos 0

execute as @a[tag=EtiDiZS.1Felder] unless entity @s[scores={PZDiZS.1Ausl=0}] run function direktzugriffsspeicher:v1ausloeser

tag @a[tag=EtiDiZS.1Felder,tag=!EtiDiZS.1Nachricht] add EtiDiZS.1Nachricht
tag @a[tag=!EtiDiZS.1Felder,tag=EtiDiZS.1Nachricht] remove EtiDiZS.1Nachricht

tag @a[tag=EtiDiZS.1Felder] remove EtiDiZS.1Felder
