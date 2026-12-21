(defclass Lambertian (Material)
  ((albedo
    :initarg :albedo
    :accessor lambertian-albedo)))


(defmethod scatter ((lambertian Lambertian)
		    (ray-in Ray)
		    (rec HitRecord))

  (let* ((target (v+ (v+ (hit-recode-point rec)
		   				(hit-recode-normal rec))
		   			(random-in-unit-sphere)))
		 (scattered (make-instance 'Ray
									:origine (hit-recode-point rec)
									:direction (v- target (hit-recode-point rec)))))

		(values scattered (lambertian-albedo lambertian))))

(defclass Metal (Material)
  ((albedo
	:initarg :albedo
    :accessor metal-albedo)
;;    (fuzz
;;     :initarg :fuzz
;; 	:accessor metal-fuzz)
	))


(defun reflect (vec normal)
	(v- vec
		(v* (* 2 (v-dot vec normal))
			normal)))

(defmethod scatter ((lambertian Metal)
		    (ray-in Ray)
		    (rec HitRecord))

  (let* ((reflected (reflect (v-unit (ray-direction ray-in))
							  (hit-recode-normal rec)))
		 (scattered (make-instance 'Ray
									:origine (hit-recode-point rec)
									:direction reflected)))

    (when (> (v-dot reflected (hit-recode-normal rec)) 0)
	  (values scattered (metal-albedo lambertian)))))