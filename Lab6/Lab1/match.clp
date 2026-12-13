(defrule find-match
 ?p <- (person (name Marta Ruda) (age 19))
 => (printout t (implode$ (fact-slot-value ?p name)) " "
    (fact-slot-value ?p age) crlf))
