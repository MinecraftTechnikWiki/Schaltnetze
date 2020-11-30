# Wenn der Spieler Gegenstände im Inventar hat, die vom Menü der Güterlore stammen, werden sie entfernt
execute at @s run clear @a[distance=..10] #direktzugriffsspeicher:vp3menu_gegenstand{display:{Lore:['"Klicke auf den Gegenstand"']} } 64

# Wenn der Gegenstand für das Neuerzeugen aller Felder angeklickt wurde, wird die Felder-Erzeugen-Funktion geladen
execute as @s[nbt=!{Items:[{Slot:10b}]}] run function direktzugriffsspeicher:vp3menu_felder_erzeugen

# Wenn einer der Gegenstände für die Feldanzahl angeklickt wurde, so erhält die Güterlore ein Etikett, wodurch die Feldanzahl-Option-Funktion geladen wird
tag @s[nbt=!{Items:[{Slot:2b}]}] add EtiDiZS.p3FeldAnzahlDimension1Anheben
tag @s[nbt=!{Items:[{Slot:11b}]}] add EtiDiZS.p3FeldAnzahlDimension1Ausgeben
tag @s[nbt=!{Items:[{Slot:20b}]}] add EtiDiZS.p3FeldAnzahlDimension1Verringern
execute unless entity @s[tag=!EtiDiZS.p3FeldAnzahlDimension1Anheben,tag=!EtiDiZS.p3FeldAnzahlDimension1Ausgeben,tag=!EtiDiZS.p3FeldAnzahlDimension1Verringern] run function direktzugriffsspeicher:vp3menu_feld_dimension_1

# Wenn einer der Gegenstände für die Feldanzahl angeklickt wurde, so erhält die Güterlore ein Etikett, wodurch die Feldanzahl-Option-Funktion geladen wird
tag @s[nbt=!{Items:[{Slot:3b}]}] add EtiDiZS.p3FeldAnzahlDimension2Anheben
tag @s[nbt=!{Items:[{Slot:12b}]}] add EtiDiZS.p3FeldAnzahlDimension2Ausgeben
tag @s[nbt=!{Items:[{Slot:21b}]}] add EtiDiZS.p3FeldAnzahlDimension2Verringern
execute unless entity @s[tag=!EtiDiZS.p3FeldAnzahlDimension2Anheben,tag=!EtiDiZS.p3FeldAnzahlDimension2Ausgeben,tag=!EtiDiZS.p3FeldAnzahlDimension2Verringern] run function direktzugriffsspeicher:vp3menu_feld_dimension_2

# Wenn einer der Gegenstände für die Feldanzahl angeklickt wurde, so erhält die Güterlore ein Etikett, wodurch die Feldanzahl-Option-Funktion geladen wird
tag @s[nbt=!{Items:[{Slot:4b}]}] add EtiDiZS.p3FeldAnzahlDimension3Anheben
tag @s[nbt=!{Items:[{Slot:13b}]}] add EtiDiZS.p3FeldAnzahlDimension3Ausgeben
tag @s[nbt=!{Items:[{Slot:22b}]}] add EtiDiZS.p3FeldAnzahlDimension3Verringern
execute unless entity @s[tag=!EtiDiZS.p3FeldAnzahlDimension3Anheben,tag=!EtiDiZS.p3FeldAnzahlDimension3Ausgeben,tag=!EtiDiZS.p3FeldAnzahlDimension3Verringern] run function direktzugriffsspeicher:vp3menu_feld_dimension_3

# Wenn einer der Gegenstände für die Position angeklickt wurde, so erhält die Güterlore ein Etikett, wodurch die Position-Option-Funktion geladen wird
tag @s[nbt=!{Items:[{Slot:5b}]}] add EtiDiZS.p3PositionAufsteigen
tag @s[nbt=!{Items:[{Slot:14b}]}] add EtiDiZS.p3PositionAusgeben
tag @s[nbt=!{Items:[{Slot:23b}]}] add EtiDiZS.p3PositionAbsteigen
execute unless entity @s[tag=!EtiDiZS.p3PositionAufsteigen,tag=!EtiDiZS.p3PositionAusgeben,tag=!EtiDiZS.p3PositionAbsteigen] run function direktzugriffsspeicher:vp3menu_position

# Wenn einer der Gegenstände für die Wertangabe angeklickt wurde, so erhält die Güterlore ein Etikett, wodurch die Wert-Option-Funktion geladen wird
tag @s[nbt=!{Items:[{Slot:6b}]}] add EtiDiZS.p3WertAnheben
tag @s[nbt=!{Items:[{Slot:15b}]}] add EtiDiZS.p3WertAusgeben
tag @s[nbt=!{Items:[{Slot:24b}]}] add EtiDiZS.p3WertVerringern
execute unless entity @s[tag=!EtiDiZS.p3WertAnheben,tag=!EtiDiZS.p3WertAusgeben,tag=!EtiDiZS.p3WertVerringern] run function direktzugriffsspeicher:vp3menu_wert

# Wenn der Gegenstand für das Ausgeben aller Werte der Felder angeklickt wurde, wird die Werte-Funktion geladen
execute as @s[nbt=!{Items:[{Slot:16b}]},scores={PZDiZS.p3Felder=1..}] run function direktzugriffsspeicher:vp3menu_werte
