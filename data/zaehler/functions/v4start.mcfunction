# Das Auslöser-Punktestand-Ziel wird erstellt.
scoreboard objectives add PZZaehl.4Wert trigger ["Zähler.4: ",{"text":"Wert der Variablen","bold":true}]

# Die Variablen werden mit den entsprechenden Werten gesetzt.
scoreboard players set VarZaehl.4Variable PZZaehl.4Wert 0
scoreboard players set VarZaehl.4Ergebnis PZZaehl.4Wert 0
scoreboard players set VarZaehl.4Rueckwaertszaehler PZZaehl.4Wert 0

# Die Bossleiste für den Counrdown wird erstellt und mit violett ausgestattet und für alle Spieler in einem Umkreis von 25 Metern sichtbar gemacht.
bossbar add zaehler:v4rueckwaertszaehler ["",{"text":"Rueckwaertszaehler == ","bold":true},{"score":{"name":"VarZaehl.4Rueckwaertszaehler","objective":"PZZaehl.4Wert"},"color":"dark_purple","bold":true}]
bossbar set zaehler:v4rueckwaertszaehler color purple
bossbar set zaehler:v4rueckwaertszaehler players @a[distance=..25]
