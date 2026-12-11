;; Auto-generated. Do not edit!


(when (boundp 'driver_msgs::CommandNav)
  (if (not (find-package "DRIVER_MSGS"))
    (make-package "DRIVER_MSGS"))
  (shadow 'CommandNav (find-package "DRIVER_MSGS")))
(unless (find-package "DRIVER_MSGS::COMMANDNAV")
  (make-package "DRIVER_MSGS::COMMANDNAV"))

(in-package "ROS")
;;//! \htmlinclude CommandNav.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass driver_msgs::CommandNav
  :super ros::object
  :slots (_header _logo _front_min _back_min _goal_x _goal_y _goal_theta _x _y _theta _offset_x _offset_y _offset_theta ))

(defmethod driver_msgs::CommandNav
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:logo __logo) 0)
    ((:front_min __front_min) 0)
    ((:back_min __back_min) 0)
    ((:goal_x __goal_x) 0)
    ((:goal_y __goal_y) 0)
    ((:goal_theta __goal_theta) 0)
    ((:x __x) 0)
    ((:y __y) 0)
    ((:theta __theta) 0)
    ((:offset_x __offset_x) 0)
    ((:offset_y __offset_y) 0)
    ((:offset_theta __offset_theta) 0)
    )
   (send-super :init)
   (setq _header __header)
   (setq _logo (round __logo))
   (setq _front_min (round __front_min))
   (setq _back_min (round __back_min))
   (setq _goal_x (round __goal_x))
   (setq _goal_y (round __goal_y))
   (setq _goal_theta (round __goal_theta))
   (setq _x (round __x))
   (setq _y (round __y))
   (setq _theta (round __theta))
   (setq _offset_x (round __offset_x))
   (setq _offset_y (round __offset_y))
   (setq _offset_theta (round __offset_theta))
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:logo
   (&optional __logo)
   (if __logo (setq _logo __logo)) _logo)
  (:front_min
   (&optional __front_min)
   (if __front_min (setq _front_min __front_min)) _front_min)
  (:back_min
   (&optional __back_min)
   (if __back_min (setq _back_min __back_min)) _back_min)
  (:goal_x
   (&optional __goal_x)
   (if __goal_x (setq _goal_x __goal_x)) _goal_x)
  (:goal_y
   (&optional __goal_y)
   (if __goal_y (setq _goal_y __goal_y)) _goal_y)
  (:goal_theta
   (&optional __goal_theta)
   (if __goal_theta (setq _goal_theta __goal_theta)) _goal_theta)
  (:x
   (&optional __x)
   (if __x (setq _x __x)) _x)
  (:y
   (&optional __y)
   (if __y (setq _y __y)) _y)
  (:theta
   (&optional __theta)
   (if __theta (setq _theta __theta)) _theta)
  (:offset_x
   (&optional __offset_x)
   (if __offset_x (setq _offset_x __offset_x)) _offset_x)
  (:offset_y
   (&optional __offset_y)
   (if __offset_y (setq _offset_y __offset_y)) _offset_y)
  (:offset_theta
   (&optional __offset_theta)
   (if __offset_theta (setq _offset_theta __offset_theta)) _offset_theta)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; uint8 _logo
    1
    ;; int16 _front_min
    2
    ;; int16 _back_min
    2
    ;; int32 _goal_x
    4
    ;; int32 _goal_y
    4
    ;; int16 _goal_theta
    2
    ;; int32 _x
    4
    ;; int32 _y
    4
    ;; int16 _theta
    2
    ;; int32 _offset_x
    4
    ;; int32 _offset_y
    4
    ;; int16 _offset_theta
    2
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; uint8 _logo
       (write-byte _logo s)
     ;; int16 _front_min
       (write-word _front_min s)
     ;; int16 _back_min
       (write-word _back_min s)
     ;; int32 _goal_x
       (write-long _goal_x s)
     ;; int32 _goal_y
       (write-long _goal_y s)
     ;; int16 _goal_theta
       (write-word _goal_theta s)
     ;; int32 _x
       (write-long _x s)
     ;; int32 _y
       (write-long _y s)
     ;; int16 _theta
       (write-word _theta s)
     ;; int32 _offset_x
       (write-long _offset_x s)
     ;; int32 _offset_y
       (write-long _offset_y s)
     ;; int16 _offset_theta
       (write-word _offset_theta s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; uint8 _logo
     (setq _logo (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; int16 _front_min
     (setq _front_min (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; int16 _back_min
     (setq _back_min (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; int32 _goal_x
     (setq _goal_x (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _goal_y
     (setq _goal_y (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int16 _goal_theta
     (setq _goal_theta (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; int32 _x
     (setq _x (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _y
     (setq _y (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int16 _theta
     (setq _theta (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; int32 _offset_x
     (setq _offset_x (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _offset_y
     (setq _offset_y (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int16 _offset_theta
     (setq _offset_theta (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;;
   self)
  )

(setf (get driver_msgs::CommandNav :md5sum-) "a09594f8f0ea37c85b53b9fbbe78ff8e")
(setf (get driver_msgs::CommandNav :datatype-) "driver_msgs/CommandNav")
(setf (get driver_msgs::CommandNav :definition-)
      "Header header
uint8 logo
int16 front_min
int16 back_min
int32 goal_x
int32 goal_y
int16 goal_theta
int32 x
int32 y
int16 theta
int32 offset_x
int32 offset_y
int16 offset_theta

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



(provide :driver_msgs/CommandNav "a09594f8f0ea37c85b53b9fbbe78ff8e")


