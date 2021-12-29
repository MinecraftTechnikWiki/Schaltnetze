# Das Auslöser-Punkte-Ziel wird erstellt.
scoreboard objectives add PZZeitG.3Wert trigger ["Zeitgeber.3: ",{"text":"Wert der Variablen","bold":true}]

# Die Variablen werden mit den entsprechenden Werten gesetzt.
scoreboard players set VarZeitG.3Variable PZZeitG.3Wert 1
scoreboard players set VarZeitG.3Schritt PZZeitG.3Wert 1
scoreboard players set VarZeitG.3Zaehlen PZZeitG.3Wert 0

# Die Bossleiste für den Countdown wird erstellt und mit violett ausgestattet und für alle Spieler in einem Umkreis von 25 Metern sichtbar gemacht.
bossbar add zeitgeber:v3zaehler ["",{"text":"runterzaehlen(var,20) == ","color":"gray","bold":true},{"text":"0","color":"dark_purple","bold":true}]
bossbar set zeitgeber:v3zaehler color red
bossbar set zeitgeber:v3zaehler players @a[distance=..15]
bossbar set zeitgeber:v3zaehler max 1
