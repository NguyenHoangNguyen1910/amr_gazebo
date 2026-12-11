;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::Reloc)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'Reloc (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::RELOC")
  (make-package "YOYO_MSGS::RELOC"))

(in-package "ROS")
;;//! \htmlinclude Reloc.msg.html


(defclass yoyo_msgs::Reloc
  :super ros::object
  :slots (_x _y _z ))

(defmethod yoyo_msgs::Reloc
  (:init
   (&key
    ((:x __x) 0.0)
    ((:y __y) 0.0)
    ((:z __z) 0.0)
    )
   (send-super :init)
   (setq _x (float __x))
   (setq _y (float __y))
   (setq _z (float __z))
   self)
  (:x
   (&optional __x)
   (if __x (setq _x __x)) _x)
  (:y
   (&optional __y)
   (if __y (setq _y __y)) _y)
  (:z
   (&optional __z)
   (if __z (setq _z __z)) _z)
  (:serialization-length
   ()
   (+
    ;; float64 _x
    8
    ;; float64 _y
    8
    ;; float64 _z
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _x
       (sys::poke _x (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _y
       (sys::poke _y (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _z
       (sys::poke _z (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _x
     (setq _x (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _y
     (setq _y (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _z
     (setq _z (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get yoyo_msgs::Reloc :md5sum-) "4a842b65f413084dc2b10fb484ea7f17")
(setf (get yoyo_msgs::Reloc :datatype-) "yoyo_msgs/Reloc")
(setf (get yoyo_msgs::Reloc :definition-)
      "float64 x
float64 y
float64 z
")



(provide :yoyo_msgs/Reloc "4a842b65f413084dc2b10fb484ea7f17")


