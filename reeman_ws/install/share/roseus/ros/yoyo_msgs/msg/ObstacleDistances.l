;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::ObstacleDistances)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'ObstacleDistances (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::OBSTACLEDISTANCES")
  (make-package "YOYO_MSGS::OBSTACLEDISTANCES"))

(in-package "ROS")
;;//! \htmlinclude ObstacleDistances.msg.html


(defclass yoyo_msgs::ObstacleDistances
  :super ros::object
  :slots (_obs _obsDouble ))

(defmethod yoyo_msgs::ObstacleDistances
  (:init
   (&key
    ((:obs __obs) (make-array 0 :initial-element 0 :element-type :char))
    ((:obsDouble __obsDouble) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _obs __obs)
   (setq _obsDouble __obsDouble)
   self)
  (:obs
   (&optional __obs)
   (if __obs (setq _obs __obs)) _obs)
  (:obsDouble
   (&optional __obsDouble)
   (if __obsDouble (setq _obsDouble __obsDouble)) _obsDouble)
  (:serialization-length
   ()
   (+
    ;; uint8[] _obs
    (* 1    (length _obs)) 4
    ;; float64[] _obsDouble
    (* 8    (length _obsDouble)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8[] _obs
     (write-long (length _obs) s)
     (princ _obs s)
     ;; float64[] _obsDouble
     (write-long (length _obsDouble) s)
     (dotimes (i (length _obsDouble))
       (sys::poke (elt _obsDouble i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8[] _obs
   (let ((n (sys::peek buf ptr- :integer))) (incf ptr- 4)
     (setq _obs (make-array n :element-type :char))
     (replace _obs buf :start2 ptr-) (incf ptr- n))
   ;; float64[] _obsDouble
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _obsDouble (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _obsDouble i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;;
   self)
  )

(setf (get yoyo_msgs::ObstacleDistances :md5sum-) "489a600fa70f7218e394297e3ec058d2")
(setf (get yoyo_msgs::ObstacleDistances :datatype-) "yoyo_msgs/ObstacleDistances")
(setf (get yoyo_msgs::ObstacleDistances :definition-)
      "# The nearesr obstacles distance array, in every 10 degree distrit, from -90 to 90 degree
uint8[] obs
float64[] obsDouble
")



(provide :yoyo_msgs/ObstacleDistances "489a600fa70f7218e394297e3ec058d2")


