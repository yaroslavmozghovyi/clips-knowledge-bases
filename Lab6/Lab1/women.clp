(defrule find-women
 ?p <- (person (sex female))
 => (printout t (implode$ (fact-slot-value ?p name)) " "
    (fact-slot-value ?p age) crlf))
