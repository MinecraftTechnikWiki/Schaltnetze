# Das Punkte-Ziel wird erstellt.
scoreboard objectives add PZVergl.2Bool trigger ["Vergleicher.2: ",{text:"Boolescher Wert der Variablen",bold:true}]

# Der Markierer mit Wahrheitswerten für gleich, ungleich, größergleich, kleinergleich, größer und kleiner wird erstellt.
summon minecraft:marker ~ ~1 ~ {CustomName:{text:"wahr",color:"green",bold:true},Tags:["EtiVergl.2Alle","EtiVergl.2VERGLEICH"]}

# Der Markierer erhält den Wert eins, für das spätere jeweilige Ergebnis.
scoreboard players set @e[type=minecraft:marker,tag=EtiVergl.2Alle] PZVergl.2Bool 1

# Die Variablen 1 und 2 werden mit den Werten null erstellt.
scoreboard players set VarVergl.2Variable1 PZVergl.2Bool 0
scoreboard players set VarVergl.2Variable2 PZVergl.2Bool 0
