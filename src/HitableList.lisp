(defclass HitableList (Hitable)
  ((list
    :accessor hitable-list-list
    :initarg :list
    ;:type 'Hitable
    )))

(defmethod hit ((ray Ray)
		(obj Hitablelist)
		t_min
		t_max)

  (loop with closest = t_max
	with best = nil
	for child in (hitable-list-list obj)
	for rec = (hit ray child t_min closest)
	when rec
	  do (setf closest (hit-recode-trace rec)
		   best rec)
	finally (return best)))

