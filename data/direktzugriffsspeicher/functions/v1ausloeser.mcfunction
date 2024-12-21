# Wenn man auf die Länge geklickt hat, wird die Felderreihe verlängert oder gekürzt.
execute if entity @s[scores={PZDiZS.1Ausl=1}] run data modify storage direktzugriffsspeicher:v1daten "EigDiZS.1Felder" append value 0
execute if entity @s[scores={PZDiZS.1Ausl=-1}] run data remove storage direktzugriffsspeicher:v1daten "EigDiZS.1Felder"[-1]

# Die Anzahl der Felder wird ausgelesen und in eine Variable gespeichert.
execute store result score VarDiZS.1Laenge PZDiZS.1Pos run data get storage direktzugriffsspeicher:v1daten "EigDiZS.1Felder"

# Wenn man die Länge der Felderreihe verkleinern möchte, wird geprüft ob die aktuelle Position nicht auf dem gelöschten Feld lag, falls doch, wird die Position auf das erste Feld gesetzt.
execute if score @s[scores={PZDiZS.1Ausl=-1}] PZDiZS.1Pos >= VarDiZS.1Laenge PZDiZS.1Pos run scoreboard players set @s PZDiZS.1Pos 0

# Wenn man die Position erhöhen möchte, wird sie um eins erhöht und es wird geprüft ob sie dabei die Länge der Felderreihe übersteigt. Falls das der Fall ist, wird die Position wieder auf null gesetzt.
scoreboard players add @s[scores={PZDiZS.1Ausl=2}] PZDiZS.1Pos 1
execute if score @s[scores={PZDiZS.1Ausl=2}] PZDiZS.1Pos >= VarDiZS.1Laenge PZDiZS.1Pos run scoreboard players set @s PZDiZS.1Pos 0

# Wenn man die Position verkleinert, wird die Position um eins verringert. Falls dann aber die Position kleiner als null ist, erhält sie den Wert der Länge minus eins.
scoreboard players remove @s[scores={PZDiZS.1Ausl=-2}] PZDiZS.1Pos 1
execute store result score @s[scores={PZDiZS.1Ausl=-2,PZDiZS.1Pos=..-1}] PZDiZS.1Pos run scoreboard players remove VarDiZS.1Laenge PZDiZS.1Pos 1
execute if score @s[scores={PZDiZS.1Ausl=-2}] PZDiZS.1Pos = VarDiZS.1Laenge PZDiZS.1Pos run scoreboard players add VarDiZS.1Laenge PZDiZS.1Pos 1

# Für den Aufruf der Felder-Funktion wird die Variable für aktuelle Position auf null gesetzt.
scoreboard players set VarDiZS.1AktuellePosition PZDiZS.1Pos 0
function direktzugriffsspeicher:v1felder

# Der Spieler mit dem Stock erhält eine Chat-Nachricht, mit allen Optionen für die Felderreihe.
tellraw @s ["Direktzugriffsspeicher.1:\n",{"text":"Felder == [","bold":true},{"storage":"direktzugriffsspeicher:v1daten","nbt":"\"EigDiZS.1Felder\"[]","color":"dark_purple","bold":true},{"text":"]","bold":true},"\n",{"text":"Felder.laenge (","bold":true},{"text":"=laenge + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Länge + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.1Ausl set 1"} },{"text":",","bold":true},{"text":"=laenge - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Länge - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.1Ausl set -1"} },{"text":") == ","bold":true},{"score":{"name":"VarDiZS.1Laenge","objective":"PZDiZS.1Pos"},"color":"gold","bold":true},"\n",{"text":"Felder.position (","bold":true},{"text":"=position + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Position + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.1Ausl set 2"} },{"text":",","bold":true},{"text":"=position - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Position - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.1Ausl set -2"} },{"text":") == ","bold":true},{"score":{"name":"@s","objective":"PZDiZS.1Pos"},"color":"green","bold":true},"\n",{"text":"Felder[","bold":true},{"score":{"name":"@s","objective":"PZDiZS.1Pos"},"color":"green","bold":true},{"text":"] (","bold":true},{"text":"=wert + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Wert + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.1Ausl set 3"} },{"text":",","bold":true},{"text":"=wert - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Wert - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.1Ausl set -3"} },{"text":") == ","bold":true},{"score":{"name":"VarDiZS.1Wert","objective":"PZDiZS.1Pos"},"color":"dark_purple","bold":true}]

# Der Spieler erhält die Berechtigung den Auslöser erneut auszuführen und sein Wert wird auf null gesetzt.
scoreboard players enable @s PZDiZS.1Ausl
scoreboard players set @s PZDiZS.1Ausl 0
