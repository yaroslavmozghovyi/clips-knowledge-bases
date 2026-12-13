(deftemplate person (slot name) (slot age) (slot sex))
(deffacts sample
 (person (name Danylo) (age 20) (sex male))
 (person (name Marta) (age 19) (sex female)))
