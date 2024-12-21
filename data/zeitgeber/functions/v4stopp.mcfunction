# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZZeitG.4Wert

# Die Bossleiste wird entfernt.
bossbar remove zeitgeber:v4zaehler

























scoreboard objectives add PZZeitG.1Wert trigger ["Zeitgeber.1: ",{"text":"Wert der Variablen","bold":true}]
scoreboard players set VarZeitG.1Variable PZZeitG.1Wert 1

execute if entity @p[distance=..15,scores={PZZeitG.1Wert=1}] run scoreboard players set VarZeitG.1Variable PZZeitG.1Wert 0
execute if entity @p[distance=..15,scores={PZZeitG.1Wert=2}] run scoreboard players add VarZeitG.1Variable PZZeitG.1Wert 1
execute if entity @p[distance=..15,scores={PZZeitG.1Wert=3}] run scoreboard players operation VarZeitG.1Zaehlen PZZeitG.1Wert = VarZeitG.1Variable PZZeitG.1Wert

execute if score VarZeitG.1Zaehlen PZZeitG.1Wert matches 0.. run scoreboard players add VarZeitG.1Tick PZZeitG.1Wert 1
execute if score VarZeitG.1Zaehlen PZZeitG.1Wert matches 0.. if score VarZeitG.1Tick PZZeitG.1Wert matches 20.. run title @a[distance=..15] actionbar ["",{"text":"runterzaehlen(var,20) == ","color":"gray","bold":true},{"score":{"name":"VarZeitG.1Zaehlen","objective":"PZZeitG.1Wert"},"color":"dark_purple","bold":true}]
execute if score VarZeitG.1Zaehlen PZZeitG.1Wert matches 0.. if score VarZeitG.1Tick PZZeitG.1Wert matches 20.. run scoreboard players remove VarZeitG.1Zaehlen PZZeitG.1Wert 1
execute if score VarZeitG.1Zaehlen PZZeitG.1Wert matches 0.. if score VarZeitG.1Tick PZZeitG.1Wert matches 20.. run scoreboard players set VarZeitG.1Tick PZZeitG.1Wert 0

execute if score VarZeitG.1Variable PZZeitG.1Wert matches 0.. as @a[distance=..15] unless entity @s[scores={PZZeitG.1Wert=0}] run tellraw @a[distance=..15] ["Zeitgeber.1:\n",{"text":"var = ","bold":true},{"text":"1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable = 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.1Wert set 1"} },"\n",{"text":"var = ","bold":true},{"text":"var + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.1Wert set 2"} },"\n",{"text":"var == ","bold":true},{"score":{"name":"VarZeitG.1Variable","objective":"PZZeitG.1Wert"},"color":"dark_purple","bold":true},"\n",{"text":"runterzaehlen(var,20)","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für das Runterzählen"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.1Wert set 3"} } ]
execute as @a[distance=..15] unless entity @s[scores={PZZeitG.1Wert=0}] run scoreboard players enable @s PZZeitG.1Wert
execute as @a[distance=..15] unless entity @s[scores={PZZeitG.1Wert=0}] run scoreboard players set @s PZZeitG.1Wert 0

scoreboard objectives remove PZZeitG.1Wert




scoreboard objectives add PZZeitG.2Wert trigger ["Zeitgeber.2: ",{"text":"Wert der Variablen","bold":true}]
scoreboard players set VarZeitG.2Variable PZZeitG.2Wert 1

execute if entity @p[distance=..15,scores={PZZeitG.2Wert=1}] run scoreboard players set VarZeitG.2Variable PZZeitG.2Wert 0
execute if entity @p[distance=..15,scores={PZZeitG.2Wert=2}] store result score VarZeitG.2Zaehlen PZZeitG.2Wert run scoreboard players add VarZeitG.2Variable PZZeitG.2Wert 1
execute if entity @p[distance=..15,scores={PZZeitG.2Wert=3}] run scoreboard players set VarZeitG.2Zaehlen PZZeitG.2Wert 0

execute if score VarZeitG.2Zaehlen PZZeitG.2Wert <= VarZeitG.2Variable PZZeitG.2Wert run scoreboard players add VarZeitG.2Tick PZZeitG.2Wert 1

execute if score VarZeitG.2Zaehlen PZZeitG.2Wert <= VarZeitG.2Variable PZZeitG.2Wert if score VarZeitG.2Tick PZZeitG.2Wert matches 20.. run title @a[distance=..15,scores={PZZeitG.2Wert=0}] actionbar ["",{"text":"hochzaehlen(var,20) == ","color":"gray","bold":true},{"score":{"name":"VarZeitG.2Zaehlen","objective":"PZZeitG.2Wert"},"color":"dark_purple","bold":true}]

execute if score VarZeitG.2Zaehlen PZZeitG.2Wert <= VarZeitG.2Variable PZZeitG.2Wert if score VarZeitG.2Tick PZZeitG.2Wert matches 20.. run scoreboard players add VarZeitG.2Zaehlen PZZeitG.2Wert 1
execute if score VarZeitG.2Zaehlen PZZeitG.2Wert <= VarZeitG.2Variable PZZeitG.2Wert if score VarZeitG.2Tick PZZeitG.2Wert matches 20.. run scoreboard players set VarZeitG.2Tick PZZeitG.2Wert 0

execute if score VarZeitG.2Variable PZZeitG.2Wert matches 1.. as @a[distance=..15] unless entity @s[scores={PZZeitG.2Wert=0}] run tellraw @a[distance=..15] ["Zeitgeber.2:\n",{"text":"var = ","bold":true},{"text":"1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable = 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.2Wert set 1"} },"\n",{"text":"var = ","bold":true},{"text":"var + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.2Wert set 2"} },"\n",{"text":"var == ","bold":true},{"score":{"name":"VarZeitG.2Variable","objective":"PZZeitG.2Wert"},"color":"dark_purple","bold":true},"\n",{"text":"hochzaehlen(var)","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für das Hochzählen"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.2Wert set 3"} } ]
execute as @a[distance=..15] unless entity @s[scores={PZZeitG.2Wert=0}] run scoreboard players enable @s PZZeitG.2Wert
execute as @a[distance=..15] unless entity @s[scores={PZZeitG.2Wert=0}] run scoreboard players set @s PZZeitG.2Wert 0

scoreboard objectives remove PZZeitG.2Wert






scoreboard objectives add PZZeitG.2Wert trigger ["Zeitgeber.2: ",{"text":"Wert der Variablen","bold":true}]
#execute store result score VarZeitG.2Zaehlen PZZeitG.2Wert run
scoreboard players set VarZeitG.2Variable PZZeitG.2Wert 1
#summon minecraft:marker ~ ~1 ~ {CustomName:'{"text":"wahr","color":"green","bold":true}',Tags:["EtiZeitG.2Alle","EtiZeitG.2Bool"]}

execute if entity @p[distance=..15,scores={PZZeitG.2Wert=1}] run scoreboard players set VarZeitG.2Variable PZZeitG.2Wert 0
execute if entity @p[distance=..15,scores={PZZeitG.2Wert=2}] store result score VarZeitG.2Zaehlen PZZeitG.2Wert run scoreboard players add VarZeitG.2Variable PZZeitG.2Wert 1
execute if entity @p[distance=..15,scores={PZZeitG.2Wert=3}] run scoreboard players set VarZeitG.2Zaehlen PZZeitG.2Wert 0
execute if score VarZeitG.2Zaehlen PZZeitG.2Wert <= VarZeitG.2Variable PZZeitG.2Wert run title @a[distance=..15,scores={PZZeitG.2Wert=0}] actionbar ["",{"text":"hochzaehlen(var) == ","color":"gray","bold":true},{"score":{"name":"VarZeitG.2Zaehlen","objective":"PZZeitG.2Wert"},"color":"dark_purple","bold":true}]
execute if score VarZeitG.2Zaehlen PZZeitG.2Wert <= VarZeitG.2Variable PZZeitG.2Wert run scoreboard players add VarZeitG.2Zaehlen PZZeitG.2Wert 1

execute if score VarZeitG.2Variable PZZeitG.2Wert matches 1.. as @a[distance=..15] unless entity @s[scores={PZZeitG.2Wert=0}] run tellraw @a[distance=..15] ["Zeitgeber.2:\n",{"text":"var = ","bold":true},{"text":"1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable = 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.2Wert set 1"} },"\n",{"text":"var = ","bold":true},{"text":"var + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.2Wert set 2"} },"\n",{"text":"var == ","bold":true},{"score":{"name":"VarZeitG.2Variable","objective":"PZZeitG.2Wert"},"color":"dark_purple","bold":true},"\n",{"text":"hochzaehlen(var)","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für das Hochzählen"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.2Wert set 3"} } ]
execute as @a[distance=..15] unless entity @s[scores={PZZeitG.2Wert=0}] run scoreboard players enable @s PZZeitG.2Wert
execute as @a[distance=..15] unless entity @s[scores={PZZeitG.2Wert=0}] run scoreboard players set @s PZZeitG.2Wert 0

scoreboard objectives remove PZZeitG.2Wert
















scoreboard objectives add PZZaehl.3Wert trigger ["Zähler.3: ",{"text":"Wert der Variablen","bold":true}]
execute store success score VarZaehl.3Schritt PZZaehl.3Wert run scoreboard players set VarZaehl.3Variable PZZaehl.3Wert 0

execute if entity @p[distance=..15,scores={PZZaehl.3Wert=1}] run scoreboard players set VarZaehl.3Schritt PZZaehl.3Wert 1
execute if entity @p[distance=..15,scores={PZZaehl.3Wert=2}] run scoreboard players add VarZaehl.3Schritt PZZaehl.3Wert 1
execute if entity @p[distance=..15,scores={PZZaehl.3Wert=2..3}] run scoreboard players set VarZaehl.3Variable PZZaehl.3Wert 0
execute if entity @p[distance=..15,scores={PZZaehl.3Wert=4}] run scoreboard players operation VarZaehl.3Variable PZZaehl.3Wert += VarZaehl.3Schritt PZZaehl.3Wert
execute if score VarZaehl.3Variable PZZaehl.3Wert matches 0.. as @a[distance=..15] unless entity @s[scores={PZZaehl.3Wert=0}] run tellraw @a[distance=..15] ["Zähler.3:\n",{"text":"var = ","bold":true},{"text":"0","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable = 0"} },"clickEvent":{"action":"run_command","value":"/trigger PZZaehl.3Wert set 3"} },"\n",{"text":"var = ","bold":true},{"text":"var + schritt","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable + Schritt"} },"clickEvent":{"action":"run_command","value":"/trigger PZZaehl.3Wert set 4"} },"\n",{"text":"var == ","bold":true},{"score":{"name":"VarZaehl.3Variable","objective":"PZZaehl.3Wert"},"color":"dark_purple","bold":true},"\n",{"text":"schritt = ","bold":true},{"text":"1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Schritt = 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZaehl.3Wert set 1"} },"\n",{"text":"schritt = ","bold":true},{"text":"schritt + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Schritt + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZaehl.3Wert set 2"} },"\n",{"text":"schritt == ","bold":true},{"score":{"name":"VarZaehl.3Schritt","objective":"PZZaehl.3Wert"},"color":"dark_purple","bold":true} ]
execute as @a[distance=..15] unless entity @s[scores={PZZaehl.3Wert=0}] run scoreboard players enable @s PZZaehl.3Wert
execute as @a[distance=..15] unless entity @s[scores={PZZaehl.3Wert=0}] run scoreboard players set @s PZZaehl.3Wert 0

scoreboard objectives remove PZZaehl.3Wert




scoreboard objectives add PZZeitG.4Wert trigger ["Zähler.4: ",{"text":"Wert der Variablen","bold":true}]
execute store success score VarZeitG.4Grenze PZZeitG.4Wert run scoreboard players set VarZeitG.4Variable PZZeitG.4Wert 0
summon minecraft:marker ~ ~1 ~ {CustomName:'{"text":"wahr","color":"green","bold":true}',Tags:["EtiZeitG.4Alle","EtiZeitG.4Bool"]}

execute if entity @p[distance=..15,scores={PZZeitG.4Wert=1..2}] run scoreboard players set VarZeitG.4Variable PZZeitG.4Wert 0
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=3}] if score VarZeitG.4Variable PZZeitG.4Wert < VarZeitG.4Grenze PZZeitG.4Wert run scoreboard players add VarZeitG.4Variable PZZeitG.4Wert 1
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=1..3}] store success score @e[type=minecraft:marker,tag=EtiZeitG.4Bool,sort=nearest,limit=1] PZZeitG.4Wert if score VarZeitG.4Variable PZZeitG.4Wert < VarZeitG.4Grenze PZZeitG.4Wert
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=1..3}] run data merge entity @e[type=minecraft:marker,tag=EtiZeitG.4Bool,scores={PZZeitG.4Wert=0},sort=nearest,limit=1] {CustomName:'{"text":"falsch","color":"red","bold":true}'}
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=1..3}] run data merge entity @e[type=minecraft:marker,tag=EtiZeitG.4Bool,scores={PZZeitG.4Wert=1},sort=nearest,limit=1] {CustomName:'{"text":"wahr","color":"green","bold":true}'}
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=2}] run scoreboard players add VarZeitG.4Grenze PZZeitG.4Wert 1
execute if score VarZeitG.4Variable PZZeitG.4Wert matches 0.. as @a[distance=..15] unless entity @s[scores={PZZeitG.4Wert=0}] run tellraw @a[distance=..15] ["Zähler.4:\n",{"text":"var = ","bold":true},{"text":"0","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable = 0"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 1"} },"\n",{"text":"var = ","bold":true},{"text":"var + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 3"} },"\n",{"text":"var == ","bold":true},{"score":{"name":"VarZeitG.4Variable","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true},"\n",{"text":"grenze = ","bold":true},{"text":"grenze + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Grenze + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 2"} },"\n",{"text":"grenze == ","bold":true},{"score":{"name":"VarZeitG.4Grenze","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true},"\n",{"text":"var < grenze == ","bold":true},{"entity":"@e[type=minecraft:marker,tag=EtiZeitG.4Bool,sort=nearest,limit=1]","nbt":"CustomName","interpret":true} ]
execute as @a[distance=..15] unless entity @s[scores={PZZeitG.4Wert=0}] run scoreboard players enable @s PZZeitG.4Wert
execute as @a[distance=..15] unless entity @s[scores={PZZeitG.4Wert=0}] run scoreboard players set @s PZZeitG.4Wert 0

scoreboard objectives remove PZZeitG.4Wert
kill @e[type=minecraft:marker,tag=EtiZeitG.4Alle]







scoreboard objectives add PZZaehl.3Wert trigger ["Zähler.3: ",{"text":"Wert der Variablen","bold":true}]
execute store success score VarZaehl.3Grenze PZZaehl.3Wert run scoreboard players set VarZaehl.3Variable PZZaehl.3Wert 0
summon minecraft:marker ~ ~1 ~ {CustomName:'{"text":"wahr","color":"green","bold":true}',Tags:["EtiZaehl.3Alle","EtiZaehl.3Bool"]}


execute if entity @p[distance=..15,scores={PZZaehl.3Wert=1..2}] run scoreboard players set VarZaehl.3Variable PZZaehl.3Wert 0
execute if entity @p[distance=..15,scores={PZZaehl.3Wert=3}] if score VarZaehl.3Variable PZZaehl.3Wert < VarZaehl.3Grenze PZZaehl.3Wert run scoreboard players add VarZaehl.3Variable PZZaehl.3Wert 1
execute if entity @p[distance=..15,scores={PZZaehl.3Wert=1..3}] store success score @e[type=minecraft:marker,tag=EtiZaehl.3Bool,sort=nearest,limit=1] PZZaehl.3Wert if score VarZaehl.3Variable PZZaehl.3Wert < VarZaehl.3Grenze PZZaehl.3Wert
execute if entity @p[distance=..15,scores={PZZaehl.3Wert=1..3}] run data merge entity @e[type=minecraft:marker,tag=EtiZaehl.3Bool,scores={PZZaehl.3Wert=0},sort=nearest,limit=1] {CustomName:'{"text":"falsch","color":"red","bold":true}'}
execute if entity @p[distance=..15,scores={PZZaehl.3Wert=1..3}] run data merge entity @e[type=minecraft:marker,tag=EtiZaehl.3Bool,scores={PZZaehl.3Wert=1},sort=nearest,limit=1] {CustomName:'{"text":"wahr","color":"green","bold":true}'}

execute if entity @p[distance=..15,scores={PZZaehl.3Wert=2}] run scoreboard players add VarZaehl.3Grenze PZZaehl.3Wert 1


execute if score VarZaehl.3Variable PZZaehl.3Wert matches 0.. as @a[distance=..15] unless entity @s[scores={PZZaehl.3Wert=0}] run tellraw @a[distance=..15] ["Zähler.3:\n",{"text":"var = ","bold":true},{"text":"0","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable = 0"} },"clickEvent":{"action":"run_command","value":"/trigger PZZaehl.3Wert set 1"} },"\n",{"text":"var = ","bold":true},{"text":"var + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZaehl.3Wert set 3"} },"\n",{"text":"var == ","bold":true},{"score":{"name":"VarZaehl.3Variable","objective":"PZZaehl.3Wert"},"color":"dark_purple","bold":true},"\n",{"text":"grenze = ","bold":true},{"text":"grenze + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Grenze + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZaehl.3Wert set 2"} },"\n",{"text":"grenze == ","bold":true},{"score":{"name":"VarZaehl.3Grenze","objective":"PZZaehl.3Wert"},"color":"dark_purple","bold":true},"\n",{"text":"var < grenze == ","bold":true},{"entity":"@e[type=minecraft:marker,tag=EtiZaehl.3Bool,sort=nearest,limit=1]","nbt":"CustomName","interpret":true} ]
execute as @a[distance=..15] unless entity @s[scores={PZZaehl.3Wert=0}] run scoreboard players enable @s PZZaehl.3Wert
execute as @a[distance=..15] unless entity @s[scores={PZZaehl.3Wert=0}] run scoreboard players set @s PZZaehl.3Wert 0

scoreboard objectives remove PZZaehl.3Wert
kill @e[type=minecraft:marker,tag=EtiZaehl.3Alle]





scoreboard objectives add PZZeitG.4Wert trigger ["Zähler.4: ",{"text":"Wert der Variablen","bold":true}]
execute store success score VarZeitG.4Schritt PZZeitG.4Wert run scoreboard players set VarZeitG.4Variable PZZeitG.4Wert 0

execute if entity @p[distance=..15,scores={PZZeitG.4Wert=1}] run scoreboard players set VarZeitG.4Schritt PZZeitG.4Wert 1
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=2}] run scoreboard players add VarZeitG.4Schritt PZZeitG.4Wert 1
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=2..3}] run scoreboard players set VarZeitG.4Variable PZZeitG.4Wert 0
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=4}] run scoreboard players operation VarZeitG.4Variable PZZeitG.4Wert += VarZeitG.4Schritt PZZeitG.4Wert
#execute if entity @p[distance=..15,scores={PZZeitG.4Wert=5}] run scoreboard players set VarZeitG.4Hochzaehlen PZZeitG.4Wert 0
#execute unless entity @p[distance=..15,scores={PZZeitG.4Wert=4}] if score VarZeitG.4Hochzaehlen PZZeitG.4Wert <= VarZeitG.4Variable PZZeitG.4Wert run title @a[distance=..15] actionbar ["",{"text":"hochzaehlen(var) == ","color":"gray","bold":true},{"score":{"name":"VarZeitG.4Hochzaehlen","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true}]
#execute if score VarZeitG.4Hochzaehlen PZZeitG.4Wert <= VarZeitG.4Variable PZZeitG.4Wert run scoreboard players add VarZeitG.4Hochzaehlen PZZeitG.4Wert 1
execute if score VarZeitG.4Variable PZZeitG.4Wert matches 0.. as @a[distance=..15] unless entity @s[scores={PZZeitG.4Wert=0}] run tellraw @a[distance=..15] ["Zähler.4:\n",{"text":"var = ","bold":true},{"text":"0","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable = 0"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 3"} },"\n",{"text":"var = ","bold":true},{"text":"var + schritt","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable + Schritt"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 4"} },"\n",{"text":"var == ","bold":true},{"score":{"name":"VarZeitG.4Variable","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true},"\n",{"text":"schritt = ","bold":true},{"text":"1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Schritt = 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 1"} },"\n",{"text":"schritt = ","bold":true},{"text":"schritt + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Schritt + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 2"} },"\n",{"text":"schritt == ","bold":true},{"score":{"name":"VarZeitG.4Schritt","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true} ]
execute as @a[distance=..15] unless entity @s[scores={PZZeitG.4Wert=0}] run scoreboard players enable @s PZZeitG.4Wert
execute as @a[distance=..15] unless entity @s[scores={PZZeitG.4Wert=0}] run scoreboard players set @s PZZeitG.4Wert 0

scoreboard objectives remove PZZeitG.4Wert




scoreboard objectives add PZZaehl.3Wert trigger ["Zähler.3: ",{"text":"Wert der Variablen","bold":true}]
execute store success score VarZaehl.3Schritt PZZaehl.3Wert run scoreboard players operation VarZaehl.3Variable PZZaehl.3Wert = VarZaehl.3Runterzaehlen PZZaehl.3Wert

execute if entity @p[distance=..15,scores={PZZaehl.3Wert=1}] run scoreboard players set VarZaehl.3Schritt PZZaehl.3Wert 1
execute if entity @p[distance=..15,scores={PZZaehl.3Wert=2}] run scoreboard players add VarZaehl.3Schritt PZZaehl.3Wert 1
execute if entity @p[distance=..15,scores={PZZaehl.3Wert=2..3}] run scoreboard players set VarZaehl.3Variable PZZaehl.3Wert 0
execute if entity @p[distance=..15,scores={PZZaehl.3Wert=4}] run scoreboard players operation VarZaehl.3Variable PZZaehl.3Wert += VarZaehl.3Schritt PZZaehl.3Wert
execute if entity @p[distance=..15,scores={PZZaehl.3Wert=5}] run scoreboard players operation VarZaehl.3Runterzaehlen PZZaehl.3Wert = VarZaehl.3Variable PZZaehl.3Wert
execute if score VarZaehl.3Runterzaehlen PZZaehl.3Wert matches 0.. run title @a[distance=..15] actionbar ["",{"text":"runterzaehlen(var) == ","color":"gray","bold":true},{"score":{"name":"VarZaehl.3Runterzaehlen","objective":"PZZaehl.3Wert"},"color":"dark_purple","bold":true}]
execute if score VarZaehl.3Runterzaehlen PZZaehl.3Wert matches 0.. run scoreboard players remove VarZaehl.3Runterzaehlen PZZaehl.3Wert 1
execute if score VarZaehl.3Variable PZZaehl.3Wert matches 0.. as @a[distance=..15] unless entity @s[scores={PZZaehl.3Wert=0}] run tellraw @a[distance=..15] ["Zähler.3:\n",{"text":"schritt (","bold":true},{"text":"=1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Schritt = 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZaehl.3Wert set 1"} },{"text":",","bold":true},{"text":"=schritt + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Schritt + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZaehl.3Wert set 2"} },{"text":") == ","bold":true},{"score":{"name":"VarZaehl.3Schritt","objective":"PZZaehl.3Wert"},"color":"dark_purple","bold":true},"\n",{"text":"var (","bold":true},{"text":"=0","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable = 0"} },"clickEvent":{"action":"run_command","value":"/trigger PZZaehl.3Wert set 3"} },{"text":",","bold":true},{"text":"=var + schritt","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable + Schritt"} },"clickEvent":{"action":"run_command","value":"/trigger PZZaehl.3Wert set 4"} },{"text":") == ","bold":true},{"score":{"name":"VarZaehl.3Variable","objective":"PZZaehl.3Wert"},"color":"dark_purple","bold":true},"\n",{"text":"runterzaehlen(var)","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für das Runterzählen"} },"clickEvent":{"action":"run_command","value":"/trigger PZZaehl.3Wert set 5"} } ]
execute as @a[distance=..15] unless entity @s[scores={PZZaehl.3Wert=0}] run scoreboard players enable @s PZZaehl.3Wert
execute as @a[distance=..15] unless entity @s[scores={PZZaehl.3Wert=0}] run scoreboard players set @s PZZaehl.3Wert 0

scoreboard objectives remove PZZaehl.3Wert



scoreboard objectives add PZZaehl.3Wert trigger ["Zähler.3: ",{"text":"Wert der Variablen","bold":true}]
#summon minecraft:armor_stand ~ ~ ~-3 {Small:true,Marker:true,Invisible:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"0","color":"dark_purple","bold":true}',Tags:["EtiZaehl.3Alle","EtiZaehl.3Zaehler"],ArmorItems:[{},{},{},{id:"minecraft:chest",count:1}],Rotation:[180.0f,0.0f]}
#execute store result score @e[type=minecraft:armor_stand,tag=EtiZaehl.3Zaehler,sort=nearest,limit=1] PZZaehl.3Wert run
scoreboard players operation VarZaehl.3Variable PZZaehl.3Wert = VarZaehl.3Schritt PZZaehl.3Wert
#execute at @e[type=minecraft:armor_stand,tag=EtiZaehl.3Zaehler] run setblock ~ ~-1 ~ minecraft:oak_sign[rotation=8] replace


execute if entity @p[distance=..15,scores={PZZaehl.3Wert=1}] run scoreboard players set VarZaehl.3Schritt PZZaehl.3Wert 0
execute if entity @p[distance=..15,scores={PZZaehl.3Wert=2}] run scoreboard players add VarZaehl.3Schritt PZZaehl.3Wert 1
execute if entity @p[distance=..15,scores={PZZaehl.3Wert=3}] run scoreboard players set VarZaehl.3Variable PZZaehl.3Wert 0
execute if entity @p[distance=..15,scores={PZZaehl.3Wert=4}] run scoreboard players operation VarZaehl.3Variable PZZaehl.3Wert += VarZaehl.3Schritt PZZaehl.3Wert
execute if entity @p[distance=..15,scores={PZZaehl.3Wert=5}] run scoreboard players operation @e[type=minecraft:armor_stand,tag=EtiZaehl.3Zaehler,sort=nearest,limit=1] PZZaehl.3Wert = VarZaehl.3Variable PZZaehl.3Wert
execute if score @e[type=minecraft:armor_stand,tag=EtiZaehl.3Zaehler,sort=nearest,limit=1] PZZaehl.3Wert matches 1.. run title @a[distance=..15] actionbar ["",{"score":{"name":"VarZaehl.3Rueckwaertszaehler","objective":"PZZaehl.3Wert"},"color":"dark_purple","bold":true}]
scoreboard players remove @e[type=minecraft:armor_stand,tag=EtiZaehl.3Zaehler,scores={PZZaehl.3Wert=1..},sort=nearest,limit=1] PZZaehl.3Wert 1
data modify entity @e[type=minecraft:armor_stand,tag=EtiZaehl.3Zaehler,scores={PZZaehl.3Wert=1..},sort=nearest,limit=1] CustomName set value '{"text":""}'
execute as @e[type=minecraft:armor_stand,tag=EtiZaehl.3Zaehler,scores={PZZaehl.3Wert=1..},sort=nearest,limit=1] at @s run data merge block ~ ~-1 ~ {front_text:{messages:['{"score":{"name":"@e[type=minecraft:armor_stand,tag=EtiZaehl.3Zaehler,scores={PZZaehl.3Wert=1..},sort=nearest,limit=1]","objective":"PZZaehl.3Wert"},"color":"dark_purple","bold":true}','""','""','""']} }
execute as @e[type=minecraft:armor_stand,tag=EtiZaehl.3Zaehler,scores={PZZaehl.3Wert=1..},sort=nearest,limit=1] at @s run data modify entity @s CustomName set from block ~ ~-1 ~ front_text.messages[0]
execute if score VarZaehl.3Variable PZZaehl.3Wert matches 0.. as @a[distance=..15] unless entity @s[scores={PZZaehl.3Wert=0}] run tellraw @s ["Zähler.3:\n",{"text":"var1 (","bold":true},{"text":"=0","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Wert = 0"} },"clickEvent":{"action":"run_command","value":"/trigger PZZaehl.3Wert set 1"} },{"text":",","bold":true},{"text":"=var1 + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Wert + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZaehl.3Wert set 2"} },{"text":") == ","bold":true},{"score":{"name":"VarZaehl.3Schritt","objective":"PZZaehl.3Wert"},"color":"dark_purple","bold":true},"\n",{"text":"var2 (","bold":true},{"text":"=0","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Wert = 0"} },"clickEvent":{"action":"run_command","value":"/trigger PZZaehl.3Wert set 3"} },{"text":",","bold":true},{"text":"=var2 + var1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Wert + Variable1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZaehl.3Wert set 4"} },{"text":") == ","bold":true},{"score":{"name":"VarZaehl.3Variable","objective":"PZZaehl.3Wert"},"color":"dark_purple","bold":true}, {"text":"\ncountdown(var2)","color":"gray","bold":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Countdown"} },"clickEvent":{"action":"run_command","value":"/trigger PZZaehl.3Wert set 5"} } ]
execute as @a[distance=..15] unless entity @s[scores={PZZaehl.3Wert=0}] run scoreboard players enable @s PZZaehl.3Wert
execute as @a[distance=..15] unless entity @s[scores={PZZaehl.3Wert=0}] run scoreboard players set @s PZZaehl.3Wert 0

scoreboard objectives remove PZZaehl.3Wert
execute at @e[type=minecraft:armor_stand,tag=EtiZaehl.3Zaehler] run setblock ~ ~-1 ~ minecraft:air replace
kill @e[type=minecraft:armor_stand,tag=EtiZaehl.3Alle]
