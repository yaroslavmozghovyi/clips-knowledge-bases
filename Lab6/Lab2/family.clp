(deftemplate relation (slot child) (slot father) (slot mother))
(deftemplate member (slot id) (slot role) (slot sex))
(deffacts home
 (relation (child John) (father Tom) (mother Susan))
 (member (id Tom) (role father) (sex male))
 (member (id Susan) (role mother) (sex female))
 (member (id John) (role son) (sex male)))
