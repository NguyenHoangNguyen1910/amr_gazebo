;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::LaserObsv)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'LaserObsv (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::LASEROBSV")
  (make-package "YOYO_MSGS::LASEROBSV"))

(in-package "ROS")
;;//! \htmlinclude LaserObsv.msg.html


(defclass yoyo_msgs::LaserObsv
  :super ros::object
  :slots (_front_min _back_min _left_min _right_min ))

(defmethod yoyo_msgs::LaserObsv
  (:init
   (&key
    ((:front_min __front_min) 0.0)
    ((:back_min __back_min) 0.0)
    ((:left_min __left_min) 0.0)
    ((:right_min __right_min) 0.0)
    )
   (send-super :init)
   (setq _front_min (float __front_min))
   (setq _back_min (float __back_min))
   (setq _left_min (float __left_min))
   (setq _right_min (float __right_min))
   self)
  (:front_min
   (&optional __front_min)
   (if __front_min (setq _front_min __front_min)) _front_min)
  (:back_min
   (&optional __back_min)
   (if __back_min (setq _back_min __back_min)) _back_min)
  (:left_min
   (&optional __left_min)
   (if __left_min (setq _left_min __left_min)) _left_min)
  (:right_min
   (&optional __right_min)
   (if __right_min (setq _right_min __right_min)) _right_min)
  (:serialization-length
   ()
   (+
    ;; float32 _front_min
    4
    ;; float32 _back_min
    4
    ;; float32 _left_min
    4
    ;; float32 _right_min
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float32 _front_min
       (sys::poke _front_min (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _back_min
       (sys::poke _back_min (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _left_min
       (sys::poke _left_min (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _right_min
       (sys::poke _right_min (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float32 _front_min
     (setq _front_min (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _back_min
     (setq _back_min (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _left_min
     (setq _left_min (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _right_min
     (setq _right_min (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get yoyo_msgs::LaserObsv :md5sum-) "124270bdc3f351ae0c548cd7f576e8d0")
(setf (get yoyo_msgs::LaserObsv :datatype-) "yoyo_msgs/LaserObsv")
(setf (get yoyo_msgs::LaserObsv :definition-)
      "float32 front_min
float32 back_min
float32 left_min
float32 right_min
")



(provide :yoyo_msgs/LaserObsv "124270bdc3f351ae0c548cd7f576e8d0")


