;; Auto-generated. Do not edit!


(when (boundp 'driver_msgs::QrNav)
  (if (not (find-package "DRIVER_MSGS"))
    (make-package "DRIVER_MSGS"))
  (shadow 'QrNav (find-package "DRIVER_MSGS")))
(unless (find-package "DRIVER_MSGS::QRNAV")
  (make-package "DRIVER_MSGS::QRNAV"))

(in-package "ROS")
;;//! \htmlinclude QrNav.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass driver_msgs::QrNav
  :super ros::object
  :slots (_header _front_min _back_min _orientation _control _x _y _theta ))

(defmethod driver_msgs::QrNav
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:front_min __front_min) 0)
    ((:back_min __back_min) 0)
    ((:orientation __orientation) 0)
    ((:control __control) 0)
    ((:x __x) 0)
    ((:y __y) 0)
    ((:theta __theta) 0)
    )
   (send-super :init)
   (setq _header __header)
   (setq _front_min (round __front_min))
   (setq _back_min (round __back_min))
   (setq _orientation (round __orientation))
   (setq _control (round __control))
   (setq _x (round __x))
   (setq _y (round __y))
   (setq _theta (round __theta))
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:front_min
   (&optional __front_min)
   (if __front_min (setq _front_min __front_min)) _front_min)
  (:back_min
   (&optional __back_min)
   (if __back_min (setq _back_min __back_min)) _back_min)
  (:orientation
   (&optional __orientation)
   (if __orientation (setq _orientation __orientation)) _orientation)
  (:control
   (&optional __control)
   (if __control (setq _control __control)) _control)
  (:x
   (&optional __x)
   (if __x (setq _x __x)) _x)
  (:y
   (&optional __y)
   (if __y (setq _y __y)) _y)
  (:theta
   (&optional __theta)
   (if __theta (setq _theta __theta)) _theta)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; int16 _front_min
    2
    ;; int16 _back_min
    2
    ;; int16 _orientation
    2
    ;; int16 _control
    2
    ;; int32 _x
    4
    ;; int32 _y
    4
    ;; int16 _theta
    2
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; int16 _front_min
       (write-word _front_min s)
     ;; int16 _back_min
       (write-word _back_min s)
     ;; int16 _orientation
       (write-word _orientation s)
     ;; int16 _control
       (write-word _control s)
     ;; int32 _x
       (write-long _x s)
     ;; int32 _y
       (write-long _y s)
     ;; int16 _theta
       (write-word _theta s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; int16 _front_min
     (setq _front_min (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; int16 _back_min
     (setq _back_min (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; int16 _orientation
     (setq _orientation (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; int16 _control
     (setq _control (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; int32 _x
     (setq _x (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _y
     (setq _y (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int16 _theta
     (setq _theta (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;;
   self)
  )

(setf (get driver_msgs::QrNav :md5sum-) "1688f728ec1924b704307635f54eca6b")
(setf (get driver_msgs::QrNav :datatype-) "driver_msgs/QrNav")
(setf (get driver_msgs::QrNav :definition-)
      "Header header
int16 front_min
int16 back_min
int16 orientation
int16 control
int32 x
int32 y
int16 theta
================================================================================
MSG: std_msgs/Header
# Standard metadata for higher-level stamped data types.
# This is generally used to communicate timestamped data 
# in a particular coordinate frame.
# 
# sequence ID: consecutively increasing ID 
uint32 seq
#Two-integer timestamp that is expressed as:
# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')
# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')
# time-handling sugar is provided by the client library
time stamp
#Frame this data is associated with
string frame_id

")



(provide :driver_msgs/QrNav "1688f728ec1924b704307635f54eca6b")


