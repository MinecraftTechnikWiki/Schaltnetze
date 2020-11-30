
scoreboard players add @s[scores={PZDiZS.3Ausl=1,PZDiZS.3Dim=..1}] PZDiZS.3Dim 1
scoreboard players remove @s[scores={PZDiZS.3Ausl=-1,PZDiZS.3Dim=1..}] PZDiZS.3Dim 1

execute if entity @s[scores={PZDiZS.3Ausl=2,PZDiZS.3Dim=0}] run data modify storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder" append value []
execute if entity @s[scores={PZDiZS.3Ausl=-2,PZDiZS.3Dim=0}] run data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[-1]

execute if entity @s[scores={PZDiZS.3Ausl=2,PZDiZS.3Dim=1}] run data modify storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[] append value []
execute if entity @s[scores={PZDiZS.3Ausl=-2,PZDiZS.3Dim=1}] run data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[][-1]

execute if entity @s[scores={PZDiZS.3Ausl=2,PZDiZS.3Dim=2}] run data modify storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[][] append value 0
execute if entity @s[scores={PZDiZS.3Ausl=-2,PZDiZS.3Dim=2}] run data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[][][-1]

execute store result score VarDiZS.3GesamtLaenge PZDiZS.3Pos store result score VarDiZS.3Dimension1 PZDiZS.3Pos store result storage direktzugriffsspeicher:v3daten "EigDiZS.3Laenge"[0] int 1 run data get storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"
execute store result score VarDiZS.3Dimension2 PZDiZS.3Pos store result storage direktzugriffsspeicher:v3daten "EigDiZS.3Laenge"[1] int 1 run data get storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[0]
execute store result score VarDiZS.3Dimension3 PZDiZS.3Pos store result storage direktzugriffsspeicher:v3daten "EigDiZS.3Laenge"[2] int 1 run data get storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[0][0]

scoreboard players operation VarDiZS.3GesamtLaenge PZDiZS.3Pos *= VarDiZS.3Dimension2 PZDiZS.3Pos
scoreboard players operation VarDiZS.3GesamtLaenge PZDiZS.3Pos *= VarDiZS.3Dimension3 PZDiZS.3Pos

execute if entity @s[scores={PZDiZS.3Dim=0}] run scoreboard players operation VarDiZS.3Laenge PZDiZS.3Pos = VarDiZS.3Dimension1 PZDiZS.3Pos
execute if entity @s[scores={PZDiZS.3Dim=1}] run scoreboard players operation VarDiZS.3Laenge PZDiZS.3Pos = VarDiZS.3Dimension2 PZDiZS.3Pos
execute if entity @s[scores={PZDiZS.3Dim=2}] run scoreboard players operation VarDiZS.3Laenge PZDiZS.3Pos = VarDiZS.3Dimension2 PZDiZS.3Pos

execute if score @s[scores={PZDiZS.3Ausl=-2}] PZDiZS.3Pos >= VarDiZS.3GesamtLaenge PZDiZS.3Pos run scoreboard players set @s PZDiZS.3Pos 0

execute if entity @s[scores={PZDiZS.3Ausl=3}] run scoreboard players add @s PZDiZS.3Pos 1
execute if score @s[scores={PZDiZS.3Ausl=3}] PZDiZS.3Pos >= VarDiZS.3GesamtLaenge PZDiZS.3Pos run scoreboard players set @s PZDiZS.3Pos 0

scoreboard players remove @s[scores={PZDiZS.3Ausl=-3}] PZDiZS.3Pos 1
execute store result score @s[scores={PZDiZS.3Ausl=-3,PZDiZS.3Pos=..-1}] PZDiZS.3Pos run scoreboard players remove VarDiZS.3GesamtLaenge PZDiZS.3Pos 1
execute if score @s[scores={PZDiZS.3Ausl=-3}] PZDiZS.3Pos = VarDiZS.3GesamtLaenge PZDiZS.3Pos run scoreboard players add VarDiZS.3GesamtLaenge PZDiZS.3Pos 1

execute store result score VarDiZS.3Position3 PZDiZS.3Pos run scoreboard players operation VarDiZS.3Position1 PZDiZS.3Pos = @s PZDiZS.3Pos
execute store result score VarDiZS.3Position2 PZDiZS.3Pos run scoreboard players operation VarDiZS.3Position1 PZDiZS.3Pos /= VarDiZS.3Dimension3 PZDiZS.3Pos

execute store result storage direktzugriffsspeicher:v3daten "EigDiZS.3Position"[0] int 1 run scoreboard players operation VarDiZS.3Position1 PZDiZS.3Pos /= VarDiZS.3Dimension2 PZDiZS.3Pos
execute store result storage direktzugriffsspeicher:v3daten "EigDiZS.3Position"[1] int 1 run scoreboard players operation VarDiZS.3Position2 PZDiZS.3Pos %= VarDiZS.3Dimension2 PZDiZS.3Pos
execute store result storage direktzugriffsspeicher:v3daten "EigDiZS.3Position"[2] int 1 run scoreboard players operation VarDiZS.3Position3 PZDiZS.3Pos %= VarDiZS.3Dimension3 PZDiZS.3Pos

scoreboard players set VarDiZS.3AktuellePosition1 PZDiZS.3Pos 0
function direktzugriffsspeicher:v3dimension1

tellraw @s ["Direktzugriffsspeicher.3: ",{"text":"\nFelder == [","bold":true},{"storage":"direktzugriffsspeicher:v3daten","nbt":"\"EigDiZS.3Felder\"[]","color":"dark_purple","bold":true},{"text":"]","bold":true},{"text":"\nFelder.dimension (","bold":true},{"text":"=dimension + 1","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","value":{"text":"Tippe für Dimension + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.3Ausl set 1"} },{"text":",","bold":true},{"text":"=dimension - 1","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","value":{"text":"Tippe für Dimension 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.3Ausl set -1"} },{"text":") == ","bold":true},{"score":{"name":"@s","objective":"PZDiZS.3Dim"},"color":"blue","bold":true},{"text":"\nFelder.laenge (","bold":true},{"text":"=laenge + 1","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","value":{"text":"Tippe für Länge + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.3Ausl set 2"} },{"text":",","bold":true},{"text":"=laenge - 1","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","value":{"text":"Tippe für Länge - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.3Ausl set -2"} },{"text":") == ","bold":true},{"storage":"direktzugriffsspeicher:v3daten","nbt":"\"EigDiZS.3Laenge\"","color":"gold","bold":true},{"text":"\nFelder.laenge[","bold":true},{"score":{"name":"@s","objective":"PZDiZS.3Dim"},"color":"blue","bold":true},{"text":"] == ","bold":true},{"score":{"name":"VarDiZS.3Laenge","objective":"PZDiZS.3Pos"},"color":"gold","bold":true},{"text":"\nFelder.position (","bold":true},{"text":"=position + 1","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","value":{"text":"Tippe für Position + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.3Ausl set 3"} },{"text":",","bold":true},{"text":"=position - 1","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","value":{"text":"Tippe für Position - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.3Ausl set -3"} },{"text":") == ","bold":true},{"storage":"direktzugriffsspeicher:v3daten","nbt":"\"EigDiZS.3Position\"","color":"gold","bold":true},{"text":"\nFelder.position[","bold":true},{"score":{"name":"VarDiZS.3Position1","objective":"PZDiZS.3Pos"},"color":"green","bold":true},{"text":"][","bold":true},{"score":{"name":"VarDiZS.3Position2","objective":"PZDiZS.3Pos"},"color":"red","bold":true},{"text":"][","bold":true},{"score":{"name":"VarDiZS.3Position3","objective":"PZDiZS.3Pos"},"color":"blue","bold":true},{"text":"] == ","bold":true},{"score":{"name":"@s","objective":"PZDiZS.3Pos"},"color":"dark_purple","bold":true},{"text":"\nFelder[","bold":true},{"score":{"name":"VarDiZS.3Position1","objective":"PZDiZS.3Pos"},"color":"green","bold":true},{"text":"][","bold":true},{"score":{"name":"VarDiZS.3Position2","objective":"PZDiZS.3Pos"},"color":"red","bold":true},{"text":"][","bold":true},{"score":{"name":"VarDiZS.3Position3","objective":"PZDiZS.3Pos"},"color":"blue","bold":true},{"text":"] (","bold":true},{"text":"=wert + 1","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","value":{"text":"Tippe für Wert + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.3Ausl set 4"} },{"text":",","bold":true},{"text":"=wert - 1","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","value":{"text":"Tippe für Wert - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.3Ausl set -4"} },{"text":") == ","bold":true},{"score":{"name":"VarDiZS.3Wert","objective":"PZDiZS.3Pos"},"color":"dark_purple","bold":true}]

scoreboard players enable @s PZDiZS.3Ausl
scoreboard players set @s PZDiZS.3Ausl 0
