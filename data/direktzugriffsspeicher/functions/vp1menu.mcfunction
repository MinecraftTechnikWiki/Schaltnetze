# Wenn der Spieler Gegenstände im Inventar hat, die vom Menü der Güterlore stammen, werden sie entfernt
execute at @s run clear @a[distance=..10] #direktzugriffsspeicher:vp1menu_gegenstand{display:{Lore:['"Klicke auf den Gegenstand"']} } 64

# Wenn der Gegenstand für das Neuerzeugen aller Felder angeklickt wurde, wird die Felder-Erzeugen-Funktion geladen
execute as @s[nbt=!{Items:[{Slot:11b}]}] run function direktzugriffsspeicher:vp1menu_felder_erzeugen

# Wenn einer der Gegenstände für die Feldanzahl angeklickt wurde, so erhält die Güterlore ein Etikett, wodurch die Feldanzahl-Option-Funktion geladen wird
tag @s[nbt=!{Items:[{Slot:3b}]}] add EtiDiZS.p1FeldAnzahlAnheben
tag @s[nbt=!{Items:[{Slot:12b}]}] add EtiDiZS.p1FeldAnzahlAusgeben
tag @s[nbt=!{Items:[{Slot:21b}]}] add EtiDiZS.p1FeldAnzahlVerringern
execute unless entity @s[tag=!EtiDiZS.p1FeldAnzahlAnheben,tag=!EtiDiZS.p1FeldAnzahlAusgeben,tag=!EtiDiZS.p1FeldAnzahlVerringern] run function direktzugriffsspeicher:vp1menu_felder

# Wenn einer der Gegenstände für die Position angeklickt wurde, so erhält die Güterlore ein Etikett, wodurch die Position-Option-Funktion geladen wird
tag @s[nbt=!{Items:[{Slot:4b}]}] add EtiDiZS.p1PositionAufsteigen
tag @s[nbt=!{Items:[{Slot:13b}]}] add EtiDiZS.p1PositionAusgeben
tag @s[nbt=!{Items:[{Slot:22b}]}] add EtiDiZS.p1PositionAbsteigen
execute unless entity @s[tag=!EtiDiZS.p1PositionAufsteigen,tag=!EtiDiZS.p1PositionAusgeben,tag=!EtiDiZS.p1PositionAbsteigen] run function direktzugriffsspeicher:vp1menu_position

# Wenn einer der Gegenstände für die Wertangabe angeklickt wurde, so erhält die Güterlore ein Etikett, wodurch die Wert-Option-Funktion geladen wird
tag @s[nbt=!{Items:[{Slot:5b}]}] add EtiDiZS.p1WertAnheben
tag @s[nbt=!{Items:[{Slot:14b}]}] add EtiDiZS.p1WertAusgeben
tag @s[nbt=!{Items:[{Slot:23b}]}] add EtiDiZS.p1WertVerringern
execute unless entity @s[tag=!EtiDiZS.p1WertAnheben,tag=!EtiDiZS.p1WertAusgeben,tag=!EtiDiZS.p1WertVerringern] run function direktzugriffsspeicher:vp1menu_wert

# Wenn der Gegenstand für das Ausgeben aller Werte der Felder angeklickt wurde, wird die Werte-Funktion geladen
execute as @s[nbt=!{Items:[{Slot:15b}]},scores={PZDiZS.p1Pos=1..}] run function direktzugriffsspeicher:vp1menu_werte
