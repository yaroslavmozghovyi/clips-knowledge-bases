(deftemplate symptom (slot id))
(deftemplate found (slot nutrient))
(deffacts garden
 (symptom (id short-roots))
 (symptom (id purple)))
(defrule check-nitrogen
 (symptom (id stunted|pale-yellow|red-brown-edges))
 (not (found (nutrient nitrogen)))
 =>
 (assert (found (nutrient nitrogen)))
 (printout t "Possible deficiency: nitrogen" crlf))
(defrule check-phosphorus
 (symptom (id short-roots|thin-stalk|purple|late))
 (not (found (nutrient phosphorus)))
 =>
 (assert (found (nutrient phosphorus)))
 (printout t "Possible deficiency: phosphorus" crlf))
(defrule check-potassium
 (symptom (id scorched|weak-stems|shrivelled))
 (not (found (nutrient potassium)))
 =>
 (assert (found (nutrient potassium)))
 (printout t "Possible deficiency: potassium" crlf))
