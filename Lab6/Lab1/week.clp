(deffacts what-day-is-it?
 (Today is Thursday)
 (Tomorrow is Friday))
(defrule report-day
 (Today is ?d)
 => (printout t "Today is " ?d crlf))
