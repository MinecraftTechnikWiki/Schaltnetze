# Wenn der Spieler Gegenstände im Inventar hat, die vom Menü der Güterlore stammen, werden sie entfernt
execute at @s run clear @a[distance=..10] #direktzugriffsspeicher:vp2menu_gegenstand{display:{Lore:['"Klicke auf den Gegenstand"']} } 64

# Wenn der Gegenstand für das Neuerzeugen aller Felder angeklickt wurde, wird die Felder-Erzeugen-Funktion geladen
execute as @s[nbt=!{Items:[{Slot:10b}]}] run function direktzugriffsspeicher:vp2menu_felder_erzeugen

# Wenn einer der Gegenstände für die Feldanzahl angeklickt wurde, so erhält die Güterlore ein Etikett, wodurch die Feldanzahl-Option-Funktion geladen wird
tag @s[nbt=!{Items:[{Slot:2b}]}] add EtiDiZS.p2FeldAnzahlDimension1Anheben
tag @s[nbt=!{Items:[{Slot:11b}]}] add EtiDiZS.p2FeldAnzahlDimension1Ausgeben
tag @s[nbt=!{Items:[{Slot:20b}]}] add EtiDiZS.p2FeldAnzahlDimension1Verringern
execute unless entity @s[tag=!EtiDiZS.p2FeldAnzahlDimension1Anheben,tag=!EtiDiZS.p2FeldAnzahlDimension1Ausgeben,tag=!EtiDiZS.p2FeldAnzahlDimension1Verringern] run function direktzugriffsspeicher:vp2menu_feld_dimension_1

# Wenn einer der Gegenstände für die Feldanzahl angeklickt wurde, so erhält die Güterlore ein Etikett, wodurch die Feldanzahl-Option-Funktion geladen wird
tag @s[nbt=!{Items:[{Slot:3b}]}] add EtiDiZS.p2FeldAnzahlDimension2Anheben
tag @s[nbt=!{Items:[{Slot:12b}]}] add EtiDiZS.p2FeldAnzahlDimension2Ausgeben
tag @s[nbt=!{Items:[{Slot:21b}]}] add EtiDiZS.p2FeldAnzahlDimension2Verringern
execute unless entity @s[tag=!EtiDiZS.p2FeldAnzahlDimension2Anheben,tag=!EtiDiZS.p2FeldAnzahlDimension2Ausgeben,tag=!EtiDiZS.p2FeldAnzahlDimension2Verringern] run function direktzugriffsspeicher:vp2menu_feld_dimension_2

# Wenn einer der Gegenstände für die Position angeklickt wurde, so erhält die Güterlore ein Etikett, wodurch die Position-Option-Funktion geladen wird
tag @s[nbt=!{Items:[{Slot:4b}]}] add EtiDiZS.p2PositionAufsteigen
tag @s[nbt=!{Items:[{Slot:13b}]}] add EtiDiZS.p2PositionAusgeben
tag @s[nbt=!{Items:[{Slot:22b}]}] add EtiDiZS.p2PositionAbsteigen
execute unless entity @s[tag=!EtiDiZS.p2PositionAufsteigen,tag=!EtiDiZS.p2PositionAusgeben,tag=!EtiDiZS.p2PositionAbsteigen] run function direktzugriffsspeicher:vp2menu_position

# Wenn einer der Gegenstände für die Wertangabe angeklickt wurde, so erhält die Güterlore ein Etikett, wodurch die Wert-Option-Funktion geladen wird
tag @s[nbt=!{Items:[{Slot:5b}]}] add EtiDiZS.p2WertAnheben
tag @s[nbt=!{Items:[{Slot:14b}]}] add EtiDiZS.p2WertAusgeben
tag @s[nbt=!{Items:[{Slot:23b}]}] add EtiDiZS.p2WertVerringern
execute unless entity @s[tag=!EtiDiZS.p2WertAnheben,tag=!EtiDiZS.p2WertAusgeben,tag=!EtiDiZS.p2WertVerringern] run function direktzugriffsspeicher:vp2menu_wert

# Wenn der Gegenstand für das Ausgeben aller Werte der Felder angeklickt wurde, wird die Werte-Funktion geladen
execute as @s[nbt=!{Items:[{Slot:15b}]},scores={PZDiZS.p2Felder=1..}] run function direktzugriffsspeicher:vp2menu_werte
