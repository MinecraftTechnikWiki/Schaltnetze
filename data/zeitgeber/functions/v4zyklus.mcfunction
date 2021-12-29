
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=1}] run scoreboard players set VarZeitG.4Schritt PZZeitG.4Wert 1
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=2}] run scoreboard players add VarZeitG.4Schritt PZZeitG.4Wert 1
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=3}] run scoreboard players set VarZeitG.4Variable PZZeitG.4Wert 1
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=4}] store result bossbar zeitgeber:v4zaehler max run scoreboard players operation VarZeitG.4Variable PZZeitG.4Wert += VarZeitG.4Schritt PZZeitG.4Wert

execute if entity @p[distance=..15,scores={PZZeitG.4Wert=5}] run bossbar set zeitgeber:v4zaehler color purple
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=5}] run scoreboard players operation VarZeitG.4Zaehlen PZZeitG.4Wert = VarZeitG.4Variable PZZeitG.4Wert

execute if score VarZeitG.4Zaehlen PZZeitG.4Wert matches 0.. run scoreboard players add VarZeitG.4Tick PZZeitG.4Wert 1
execute if score VarZeitG.4Zaehlen PZZeitG.4Wert matches 0.. if score VarZeitG.4Tick PZZeitG.4Wert matches 20.. store result bossbar zeitgeber:v4zaehler value run scoreboard players remove VarZeitG.4Zaehlen PZZeitG.4Wert 1
execute if score VarZeitG.4Zaehlen PZZeitG.4Wert matches 0.. if score VarZeitG.4Tick PZZeitG.4Wert matches 20.. run bossbar set zeitgeber:v4zaehler name ["",{"text":"runterzaehlen(var,20) == ","color":"gray","bold":true},{"score":{"name":"VarZeitG.4Zaehlen","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true}]

execute if score VarZeitG.4Zaehlen PZZeitG.4Wert matches 0..5 if score VarZeitG.4Tick PZZeitG.4Wert matches 20.. as @a[distance=..15] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 1 1 1

execute if score VarZeitG.4Zaehlen PZZeitG.4Wert matches 0..5 if score VarZeitG.4Tick PZZeitG.4Wert matches 20.. run bossbar set zeitgeber:v4zaehler color red

execute if score VarZeitG.4Zaehlen PZZeitG.4Wert matches 0.. if score VarZeitG.4Tick PZZeitG.4Wert matches 20.. run scoreboard players set VarZeitG.4Tick PZZeitG.4Wert 0

execute if score VarZeitG.4Variable PZZeitG.4Wert matches 0.. as @a[distance=..15] unless entity @s[scores={PZZeitG.4Wert=0}] run tellraw @a[distance=..15] ["Zeitgeber.4:\n",{"text":"var = ","bold":true},{"text":"1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable = 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 3"} },"\n",{"text":"var = ","bold":true},{"text":"var + schritt","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable + Schritt"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 4"} },"\n",{"text":"var == ","bold":true},{"score":{"name":"VarZeitG.4Variable","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true},"\n",{"text":"schritt = ","bold":true},{"text":"1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Schritt = 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 1"} },"\n",{"text":"schritt = ","bold":true},{"text":"schritt + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Schritt + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 2"} },"\n",{"text":"schritt == ","bold":true},{"score":{"name":"VarZeitG.4Schritt","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true},"\n",{"text":"runterzaehlen(var,20)","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für das Runterzählen"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 5"} } ]

execute as @a[distance=..15] unless entity @s[scores={PZZeitG.4Wert=0}] run scoreboard players enable @s PZZeitG.4Wert
execute as @a[distance=..15] unless entity @s[scores={PZZeitG.4Wert=0}] run scoreboard players set @s PZZeitG.4Wert 0









# Wenn die Wert-Variable angeklickt wurde, wird diese um eins erhöht. Wenn die Variable angeklickt wurde, wird auf sie der Wert der Wert-Variable darauf addiert. Wenn der Zähler angeklickt wurde, wird der Wert der Ergebnis-Variable in die Zähler-Variable gespeichert und anschließend wird dieser Wert in die Bossleiste als maximaler Wert gespeichert.
#execute if entity @a[distance=..15,scores={PZZeitG.4Wert=1}] run scoreboard players add VarZeitG.4Variable PZZeitG.4Wert 1
#execute if entity @a[distance=..15,scores={PZZeitG.4Wert=2}] run scoreboard players operation VarZeitG.4Ergebnis PZZeitG.4Wert += VarZeitG.4Variable PZZeitG.4Wert
#execute if entity @a[distance=..15,scores={PZZeitG.4Wert=3}] unless score VarZeitG.4Ergebnis PZZeitG.4Wert matches ..0 store result bossbar zeitgeber:v4zaehler max run scoreboard players operation VarZeitG.4Zaehler PZZeitG.4Wert = VarZeitG.4Ergebnis PZZeitG.4Wert

# Wenn die Zähler-Variable über null liegt, wird der Wert der Tick-Variable um eins reduziert, sie wird in der Schnellzugriffsleite ausgegeben, der Wert der Zähler-Variable selbst wird um eins reduziert und anschließend in die Bossleiste übertragen und der Wert der Tick-Variable wird auf 20 gesetzt.
#execute if score VarZeitG.4Zaehler PZZeitG.4Wert matches 1.. run scoreboard players remove VarZeitG.4Tick PZZeitG.4Wert 1
#execute if score VarZeitG.4Zaehler PZZeitG.4Wert matches 1.. if score VarZeitG.4Tick PZZeitG.4Wert matches ..-1 run title @a[distance=..15] actionbar ["",{"score":{"name":"VarZeitG.4Zaehler","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true}]
#execute if score VarZeitG.4Zaehler PZZeitG.4Wert matches 1.. if score VarZeitG.4Tick PZZeitG.4Wert matches ..-1 store result bossbar zeitgeber:v4zaehler value run scoreboard players remove VarZeitG.4Zaehler PZZeitG.4Wert 1
#execute if score VarZeitG.4Zaehler PZZeitG.4Wert matches 1.. if score VarZeitG.4Tick PZZeitG.4Wert matches ..-1 run bossbar set zeitgeber:v4zaehler name ["",{"text":"Rückwärtszähler == ","bold":true},{"score":{"name":"VarZeitG.4Zaehler","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true}]
#execute if score VarZeitG.4Zaehler PZZeitG.4Wert matches 1.. if score VarZeitG.4Tick PZZeitG.4Wert matches ..-1 run scoreboard players set VarZeitG.4Tick PZZeitG.4Wert 20

# Wenn die Ergebnis-Variable exisitiert, werden alle Spieler in einem Umkreis von 25 Metern ausgewählt und geprüft ob sie nicht den Wert null besitzen. Wenn das zutrifft, erhalten sie eine Chat-Nachricht, in der sie die Variablen erhöhen und den Zähler starten können.
#execute if score VarZeitG.4Ergebnis PZZeitG.4Wert matches 0.. as @a[distance=..15] unless entity @s[scores={PZZeitG.4Wert=0}] run tellraw @s ["Zähler.4:\n",{"text":"var1 (","bold":true},{"text":"=var1 + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Wert + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 1"} },{"text":") == ","bold":true},{"score":{"name":"VarZeitG.4Variable","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true},"\n",{"text":"var2 (","bold":true},{"text":"=var2 + var1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Wert + Variable1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 2"} },{"text":") == ","bold":true},{"score":{"name":"VarZeitG.4Ergebnis","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true},"\n",{"text":"zaehler(var2)","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für den Zähler"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 3"} } ]

# Spieler die nicht den Wert null besitzen erhalten die Erlaubnis für den Auslöser und erhalten den Wert null.
#execute as @a[distance=..15] unless entity @s[scores={PZZeitG.4Wert=0}] run scoreboard players enable @s PZZeitG.4Wert
#execute as @a[distance=..15] unless entity @s[scores={PZZeitG.4Wert=0}] run scoreboard players set @s PZZeitG.4Wert 0





execute if entity @p[distance=..15,scores={PZZeitG.4Wert=1}] run scoreboard players set VarZeitG.4Schritt PZZeitG.4Wert 1
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=2}] run scoreboard players add VarZeitG.4Schritt PZZeitG.4Wert 1
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=2..3}] run scoreboard players set VarZeitG.4Variable PZZeitG.4Wert 0
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=4}] run scoreboard players operation VarZeitG.4Variable PZZeitG.4Wert += VarZeitG.4Schritt PZZeitG.4Wert
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=4}] unless score VarZeitG.4Variable PZZeitG.4Wert matches ..0 store result bossbar zeitgeber:v4zaehler max run scoreboard players get VarZeitG.4Variable PZZeitG.4Wert

#execute if entity @p[distance=..15,scores={PZZeitG.4Wert=5}] run scoreboard players set VarZeitG.4Intervall PZZeitG.4Wert 1
#execute if entity @p[distance=..15,scores={PZZeitG.4Wert=6}] run scoreboard players add VarZeitG.4Intervall PZZeitG.4Wert 1
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=7}] run scoreboard players set VarZeitG.4Zaehlen PZZeitG.4Wert 0
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=7}] run scoreboard players set VarZeitG.4Wert PZZeitG.4Wert 1

execute if entity @p[distance=..15,scores={PZZeitG.4Wert=8}] run scoreboard players operation VarZeitG.4Zaehlen PZZeitG.4Wert = VarZeitG.4Variable PZZeitG.4Wert
execute if entity @p[distance=..15,scores={PZZeitG.4Wert=8}] run scoreboard players set VarZeitG.4Wert PZZeitG.4Wert -1

scoreboard players remove VarZeitG.4Tick PZZeitG.4Wert 1
#execute if score VarZeitG.4Zaehlen PZZeitG.4Wert = VarZeitG.4Zaehlen PZZeitG.4Wert run title @a[distance=..15] actionbar ["",{"text":"zaehlen(var) == ","color":"gray","bold":true},{"score":{"name":"VarZeitG.4Zaehlen","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true}]
execute if score VarZeitG.4Tick PZZeitG.4Wert matches ..-1 if score VarZeitG.4Zaehlen PZZeitG.4Wert = VarZeitG.4Zaehlen PZZeitG.4Wert store result bossbar zeitgeber:v4zaehler value run scoreboard players operation VarZeitG.4Zaehlen PZZeitG.4Wert += VarZeitG.4Wert PZZeitG.4Wert

execute if score VarZeitG.4Tick PZZeitG.4Wert matches ..-1 run bossbar set zeitgeber:v4zaehler name ["",{"text":"Zähler == ","bold":true},{"score":{"name":"VarZeitG.4Zaehlen","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true}]

execute if score VarZeitG.4Tick PZZeitG.4Wert matches ..-1 if score VarZeitG.4Zaehlen PZZeitG.4Wert matches ..0 run scoreboard players reset VarZeitG.4Zaehlen PZZeitG.4Wert
execute if score VarZeitG.4Tick PZZeitG.4Wert matches ..-1 if score VarZeitG.4Zaehlen PZZeitG.4Wert >= VarZeitG.4Variable PZZeitG.4Wert run scoreboard players reset VarZeitG.4Zaehlen PZZeitG.4Wert

execute if score VarZeitG.4Tick PZZeitG.4Wert matches ..-1 run scoreboard players set VarZeitG.4Tick PZZeitG.4Wert 20

execute if score VarZeitG.4Variable PZZeitG.4Wert matches 0.. as @a[distance=..15] unless entity @s[scores={PZZeitG.4Wert=0}] run tellraw @a[distance=..15] ["Zähler.4:\n",{"text":"schritt (","bold":true},{"text":"=1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Schritt = 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 1"} },{"text":",","bold":true},{"text":"=schritt + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Schritt + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 2"} },{"text":") == ","bold":true},{"score":{"name":"VarZeitG.4Schritt","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true},"\n",{"text":"var (","bold":true},{"text":"=0","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable = 0"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 3"} },{"text":",","bold":true},{"text":"=var + schritt","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Variable + Schritt"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 4"} },{"text":") == ","bold":true},{"score":{"name":"VarZeitG.4Variable","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true},"\n",{"text":"intervall (","bold":true},{"text":"=1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Intervall = 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 5"} },{"text":",","bold":true},{"text":"=intervall + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Intervall + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 6"} },{"text":") == ","bold":true},{"score":{"name":"VarZeitG.4Intervall","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true},"\n",{"text":"hochzaehlen(var,20)","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für das Hochzählen"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 7"} },"\n",{"text":"runterzaehlen(var,20)","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für das Runterzählen"} },"clickEvent":{"action":"run_command","value":"/trigger PZZeitG.4Wert set 8"} } ]


execute as @a[distance=..15] unless entity @s[scores={PZZeitG.4Wert=0}] run scoreboard players enable @s PZZeitG.4Wert
execute as @a[distance=..15] unless entity @s[scores={PZZeitG.4Wert=0}] run scoreboard players set @s PZZeitG.4Wert 0
