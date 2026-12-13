(defrule find-men
 ?p <- (person (sex male))
 => (printout t (implode$ (fact-slot-value ?p name)) " "
    (fact-slot-value ?p age) crlf))
