# Wenn der Spieler eine der beiden Optionen für die Dimension angeklickt hat, wird die entsprechende Dimension gesetzt.
scoreboard players set @s[scores={PZDiZS.2Ausl=1}] PZDiZS.2Dim 0
scoreboard players set @s[scores={PZDiZS.2Ausl=-1}] PZDiZS.2Dim 1

# Je nach eingestellter Dimension, wird entweder eine weitere leere Felderreihe oder eine null hinzugefügt. Umgekehrt wird eine Felderreihe oder das letzte Feld entfernt, falls man die Felderreihe kürzen möchte.
execute if entity @s[scores={PZDiZS.2Ausl=2,PZDiZS.2Dim=0}] run data modify storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder" append value []
execute if entity @s[scores={PZDiZS.2Ausl=-2,PZDiZS.2Dim=0}] run data remove storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder"[-1]

execute if entity @s[scores={PZDiZS.2Ausl=2,PZDiZS.2Dim=1}] run data modify storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder"[] append value 0
execute if entity @s[scores={PZDiZS.2Ausl=-2,PZDiZS.2Dim=1}] run data remove storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder"[][-1]

# Die Anzahl der Felder der ersten Dimension wird ausgelesen und in zwei Variablen gespeichert. Ebenfalls wird die Anzahl der Felder der zweiten Dimension ausgelesen und in eine weitere Variable gespeichert.
execute store result score VarDiZS.2GesamtLaenge PZDiZS.2Pos store result score VarDiZS.2Dimension1 PZDiZS.2Pos store result storage direktzugriffsspeicher:v2daten "EigDiZS.2Laenge"[0] int 1 run data get storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder"
execute store result score VarDiZS.2Dimension2 PZDiZS.2Pos store result storage direktzugriffsspeicher:v2daten "EigDiZS.2Laenge"[1] int 1 run data get storage direktzugriffsspeicher:v2daten "EigDiZS.2Felder"[0]

# Um die Gesamt-Anzahl aller Felder zu ermitteln, wird die Anzahl der ersten Dimension mal die Anzahl der zweiten Dimension multipliziert.
scoreboard players operation VarDiZS.2GesamtLaenge PZDiZS.2Pos *= VarDiZS.2Dimension2 PZDiZS.2Pos

# Wenn man die Länge der Felderreihe kürzen möchte, wird geprüft ob die eingestellte Position nicht auf einem der gelöschten Feldern liegt. Falls doch, wird die Position auf null gesetzt.
execute if score @s[scores={PZDiZS.2Ausl=-2}] PZDiZS.2Pos >= VarDiZS.2GesamtLaenge PZDiZS.2Pos run scoreboard players set @s PZDiZS.2Pos 0

# Um die Länge zu erhalten, wird je nach eingestellte Dimension der entsprechende Wert übertragen.
execute if entity @s[scores={PZDiZS.2Dim=0}] run scoreboard players operation VarDiZS.2Laenge PZDiZS.2Pos = VarDiZS.2Dimension1 PZDiZS.2Pos
execute if entity @s[scores={PZDiZS.2Dim=1}] run scoreboard players operation VarDiZS.2Laenge PZDiZS.2Pos = VarDiZS.2Dimension2 PZDiZS.2Pos

# Wenn man den Wert der Position erhöhen möchte, so wird dieser um eins erhöht, falls er jedoch größer gleich der Länge ist, wird sie auf null gesetzt.
execute if entity @s[scores={PZDiZS.2Ausl=3}] run scoreboard players add @s PZDiZS.2Pos 1
execute if score @s[scores={PZDiZS.2Ausl=3}] PZDiZS.2Pos >= VarDiZS.2GesamtLaenge PZDiZS.2Pos run scoreboard players set @s PZDiZS.2Pos 0

# Wenn man die Position verringern möchte, so wird der Wert um eins reduziert, falls jedoch der Wert kleiner null ist, wird die Position auf den Wert der Länge minus eins gesetzt.
scoreboard players remove @s[scores={PZDiZS.2Ausl=-3}] PZDiZS.2Pos 1
execute store result score @s[scores={PZDiZS.2Ausl=-3,PZDiZS.2Pos=..-1}] PZDiZS.2Pos run scoreboard players remove VarDiZS.2GesamtLaenge PZDiZS.2Pos 1
execute if score @s[scores={PZDiZS.2Ausl=-3}] PZDiZS.2Pos = VarDiZS.2GesamtLaenge PZDiZS.2Pos run scoreboard players add VarDiZS.2GesamtLaenge PZDiZS.2Pos 1

# Um beide Dimensions-Positionen in einer separaten Felderreihe speichern zu können, wird die Position ausgelesen und anschließend parallel mit einer Division und dem Modulus berechnet.
execute store result score VarDiZS.2Position1 PZDiZS.2Pos run scoreboard players operation VarDiZS.2Position2 PZDiZS.2Pos = @s PZDiZS.2Pos
execute store result storage direktzugriffsspeicher:v2daten "EigDiZS.2Position"[0] int 1 run scoreboard players operation VarDiZS.2Position1 PZDiZS.2Pos /= VarDiZS.2Dimension2 PZDiZS.2Pos
execute store result storage direktzugriffsspeicher:v2daten "EigDiZS.2Position"[1] int 1 run scoreboard players operation VarDiZS.2Position2 PZDiZS.2Pos %= VarDiZS.2Dimension2 PZDiZS.2Pos

# Für den Aufruf der Felder-Funktion wird die Variable für aktuelle Position auf null gesetzt.
scoreboard players set VarDiZS.2AktuellePosition1 PZDiZS.2Pos 0
function direktzugriffsspeicher:v2dimension1

# Der Spieler mit dem Stock erhält eine Chat-Nachricht, mit allen Optionen für die Felderreihe.
tellraw @s ["Direktzugriffsspeicher.2:\n",{"text":"Felder == [","bold":true},{"storage":"direktzugriffsspeicher:v2daten","nbt":"\"EigDiZS.2Felder\"[]","color":"dark_purple","bold":true},{"text":"]","bold":true},"\n",{"text":"Felder.dimension (","bold":true},{"text":"=0","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Dimension 0"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.2Ausl set 1"} },{"text":",","bold":true},{"text":"=1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Dimension 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.2Ausl set -1"} },{"text":") == ","bold":true},{"score":{"name":"@s","objective":"PZDiZS.2Dim"},"color":"blue","bold":true},"\n",{"text":"Felder.laenge (","bold":true},{"text":"=laenge + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Länge + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.2Ausl set 2"} },{"text":",","bold":true},{"text":"=laenge - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Länge - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.2Ausl set -2"} },{"text":") == ","bold":true},{"storage":"direktzugriffsspeicher:v2daten","nbt":"\"EigDiZS.2Laenge\"","color":"gold","bold":true},"\n",{"text":"Felder.laenge[","bold":true},{"score":{"name":"@s","objective":"PZDiZS.2Dim"},"color":"blue","bold":true},{"text":"] == ","bold":true},{"score":{"name":"VarDiZS.2Laenge","objective":"PZDiZS.2Pos"},"color":"gold","bold":true},"\n",{"text":"Felder.position (","bold":true},{"text":"=position + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Position + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.2Ausl set 3"} },{"text":",","bold":true},{"text":"=position - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Position - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.2Ausl set -3"} },{"text":") == ","bold":true},{"storage":"direktzugriffsspeicher:v2daten","nbt":"\"EigDiZS.2Position\"","color":"gold","bold":true},"\n",{"text":"Felder.position[","bold":true},{"score":{"name":"VarDiZS.2Position1","objective":"PZDiZS.2Pos"},"color":"green","bold":true},{"text":"][","bold":true},{"score":{"name":"VarDiZS.2Position2","objective":"PZDiZS.2Pos"},"color":"red","bold":true},{"text":"] == ","bold":true},{"score":{"name":"@s","objective":"PZDiZS.2Pos"},"color":"dark_purple","bold":true},"\n",{"text":"Felder[","bold":true},{"score":{"name":"VarDiZS.2Position1","objective":"PZDiZS.2Pos"},"color":"green","bold":true},{"text":"][","bold":true},{"score":{"name":"VarDiZS.2Position2","objective":"PZDiZS.2Pos"},"color":"red","bold":true},{"text":"] (","bold":true},{"text":"=wert + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Wert + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.2Ausl set 4"} },{"text":",","bold":true},{"text":"=wert - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Wert - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.2Ausl set -4"} },{"text":") == ","bold":true},{"score":{"name":"VarDiZS.2Wert","objective":"PZDiZS.2Pos"},"color":"dark_purple","bold":true}]

# Der Spieler erhält die Berechtigung den Auslöser erneut auszuführen und sein Wert wird auf null gesetzt.
scoreboard players enable @s PZDiZS.2Ausl
scoreboard players set @s PZDiZS.2Ausl 0
