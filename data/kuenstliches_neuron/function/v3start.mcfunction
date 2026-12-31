# Das Punkte-Ziel wird erstellt.
scoreboard objectives add PZKNeur.3Ausl trigger ["Künstliches Neuron.3: ",{text:"Schaltflächenauslöser",bold:true}]

# Der Datenspeicher wird mit den Startwerten angelegt.
data merge storage kuenstliches_neuron:v3daten {EigKNeur.3Neuron:{x:[0.0f,0.0f],w:[1.0f,1.0f],bias:0.0f,Aktivierung:"sigmoid",Schritt:0.1f,Laenge:2,Index:0,z:0.0f,Ausgang:0.0f} }

# Spieler im Umkreis von 15 Blöcken erhalten einen Stock mit Verzauberungsschimmer.
give @a[distance=..15] minecraft:stick[minecraft:lore=["Wähle den Stock aus,","um das Neuron zu konfigurieren."],minecraft:custom_name={text:"Künstliches Neuron",color:"dark_purple",bold:true},minecraft:custom_data={EigKNeur.3Alle:true,EigKNeur.3Neuron:true},minecraft:enchantment_glint_override=true]
