(deftemplate person
 (multislot name)
 (slot age (type INTEGER))
 (slot sex (allowed-values male female)))
(deffacts students
 (person (name Danylo Lis) (age 20) (sex male))
 (person (name Marta Ruda) (age 19) (sex female))
 (person (name Nazar Sokil) (age 21) (sex male)))
