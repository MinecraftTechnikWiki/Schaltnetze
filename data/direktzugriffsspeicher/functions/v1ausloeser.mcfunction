
execute if entity @s[scores={PZDiZS.1Ausl=1}] run data modify storage direktzugriffsspeicher:v1daten "EigDiZS.1Felder" append value 0
execute if entity @s[scores={PZDiZS.1Ausl=-1}] run data remove storage direktzugriffsspeicher:v1daten "EigDiZS.1Felder"[-1]

execute store result score VarDiZS.1Laenge PZDiZS.1Pos run data get storage direktzugriffsspeicher:v1daten "EigDiZS.1Felder"

execute if score @s[scores={PZDiZS.1Ausl=-1}] PZDiZS.1Pos >= VarDiZS.1Laenge PZDiZS.1Pos run scoreboard players set @s PZDiZS.1Pos 0

scoreboard players add @s[scores={PZDiZS.1Ausl=2}] PZDiZS.1Pos 1
execute if score @s[scores={PZDiZS.1Ausl=2}] PZDiZS.1Pos >= VarDiZS.1Laenge PZDiZS.1Pos run scoreboard players set @s PZDiZS.1Pos 0

scoreboard players remove @s[scores={PZDiZS.1Ausl=-2}] PZDiZS.1Pos 1
execute store result score @s[scores={PZDiZS.1Ausl=-2,PZDiZS.1Pos=..-1}] PZDiZS.1Pos run scoreboard players remove VarDiZS.1Laenge PZDiZS.1Pos 1
execute if score @s[scores={PZDiZS.1Ausl=-2}] PZDiZS.1Pos = VarDiZS.1Laenge PZDiZS.1Pos run scoreboard players add VarDiZS.1Laenge PZDiZS.1Pos 1

scoreboard players set VarDiZS.1AktuellePosition PZDiZS.1Pos 0
function direktzugriffsspeicher:v1felder

tellraw @s ["Direktzugriffsspeicher.1: ",{"text":"\nFelder == [","bold":true},{"storage":"direktzugriffsspeicher:v1daten","nbt":"\"EigDiZS.1Felder\"[]","color":"dark_purple","bold":true},{"text":"]","bold":true},{"text":"\nFelder.laenge (","bold":true},{"text":"=laenge + 1","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","value":{"text":"Tippe für Länge + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.1Ausl set 1"} },{"text":",","bold":true},{"text":"=laenge - 1","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","value":{"text":"Tippe für Länge - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.1Ausl set -1"} },{"text":") == ","bold":true},{"score":{"name":"VarDiZS.1Laenge","objective":"PZDiZS.1Pos"},"color":"gold","bold":true},{"text":"\nFelder.position (","bold":true},{"text":"=position + 1","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","value":{"text":"Tippe für Position + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.1Ausl set 2"} },{"text":",","bold":true},{"text":"=position - 1","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","value":{"text":"Tippe für Position - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.1Ausl set -2"} },{"text":") == ","bold":true},{"score":{"name":"@s","objective":"PZDiZS.1Pos"},"color":"green","bold":true},{"text":"\nFelder[","bold":true},{"score":{"name":"@s","objective":"PZDiZS.1Pos"},"color":"green","bold":true},{"text":"] (","bold":true},{"text":"=wert + 1","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","value":{"text":"Tippe für Wert + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.1Ausl set 3"} },{"text":",","bold":true},{"text":"=wert - 1","color":"gray","underlined":true,"bold":true,"hoverEvent":{"action":"show_text","value":{"text":"Tippe für Wert - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.1Ausl set -3"} },{"text":") == ","bold":true},{"score":{"name":"VarDiZS.1Wert","objective":"PZDiZS.1Pos"},"color":"dark_purple","bold":true}]

scoreboard players enable @s PZDiZS.1Ausl
scoreboard players set @s PZDiZS.1Ausl 0
