# Das Produkt aus Eingang und Gewicht wird zur Summe addiert.
$data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".z set compute default float {type:"minecraft:add",inputs:[{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".z'},{type:"minecraft:mul",inputs:[{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".x[$(Berechnungsindex)]'},{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".w[$(Berechnungsindex)]'}]}]}

# Der Berechnungsindex wird um eins erhöht.
data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Berechnungsindex set compute default integer {type:"minecraft:add",inputs:[{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Berechnungsindex'},1]}

# Aktivierungsfunktion Sigmoid
execute if predicate {type:"minecraft:int_value_check",value:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Berechnungsindex'},test:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Laenge'} } if data storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron"{Aktivierung:"sigmoid"} run function kuenstliches_neuron:v3sigmoid

# Aktivierungsfunktion Tangens Hyperbolicus
execute if predicate {type:"minecraft:int_value_check",value:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Berechnungsindex'},test:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Laenge'} } if data storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron"{Aktivierung:"tanh"} run function kuenstliches_neuron:v3tanh

# Aktivierungsfunktion ReLU: Der Ausgang entspricht dem größeren Wert aus 0 und der gewichteten Summe.
execute if predicate {type:"minecraft:int_value_check",value:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Berechnungsindex'},test:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Laenge'} } if data storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron"{Aktivierung:"relu"} run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Ausgang set compute default float {type:"minecraft:max",inputs:[0.0,{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".z'}]}

# Aktivierungsfunktion Identität: Die gewichtete Summe wird unverändert als Ausgang übernommen.
execute if predicate {type:"minecraft:int_value_check",value:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Berechnungsindex'},test:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Laenge'} } if data storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron"{Aktivierung:"linear"} run data modify storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".Ausgang set from storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron".z

# Solange der Berechnungsindex kleiner als die Listenlänge ist, wird die Funktion erneut aufgerufen.
execute if predicate {type:"minecraft:int_value_check",value:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Berechnungsindex'},test:{max:{type:"minecraft:sub",left:{type:"minecraft:storage",storage:"kuenstliches_neuron:v3daten",path:'"EigKNeur.3Neuron".Laenge'},right:1} } } run function kuenstliches_neuron:v3berechnung with storage kuenstliches_neuron:v3daten "EigKNeur.3Neuron"
