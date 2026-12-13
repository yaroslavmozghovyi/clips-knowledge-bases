(deftemplate question (slot query-string) (slot answer))
(deffacts start (node big))
(deffunction ask (?q)
 (printout t ?q " (yes/no) ")
 (bind ?v (read))
 (assert (question (query-string ?q) (answer ?v)))
 (return ?v))
(defrule big
 ?f <- (node big)
 =>
 (retract ?f)
 (bind ?v (ask "Is it very big?"))
 (if (eq ?v yes) then (assert (node neck))
 else (if (eq ?v no) then (assert (node squeak))
 else (printout t "Use yes or no. Reset to restart." crlf))))
(defrule neck
 ?f <- (node neck)
 =>
 (retract ?f)
 (bind ?v (ask "Long neck?"))
 (if (eq ?v yes) then (assert (node giraffe))
 else (if (eq ?v no) then (assert (node trunk))
 else (printout t "Use yes or no. Reset to restart." crlf))))
(defrule squeak
 ?f <- (node squeak)
 =>
 (retract ?f)
 (bind ?v (ask "Does it squeak?"))
 (if (eq ?v yes) then (assert (node mouse))
 else (if (eq ?v no) then (assert (node squirrel))
 else (printout t "Use yes or no. Reset to restart." crlf))))
(defrule trunk
 ?f <- (node trunk)
 =>
 (retract ?f)
 (bind ?v (ask "Has a trunk?"))
 (if (eq ?v yes) then (assert (node elephant))
 else (if (eq ?v no) then (assert (node water))
 else (printout t "Use yes or no. Reset to restart." crlf))))
(defrule water
 ?f <- (node water)
 =>
 (retract ?f)
 (bind ?v (ask "Likes water?"))
 (if (eq ?v yes) then (assert (node hippo))
 else (if (eq ?v no) then (assert (node rhino))
 else (printout t "Use yes or no. Reset to restart." crlf))))
(defrule conclusion
 (node ?x&giraffe|mouse|squirrel|elephant|hippo|rhino)
 => (printout t "Animal: " ?x crlf))
