# Die Listen werden gemeinsam verlängert.
execute if entity @s[scores={PZKNeur.3Ausl=1}] run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".x append value 0.0f
execute if entity @s[scores={PZKNeur.3Ausl=1}] run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".w append value 1.0f

# Die Listen werden gemeinsam gekürzt, sofern mindestens zwei Einträge vorhanden sind.
execute if entity @s[scores={PZKNeur.3Ausl=-1}] if predicate {type:"minecraft:int_value_check",value:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Laenge'},test:{min:2} } run data remove storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".x[-1]
execute if entity @s[scores={PZKNeur.3Ausl=-1}] if predicate {type:"minecraft:int_value_check",value:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Laenge'},test:{min:2} } run data remove storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".w[-1]

# Die aktuelle Listenlänge wird aus der Eingangsliste ausgelesen.
execute store result storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Laenge int 1 run data get storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".x

# Der Index wird erhöht und auf den gültigen Listenbereich begrenzt.
execute if entity @s[scores={PZKNeur.3Ausl=2}] run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Index set compute default integer {type:"minecraft:floor_mod",left:{type:"minecraft:add",inputs:[{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Index'},1]},right:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Laenge'} }

# Der Index wird verringert und auf den gültigen Listenbereich begrenzt.
execute if entity @s[scores={PZKNeur.3Ausl=-2}] run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Index set compute default integer {type:"minecraft:floor_mod",left:{type:"minecraft:sub",left:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Index'},right:1},right:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Laenge'} }

# Der Index wird nach einer Veränderung der Listenlänge korrigiert.
execute if entity @s[scores={PZKNeur.3Ausl=-1..1}] run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Index set compute default integer {type:"minecraft:min",inputs:[{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Index'},{type:"minecraft:sub",left:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Laenge'},right:1}]}

# Der Eingang oder das Gewicht wird für die Bearbeitung ausgewählt.
execute if entity @s[scores={PZKNeur.3Ausl=-3..3}] unless entity @s[scores={PZKNeur.3Ausl=-2..2}] run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Liste set value "x"
execute if entity @s[scores={PZKNeur.3Ausl=-4..4}] unless entity @s[scores={PZKNeur.3Ausl=-3..3}] run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Liste set value "w"

# Die Richtung der Veränderung wird festgelegt.
execute if entity @s[scores={PZKNeur.3Ausl=3..4}] run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Richtung set value 1.0f
execute if entity @s[scores={PZKNeur.3Ausl=-4..-3}] run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Richtung set value -1.0f

# Der ausgewählte Eingang oder das Gewicht wird um die Schrittweite verändert.
execute if entity @s[scores={PZKNeur.3Ausl=-4..4}] unless entity @s[scores={PZKNeur.3Ausl=-2..2}] run function kuenstliches_neuron:v3liste with storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron"

# Der Bias wird um die Schrittweite erhöht oder verringert.
execute if entity @s[scores={PZKNeur.3Ausl=5}] run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".bias set compute default float {type:"minecraft:add",inputs:[{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".bias'},{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Schritt'}]}
execute if entity @s[scores={PZKNeur.3Ausl=-5}] run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".bias set compute default float {type:"minecraft:sub",left:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".bias'},right:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Schritt'} }

# Die Schrittweite wird zwischen 0,1, 0,01 und 0,001 umgeschaltet.
execute if entity @s[scores={PZKNeur.3Ausl=6}] if data storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron"{Schritt:0.001f} store success score @s PZKNeur.3Ausl run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Schritt set value 0.1f
execute if entity @s[scores={PZKNeur.3Ausl=6}] if data storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron"{Schritt:0.1f} store success score @s PZKNeur.3Ausl run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Schritt set value 0.01f
execute if entity @s[scores={PZKNeur.3Ausl=6}] if data storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron"{Schritt:0.01f} store success score @s PZKNeur.3Ausl run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Schritt set value 0.001f

# Die Aktivierungsfunktion wird gewechselt.
execute if entity @s[scores={PZKNeur.3Ausl=8}] if data storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron"{Aktivierung:"sigmoid"} store success score @s PZKNeur.3Ausl run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Aktivierung set value "tanh"
execute if entity @s[scores={PZKNeur.3Ausl=8}] if data storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron"{Aktivierung:"tanh"} store success score @s PZKNeur.3Ausl run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Aktivierung set value "relu"
execute if entity @s[scores={PZKNeur.3Ausl=8}] if data storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron"{Aktivierung:"relu"} store success score @s PZKNeur.3Ausl run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Aktivierung set value "linear"
execute if entity @s[scores={PZKNeur.3Ausl=8}] if data storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron"{Aktivierung:"linear"} store success score @s PZKNeur.3Ausl run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Aktivierung set value "sigmoid"

# Die gewichtete Summe wird berechnet.
execute if entity @s[scores={PZKNeur.3Ausl=7}] run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".z set from storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".bias
execute if entity @s[scores={PZKNeur.3Ausl=7}] run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Berechnungsindex set value 0
execute if entity @s[scores={PZKNeur.3Ausl=7}] run function kuenstliches_neuron:v3berechnung with storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron"

# Die Einstellungen und das Ergebnis werden im Chat angezeigt.
tellraw @s ["Künstliches Neuron.3:\n",{text:"Eingänge und Gewichte:",bold:true},"\n",{text:"x == ",bold:true},{storage:"kuenstliches_neuron:v3daten",nbt:'"EigKNeur.3Neuron".x[]',color:"dark_purple",bold:true},"\n",{text:"w == ",bold:true},{storage:"kuenstliches_neuron:v3daten",nbt:'"EigKNeur.3Neuron".w[]',color:"dark_purple",bold:true},"\n",{text:"Index (",bold:true},{text:"−",color:"gray",underlined:true,hover_event:{action:"show_text",value:{text:"Tippe für Index - 1"} },click_event:{action:"run_command",command:"/trigger PZKNeur.3Ausl set -2"} },{text:" + ",color:"gray",underlined:true,hover_event:{action:"show_text",value:{text:"Tippe für Index + 1"} },click_event:{action:"run_command",command:"/trigger PZKNeur.3Ausl set 2"} },{text:") == ",bold:true},{storage:"kuenstliches_neuron:v3daten",nbt:'"EigKNeur.3Neuron".Index',color:"green",bold:true},"\n",{text:"Länge (",bold:true},{text:"−",color:"gray",underlined:true,hover_event:{action:"show_text",value:{text:"Tippe für Länge - 1"} },click_event:{action:"run_command",command:"/trigger PZKNeur.3Ausl set -1"} },{text:" + ",color:"gray",underlined:true,hover_event:{action:"show_text",value:{text:"Tippe für Länge + 1"} },click_event:{action:"run_command",command:"/trigger PZKNeur.3Ausl set 1"} },{text:") == ",bold:true},{storage:"kuenstliches_neuron:v3daten",nbt:'"EigKNeur.3Neuron".Laenge',color:"gold",bold:true},"\n","\n",{text:"Eingang (",bold:true},{text:"−",color:"gray",underlined:true,hover_event:{action:"show_text",value:{text:"Tippe für Eingang - Schrittweite"} },click_event:{action:"run_command",command:"/trigger PZKNeur.3Ausl set -3"} },{text:" + ",color:"gray",underlined:true,hover_event:{action:"show_text",value:{text:"Tippe für Eingang + Schrittweite"} },click_event:{action:"run_command",command:"/trigger PZKNeur.3Ausl set 3"} },{text:")   Gewicht (",bold:true},{text:"−",color:"gray",underlined:true,hover_event:{action:"show_text",value:{text:"Tippe für Gewicht - Schrittweite"} },click_event:{action:"run_command",command:"/trigger PZKNeur.3Ausl set -4"} },{text:" + ",color:"gray",underlined:true,hover_event:{action:"show_text",value:{text:"Tippe für Gewicht + Schrittweite"} },click_event:{action:"run_command",command:"/trigger PZKNeur.3Ausl set 4"} },{text:")",bold:true},"\n",{text:"Bias (",bold:true},{text:"−",color:"gray",underlined:true,hover_event:{action:"show_text",value:{text:"Tippe für Bias - Schrittweite"} },click_event:{action:"run_command",command:"/trigger PZKNeur.3Ausl set -5"} },{text:" + ",color:"gray",underlined:true,hover_event:{action:"show_text",value:{text:"Tippe für Bias + Schrittweite"} },click_event:{action:"run_command",command:"/trigger PZKNeur.3Ausl set 5"} },{text:") == ",bold:true},{storage:"kuenstliches_neuron:v3daten",nbt:'"EigKNeur.3Neuron".bias',color:"dark_purple",bold:true},"\n",{text:"Schrittweite == ",bold:true},{storage:"kuenstliches_neuron:v3daten",nbt:'"EigKNeur.3Neuron".Schritt',color:"gold",bold:true,underlined:true,hover_event:{action:"show_text",value:{text:"Tippe zum Umschalten der Schrittweite"} },click_event:{action:"run_command",command:"/trigger PZKNeur.3Ausl set 6"} },"\n",{text:"Aktivierung == ",bold:true},{storage:"kuenstliches_neuron:v3daten",nbt:'"EigKNeur.3Neuron".Aktivierung',color:"gold",bold:true,underlined:true,hover_event:{action:"show_text",value:{text:"Tippe zum Wechseln der Aktivierungsfunktion"} },click_event:{action:"run_command",command:"/trigger PZKNeur.3Ausl set 8"} },"\n","\n",{text:"z == ",bold:true},{storage:"kuenstliches_neuron:v3daten",nbt:'"EigKNeur.3Neuron".z',color:"gold",bold:true},"\n",{text:"Ausgang == ",bold:true},{storage:"kuenstliches_neuron:v3daten",nbt:'"EigKNeur.3Neuron".Ausgang',color:"green",bold:true},"\n","\n",{text:"[Ausgang berechnen]",color:"green",bold:true,underlined:true,hover_event:{action:"show_text",value:{text:"Tippe, um den Ausgang zu berechnen"} },click_event:{action:"run_command",command:"/trigger PZKNeur.3Ausl set 7"} }]

# Der Auslöser wird zurückgesetzt und erneut freigegeben.
scoreboard players set @s PZKNeur.3Ausl 0
scoreboard players enable @s PZKNeur.3Ausl
