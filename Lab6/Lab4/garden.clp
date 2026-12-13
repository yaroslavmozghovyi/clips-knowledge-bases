(deftemplate symptom (slot id))
(deftemplate found (slot nutrient))
(deffacts garden
 (symptom (id short-roots))
 (symptom (id purple)))
(deffunction diagnose (?n)
 (assert (found (nutrient ?n)))
 (printout t "Possible deficiency: " ?n crlf))
(defrule check-nitrogen
 (symptom (id stunted|pale-yellow|red-brown-edges))
 (not (found (nutrient nitrogen)))
 =>
 (diagnose nitrogen))
(defrule check-phosphorus
 (symptom (id short-roots|thin-stalk|purple|late))
 (not (found (nutrient phosphorus)))
 =>
 (diagnose phosphorus))
(defrule check-potassium
 (symptom (id scorched|weak-stems|shrivelled))
 (not (found (nutrient potassium)))
 =>
 (diagnose potassium))
