(defclass Sphere (Hitable)
  ((center :accessor sphere-center
	   :initarg :center)
   (radius :accessor sphere-radius
	   :initarg :radius)))


(defmethod hit ((r Ray) (obj Sphere) t-min t-max)
	(let* ((oc (v- (ray-origin r)
			(sphere-center obj)))
		(a  (v-dot (ray-direction r) (ray-direction r)))
		(b  (v-dot oc (ray-direction r)))
		(c  (- (v-dot oc oc)
			(* (sphere-radius obj) (sphere-radius obj))))
		(discriment (- (* b b)
					   (* a c))))

    (flet ((record-at (temp)
	     (when (and (< temp t-max) (> temp t-min))
	       (let* ((point (point-at-parameter temp r))
		      (normal (v* (/ 1 (sphere-radius obj))
				  (v- point (sphere-center obj)))))
		 (make-instance 'HitRecord
				:trace temp
				:point point
				:normal normal
				:material (hit-material-pointer obj))))))
      (when (> discriment 0)
	(let ((root (realpart (sqrt discriment))))
	  (or (record-at (/ (- (* -1 b) root) a))
	      (record-at (/ (+ (* -1 b) root) a))))))))

