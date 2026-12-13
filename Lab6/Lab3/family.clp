(deffacts home (family Tom Susan John))
(defrule list-family
 (family ?f ?m ?s)
 =>
 (printout t "The father of " ?s " is " ?f "." crlf)
 (printout t "The mother of " ?s " is " ?m "." crlf)
 (printout t "The parents of " ?s " are " ?f " and " ?m "." crlf)
 (printout t ?f " is a father." crlf)
 (printout t ?m " is a mother." crlf)
 (printout t ?s " is a son." crlf)
 (printout t ?f " is a male." crlf)
 (printout t ?m " is a female." crlf)
 (printout t ?s " is a male." crlf)
)
