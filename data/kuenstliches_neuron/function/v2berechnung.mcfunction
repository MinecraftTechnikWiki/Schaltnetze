# Das Produkt aus Eingang und Gewicht wird zur Summe addiert.
$data modify storage kuenstliches_neuron:v2daten "EigKNeur.2Neuron".z set compute default float {type:"minecraft:add",inputs:[{type:"minecraft:storage",storage:"kuenstliches_neuron:v2daten",path:'"EigKNeur.2Neuron".z'},{type:"minecraft:mul",inputs:[{type:"minecraft:storage",storage:"kuenstliches_neuron:v2daten",path:'"EigKNeur.2Neuron".x[$(Berechnungsindex)]'},{type:"minecraft:storage",storage:"kuenstliches_neuron:v2daten",path:'"EigKNeur.2Neuron".w[$(Berechnungsindex)]'}]}]}

# Der Berechnungsindex wird um eins erhöht.
data modify storage kuenstliches_neuron:v2daten "EigKNeur.2Neuron".Berechnungsindex set compute default integer {type:"minecraft:add",inputs:[{type:"minecraft:storage",storage:"kuenstliches_neuron:v2daten",path:'"EigKNeur.2Neuron".Berechnungsindex'},1]}

# Solange der Berechnungsindex kleiner als die Listenlänge ist, wird die Funktion erneut aufgerufen.
execute if predicate {type:"minecraft:int_value_check",value:{type:"minecraft:storage",storage:"kuenstliches_neuron:v2daten",path:'"EigKNeur.2Neuron".Berechnungsindex'},test:{max:{type:"minecraft:sub",left:{type:"minecraft:storage",storage:"kuenstliches_neuron:v2daten",path:'"EigKNeur.2Neuron".Laenge'},right:1} } } run function kuenstliches_neuron:v2berechnung with storage kuenstliches_neuron:v2daten "EigKNeur.2Neuron"

# Wenn der Berechnungsindex der Listenlänge entspricht, wird der Ausgang anhand der Schwellenfunktion bestimmt.
execute if predicate {type:"minecraft:int_value_check",value:{type:"minecraft:storage",storage:"kuenstliches_neuron:v2daten",path:'"EigKNeur.2Neuron".Berechnungsindex'},test:{type:"minecraft:storage",storage:"kuenstliches_neuron:v2daten",path:'"EigKNeur.2Neuron".Laenge'} } store success storage kuenstliches_neuron:v2daten "EigKNeur.2Neuron".Ausgang int 1 if predicate {type:"minecraft:float_value_check",value:{type:"minecraft:storage",storage:"kuenstliches_neuron:v2daten",path:'"EigKNeur.2Neuron".z'},test:{min:0.0} }
