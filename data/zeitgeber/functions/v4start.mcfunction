# Das Auslöser-Punkte-Ziel wird erstellt.
scoreboard objectives add PZZeitG.4Wert trigger ["Zeitgeber.4: ",{"text":"Wert der Variablen","bold":true}]

# Die Variablen werden mit den entsprechenden Werten gesetzt.
scoreboard players set VarZeitG.4Variable PZZeitG.4Wert 1
scoreboard players set VarZeitG.4Schritt PZZeitG.4Wert 1
scoreboard players set VarZeitG.4Zaehlen PZZeitG.4Wert 0

# Die Bossleiste für den Countdown wird erstellt und mit violett ausgestattet und für alle Spieler in einem Umkreis von 25 Metern sichtbar gemacht.
bossbar add zeitgeber:v4zaehler ["",{"text":"runterzaehlen(var,20) == ","color":"gray","bold":true},{"text":"0","color":"dark_purple","bold":true}]
bossbar set zeitgeber:v4zaehler color red
bossbar set zeitgeber:v4zaehler players @a[distance=..15]
bossbar set zeitgeber:v4zaehler max 1

data merge storage zeitgeber:v4zaehler {EigZeitG.4Zaehlen:'["",{"text":"runterzaehlen(var,20) == ","color":"gray","bold":true},{"score":{"name":"VarZeitG.4Zaehlen","objective":"PZZeitG.4Wert"},"color":"dark_purple","bold":true}]'}

summon minecraft:marker ~ ~ ~ {CustomName:'{"text":"falsch","color":"red","bold":true}',Tags:["EtiZeitG.4Alle","EtiZeitG.4Bool"]}
