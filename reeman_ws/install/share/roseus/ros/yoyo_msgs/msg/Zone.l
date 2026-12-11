;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::Zone)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'Zone (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::ZONE")
  (make-package "YOYO_MSGS::ZONE"))

(in-package "ROS")
;;//! \htmlinclude Zone.msg.html


(defclass yoyo_msgs::Zone
  :super ros::object
  :slots (_area ))

(defmethod yoyo_msgs::Zone
  (:init
   (&key
    ((:area __area) (instance yoyo_msgs::Form :init))
    )
   (send-super :init)
   (setq _area __area)
   self)
  (:area
   (&rest __area)
   (if (keywordp (car __area))
       (send* _area __area)
     (progn
       (if __area (setq _area (car __area)))
       _area)))
  (:serialization-length
   ()
   (+
    ;; yoyo_msgs/Form _area
    (send _area :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; yoyo_msgs/Form _area
       (send _area :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; yoyo_msgs/Form _area
     (send _area :deserialize buf ptr-) (incf ptr- (send _area :serialization-length))
   ;;
   self)
  )

(setf (get yoyo_msgs::Zone :md5sum-) "033c166c5de606dccad7a8a825be6a5d")
(setf (get yoyo_msgs::Zone :datatype-) "yoyo_msgs/Zone")
(setf (get yoyo_msgs::Zone :definition-)
      "yoyo_msgs/Form area         

================================================================================
MSG: yoyo_msgs/Form
geometry_msgs/Point[] form         

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

")



(provide :yoyo_msgs/Zone "033c166c5de606dccad7a8a825be6a5d")


