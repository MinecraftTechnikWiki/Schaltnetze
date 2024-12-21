# Wenn der Spieler eine der beiden Optionen für die Dimension angeklickt hat, wird die Variable für die Dimension um eins erhöht oder erniedrigt.
scoreboard players add @s[scores={PZDiZS.3Ausl=1,PZDiZS.3Dim=..1}] PZDiZS.3Dim 1
scoreboard players remove @s[scores={PZDiZS.3Ausl=-1,PZDiZS.3Dim=1..}] PZDiZS.3Dim 1

# Je nach eingestellter Dimension, wird entweder eine weitere leere Felderreihe oder eine null hinzugefügt. Umgekehrt wird eine Felderreihe oder das letzte Feld entfernt, falls man die Felderreihe kürzen möchte.
execute if entity @s[scores={PZDiZS.3Ausl=2,PZDiZS.3Dim=0}] run data modify storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder" append value []
execute if entity @s[scores={PZDiZS.3Ausl=-2,PZDiZS.3Dim=0}] run data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[-1]

execute if entity @s[scores={PZDiZS.3Ausl=2,PZDiZS.3Dim=1}] run data modify storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[] append value []
execute if entity @s[scores={PZDiZS.3Ausl=-2,PZDiZS.3Dim=1}] run data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[][-1]

execute if entity @s[scores={PZDiZS.3Ausl=2,PZDiZS.3Dim=2}] run data modify storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[][] append value 0
execute if entity @s[scores={PZDiZS.3Ausl=-2,PZDiZS.3Dim=2}] run data remove storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[][][-1]

# Die Anzahl der Felder der ersten Dimension wird ausgelesen und in zwei Variablen gespeichert. Ebenfalls wird die Anzahl der Felder der zweiten und dritten Dimension ausgelesen und in jeweils eine weitere Variable gespeichert.
execute store result score VarDiZS.3GesamtLaenge PZDiZS.3Pos store result score VarDiZS.3Dimension1 PZDiZS.3Pos store result storage direktzugriffsspeicher:v3daten "EigDiZS.3Laenge"[0] int 1 run data get storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"
execute store result score VarDiZS.3Dimension2 PZDiZS.3Pos store result storage direktzugriffsspeicher:v3daten "EigDiZS.3Laenge"[1] int 1 run data get storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[0]
execute store result score VarDiZS.3Dimension3 PZDiZS.3Pos store result storage direktzugriffsspeicher:v3daten "EigDiZS.3Laenge"[2] int 1 run data get storage direktzugriffsspeicher:v3daten "EigDiZS.3Felder"[0][0]

# Um die Gesamt-Anzahl aller Felder zu ermitteln, wird die Anzahl der ersten Dimension mal die Anzahl der zweiten Dimension multipliziert und anschließend mit der dritten Dimension multipliziert.
scoreboard players operation VarDiZS.3GesamtLaenge PZDiZS.3Pos *= VarDiZS.3Dimension2 PZDiZS.3Pos
scoreboard players operation VarDiZS.3GesamtLaenge PZDiZS.3Pos *= VarDiZS.3Dimension3 PZDiZS.3Pos

# Wenn man die Länge der Felderreihe kürzen möchte, wird geprüft ob die eingestellte Position nicht auf einem der gelöschten Feldern liegt. Falls doch, wird die Position auf null gesetzt.
execute if score @s[scores={PZDiZS.3Ausl=-2}] PZDiZS.3Pos >= VarDiZS.3GesamtLaenge PZDiZS.3Pos run scoreboard players set @s PZDiZS.3Pos 0

# Um die Länge zu erhalten, wird je nach eingestellte Dimension der entsprechende Wert übertragen.
execute if entity @s[scores={PZDiZS.3Dim=0}] run scoreboard players operation VarDiZS.3Laenge PZDiZS.3Pos = VarDiZS.3Dimension1 PZDiZS.3Pos
execute if entity @s[scores={PZDiZS.3Dim=1}] run scoreboard players operation VarDiZS.3Laenge PZDiZS.3Pos = VarDiZS.3Dimension2 PZDiZS.3Pos
execute if entity @s[scores={PZDiZS.3Dim=2}] run scoreboard players operation VarDiZS.3Laenge PZDiZS.3Pos = VarDiZS.3Dimension2 PZDiZS.3Pos

# Wenn man den Wert der Position erhöhen möchte, so wird dieser um eins erhöht, falls er jedoch größer gleich der Länge ist, wird sie auf null gesetzt.
execute if entity @s[scores={PZDiZS.3Ausl=3}] run scoreboard players add @s PZDiZS.3Pos 1
execute if score @s[scores={PZDiZS.3Ausl=3}] PZDiZS.3Pos >= VarDiZS.3GesamtLaenge PZDiZS.3Pos run scoreboard players set @s PZDiZS.3Pos 0

# Wenn man die Position verringern möchte, so wird der Wert um eins reduziert, falls jedoch der Wert kleiner null ist, wird die Position auf den Wert der Länge minus eins gesetzt.
scoreboard players remove @s[scores={PZDiZS.3Ausl=-3}] PZDiZS.3Pos 1
execute store result score @s[scores={PZDiZS.3Ausl=-3,PZDiZS.3Pos=..-1}] PZDiZS.3Pos run scoreboard players remove VarDiZS.3GesamtLaenge PZDiZS.3Pos 1
execute if score @s[scores={PZDiZS.3Ausl=-3}] PZDiZS.3Pos = VarDiZS.3GesamtLaenge PZDiZS.3Pos run scoreboard players add VarDiZS.3GesamtLaenge PZDiZS.3Pos 1

# Um drei Dimensions-Positionen zu berechnen, wird die eingestellte Position vom Spieler ausgelesen und in zwei separate Variablen gespeichert. Anschließend wird die Variable der ersten Position durch die Anzahl der dritten Dimension geteilt und das Ergebnis wird zusätzlich in einer weiteren Positions-Variable gespeichert.
execute store result score VarDiZS.3Position3 PZDiZS.3Pos run scoreboard players operation VarDiZS.3Position1 PZDiZS.3Pos = @s PZDiZS.3Pos
execute store result score VarDiZS.3Position2 PZDiZS.3Pos run scoreboard players operation VarDiZS.3Position1 PZDiZS.3Pos /= VarDiZS.3Dimension3 PZDiZS.3Pos

# Um alle drei Dimensions-Positionen in einer separaten Felderreihe speichern zu können, wird die Variable der ersten Position dividiert und ins erste Feld gespeichert. Währenddessen werden die Variablen der zweiten und dritten Position mit dem Modulus berechnet und anschließend in die anderen beiden Felder gespeichert.
execute store result storage direktzugriffsspeicher:v3daten "EigDiZS.3Position"[0] int 1 run scoreboard players operation VarDiZS.3Position1 PZDiZS.3Pos /= VarDiZS.3Dimension2 PZDiZS.3Pos
execute store result storage direktzugriffsspeicher:v3daten "EigDiZS.3Position"[1] int 1 run scoreboard players operation VarDiZS.3Position2 PZDiZS.3Pos %= VarDiZS.3Dimension2 PZDiZS.3Pos
execute store result storage direktzugriffsspeicher:v3daten "EigDiZS.3Position"[2] int 1 run scoreboard players operation VarDiZS.3Position3 PZDiZS.3Pos %= VarDiZS.3Dimension3 PZDiZS.3Pos

# Für den Aufruf der Felder-Funktion wird die Variable für aktuelle Position auf null gesetzt.
scoreboard players set VarDiZS.3AktuellePosition1 PZDiZS.3Pos 0
function direktzugriffsspeicher:v3dimension1

# Der Spieler mit dem Stock erhält eine Chat-Nachricht, mit allen Optionen für die Felderreihe.
tellraw @s ["Direktzugriffsspeicher.3:\n",{"text":"Felder == [","bold":true},{"storage":"direktzugriffsspeicher:v3daten","nbt":"\"EigDiZS.3Felder\"[]","color":"dark_purple","bold":true},{"text":"]","bold":true},"\n",{"text":"Felder.dimension (","bold":true},{"text":"=dimension + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Dimension + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.3Ausl set 1"} },{"text":",","bold":true},{"text":"=dimension - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Dimension - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.3Ausl set -1"} },{"text":") == ","bold":true},{"score":{"name":"@s","objective":"PZDiZS.3Dim"},"color":"blue","bold":true},"\n",{"text":"Felder.laenge (","bold":true},{"text":"=laenge + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Länge + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.3Ausl set 2"} },{"text":",","bold":true},{"text":"=laenge - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Länge - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.3Ausl set -2"} },{"text":") == ","bold":true},{"storage":"direktzugriffsspeicher:v3daten","nbt":"\"EigDiZS.3Laenge\"","color":"gold","bold":true},"\n",{"text":"Felder.laenge[","bold":true},{"score":{"name":"@s","objective":"PZDiZS.3Dim"},"color":"blue","bold":true},{"text":"] == ","bold":true},{"score":{"name":"VarDiZS.3Laenge","objective":"PZDiZS.3Pos"},"color":"gold","bold":true},"\n",{"text":"Felder.position (","bold":true},{"text":"=position + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Position + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.3Ausl set 3"} },{"text":",","bold":true},{"text":"=position - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Position - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.3Ausl set -3"} },{"text":") == ","bold":true},{"storage":"direktzugriffsspeicher:v3daten","nbt":"\"EigDiZS.3Position\"","color":"gold","bold":true},"\n",{"text":"Felder.position[","bold":true},{"score":{"name":"VarDiZS.3Position1","objective":"PZDiZS.3Pos"},"color":"green","bold":true},{"text":"][","bold":true},{"score":{"name":"VarDiZS.3Position2","objective":"PZDiZS.3Pos"},"color":"red","bold":true},{"text":"][","bold":true},{"score":{"name":"VarDiZS.3Position3","objective":"PZDiZS.3Pos"},"color":"blue","bold":true},{"text":"] == ","bold":true},{"score":{"name":"@s","objective":"PZDiZS.3Pos"},"color":"dark_purple","bold":true},"\n",{"text":"Felder[","bold":true},{"score":{"name":"VarDiZS.3Position1","objective":"PZDiZS.3Pos"},"color":"green","bold":true},{"text":"][","bold":true},{"score":{"name":"VarDiZS.3Position2","objective":"PZDiZS.3Pos"},"color":"red","bold":true},{"text":"][","bold":true},{"score":{"name":"VarDiZS.3Position3","objective":"PZDiZS.3Pos"},"color":"blue","bold":true},{"text":"] (","bold":true},{"text":"=wert + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Wert + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.3Ausl set 4"} },{"text":",","bold":true},{"text":"=wert - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Wert - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZDiZS.3Ausl set -4"} },{"text":") == ","bold":true},{"score":{"name":"VarDiZS.3Wert","objective":"PZDiZS.3Pos"},"color":"dark_purple","bold":true}]

# Der Spieler erhält die Berechtigung den Auslöser erneut auszuführen und sein Wert wird auf null gesetzt.
scoreboard players enable @s PZDiZS.3Ausl
scoreboard players set @s PZDiZS.3Ausl 0
