;; Auto-generated. Do not edit!


(when (boundp 'driver_msgs::RangeSensorEvent)
  (if (not (find-package "DRIVER_MSGS"))
    (make-package "DRIVER_MSGS"))
  (shadow 'RangeSensorEvent (find-package "DRIVER_MSGS")))
(unless (find-package "DRIVER_MSGS::RANGESENSOREVENT")
  (make-package "DRIVER_MSGS::RANGESENSOREVENT"))

(in-package "ROS")
;;//! \htmlinclude RangeSensorEvent.msg.html


(defclass driver_msgs::RangeSensorEvent
  :super ros::object
  :slots (_ultrasound1 _ultrasound2 _ultrasound3 ))

(defmethod driver_msgs::RangeSensorEvent
  (:init
   (&key
    ((:ultrasound1 __ultrasound1) 0)
    ((:ultrasound2 __ultrasound2) 0)
    ((:ultrasound3 __ultrasound3) 0)
    )
   (send-super :init)
   (setq _ultrasound1 (round __ultrasound1))
   (setq _ultrasound2 (round __ultrasound2))
   (setq _ultrasound3 (round __ultrasound3))
   self)
  (:ultrasound1
   (&optional __ultrasound1)
   (if __ultrasound1 (setq _ultrasound1 __ultrasound1)) _ultrasound1)
  (:ultrasound2
   (&optional __ultrasound2)
   (if __ultrasound2 (setq _ultrasound2 __ultrasound2)) _ultrasound2)
  (:ultrasound3
   (&optional __ultrasound3)
   (if __ultrasound3 (setq _ultrasound3 __ultrasound3)) _ultrasound3)
  (:serialization-length
   ()
   (+
    ;; uint8 _ultrasound1
    1
    ;; uint8 _ultrasound2
    1
    ;; uint8 _ultrasound3
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _ultrasound1
       (write-byte _ultrasound1 s)
     ;; uint8 _ultrasound2
       (write-byte _ultrasound2 s)
     ;; uint8 _ultrasound3
       (write-byte _ultrasound3 s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _ultrasound1
     (setq _ultrasound1 (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _ultrasound2
     (setq _ultrasound2 (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _ultrasound3
     (setq _ultrasound3 (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get driver_msgs::RangeSensorEvent :md5sum-) "b1757666c4dbd70f12392c740c1501cc")
(setf (get driver_msgs::RangeSensorEvent :datatype-) "driver_msgs/RangeSensorEvent")
(setf (get driver_msgs::RangeSensorEvent :definition-)
      "uint8 ultrasound1
uint8 ultrasound2
uint8 ultrasound3
")



(provide :driver_msgs/RangeSensorEvent "b1757666c4dbd70f12392c740c1501cc")


