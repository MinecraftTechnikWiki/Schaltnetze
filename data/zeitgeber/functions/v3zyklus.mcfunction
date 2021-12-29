
execute if entity @p[distance=..15,scores={PZZeitG.3Wert=1}] run scoreboard players set VarZeitG.3Schritt PZZeitG.3Wert 1
execute if entity @p[distance=..15,scores={PZZeitG.3Wert=2}] run scoreboard players add VarZeitG.3Schritt PZZeitG.3Wert 1
execute if entity @p[distance=..15,scores={PZZeitG.3Wert=3}] run scoreboard players set VarZeitG.3Variable PZZeitG.3Wert 1
execute if entity @p[distance=..15,scores={PZZeitG.3Wert=4}] store result bossbar zeitgeber:v3zaehler max run scoreboard players operation VarZeitG.3Variable PZZeitG.3Wert += VarZeitG.3Schritt PZZeitG.3Wert

execute if entity @p[distance=..15,scores={PZZeitG.3Wert=5}] run bossbar set zeitgeber:v3zaehler color purple
execute if entity @p[distance=..15,scores={PZZeitG.3Wert=5}] run scoreboard players operation VarZeitG.3Zaehlen PZZeitG.3Wert = VarZeitG.3Variable PZZeitG.3Wert

execute if score VarZeitG.3Zaehlen PZZeitG.3Wert matches 0.. run scoreboard players add VarZeitG.3Tick PZZeitG.3Wert 1
execute if score VarZeitG.3Zaehlen PZZeitG.3Wert matches 0.. if score VarZeitG.3Tick PZZeitG.3Wert matches 20.. store result bossbar zeitgeber:v3zaehler value run scoreboard players remove VarZeitG.3Zaehlen PZZeitG.3Wert 1
execute if score VarZeitG.3Zaehlen PZZeitG.3Wert matches 0.. if score VarZeitG.3Tick PZZeitG.3Wert matches 20.. run bossbar set zeitgeber:v3zaehler name ["",{"text":"runterzaehlen(var,20) == ","color":"gray","bold":true},{"score":{"name":"VarZeitG.3Zaehlen","objective":"PZZeitG.3Wert"},"color":"dark_purple","bold":true}]

execute if score VarZeitG.3Zaehlen PZZeitG.3Wert matches 0..5 if score VarZeitG.3Tick PZZeitG.3Wert matches 20.. as @a[distance=..15] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 1 1 1

execute if score VarZeitG.3Zaehlen PZZeitG.3Wert matches 0..5 if score VarZeitG.3Tick PZZeitG.3Wert matches 20.. run bossbar set zeitgeber:v3zaehler color red

execute if score VarZeitG.3Zaehlen PZZeitG.3Wert matches 0.. if score VarZeitG.3Tick PZZeitG.3Wert matches 20.. run scoreboard players set VarZeitG.3Tick PZZeitG.3Wert 0

execute if score VarZeitG.3Variable PZZeitG.3Wert matches 0.. as @a[distance=..15] unless entity @s[scores={PZZeitG.3Wert=0}] run tellraw @a[distance=..15] ["Zeitgeber.3:\n",{"text":"var = ","bold":true},{"text":"1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable = 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.3Wert set 3"} },"\n",{"text":"var = ","bold":true},{"text":"var + schritt","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable + Schritt"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.3Wert set 4"} },"\n",{"text":"var == ","bold":true},{"score":{"name":"VarZeitG.3Variable","objective":"PZZeitG.3Wert"},"color":"dark_purple","bold":true},"\n",{"text":"schritt = ","bold":true},{"text":"1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Schritt = 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.3Wert set 1"} },"\n",{"text":"schritt = ","bold":true},{"text":"schritt + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Schritt + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.3Wert set 2"} },"\n",{"text":"schritt == ","bold":true},{"score":{"name":"VarZeitG.3Schritt","objective":"PZZeitG.3Wert"},"color":"dark_purple","bold":true},"\n",{"text":"runterzaehlen(var,20)","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für das Runterzählen"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.3Wert set 5"} } ]

execute as @a[distance=..15] unless entity @s[scores={PZZeitG.3Wert=0}] run scoreboard players enable @s PZZeitG.3Wert
execute as @a[distance=..15] unless entity @s[scores={PZZeitG.3Wert=0}] run scoreboard players set @s PZZeitG.3Wert 0
