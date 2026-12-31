# Das Punkte-Ziel wird erstellt.
scoreboard objectives add PZKNeur.1Ausl trigger ["Künstliches Neuron.1: ",{text:"Schaltflächenauslöser",bold:true}]

# Der Datenspeicher wird mit den Startwerten angelegt.
data merge storage kuenstliches_neuron:v1daten {EigKNeur.1Neuron:{x1:0,x2:0,w1:1.0f,w2:1.0f,bias:-1.0f,Schritt:0.1f,z:0.0f,Ausgang:0} }

# Spieler im Umkreis von 15 Blöcken erhalten einen Stock mit Verzauberungsschimmer.
give @a[distance=..15] minecraft:stick[minecraft:lore=["Wähle den Stock aus,","um das Neuron zu konfigurieren."],minecraft:custom_name={text:"Künstliches Neuron",color:"dark_purple",bold:true},minecraft:custom_data={EigKNeur.1Alle:true,EigKNeur.1Neuron:true},minecraft:enchantment_glint_override=true]
