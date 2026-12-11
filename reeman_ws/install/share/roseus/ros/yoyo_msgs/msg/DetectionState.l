;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::DetectionState)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'DetectionState (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::DETECTIONSTATE")
  (make-package "YOYO_MSGS::DETECTIONSTATE"))

(in-package "ROS")
;;//! \htmlinclude DetectionState.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(intern "*COLLIDED*" (find-package "YOYO_MSGS::DETECTIONSTATE"))
(shadow '*COLLIDED* (find-package "YOYO_MSGS::DETECTIONSTATE"))
(defconstant yoyo_msgs::DetectionState::*COLLIDED* 0)
(intern "*NEAR_OBSTACLE*" (find-package "YOYO_MSGS::DETECTIONSTATE"))
(shadow '*NEAR_OBSTACLE* (find-package "YOYO_MSGS::DETECTIONSTATE"))
(defconstant yoyo_msgs::DetectionState::*NEAR_OBSTACLE* 1)
(intern "*NO_OBSTACLE*" (find-package "YOYO_MSGS::DETECTIONSTATE"))
(shadow '*NO_OBSTACLE* (find-package "YOYO_MSGS::DETECTIONSTATE"))
(defconstant yoyo_msgs::DetectionState::*NO_OBSTACLE* 2)
(intern "*ALONG_WALL*" (find-package "YOYO_MSGS::DETECTIONSTATE"))
(shadow '*ALONG_WALL* (find-package "YOYO_MSGS::DETECTIONSTATE"))
(defconstant yoyo_msgs::DetectionState::*ALONG_WALL* 0)
(intern "*AWAY_FROM_WALL*" (find-package "YOYO_MSGS::DETECTIONSTATE"))
(shadow '*AWAY_FROM_WALL* (find-package "YOYO_MSGS::DETECTIONSTATE"))
(defconstant yoyo_msgs::DetectionState::*AWAY_FROM_WALL* 1)
(intern "*NO_WALL*" (find-package "YOYO_MSGS::DETECTIONSTATE"))
(shadow '*NO_WALL* (find-package "YOYO_MSGS::DETECTIONSTATE"))
(defconstant yoyo_msgs::DetectionState::*NO_WALL* 2)

(defun yoyo_msgs::DetectionState-to-symbol (const)
  (cond
        ((= const 0) 'yoyo_msgs::DetectionState::*COLLIDED*)
        ((= const 1) 'yoyo_msgs::DetectionState::*NEAR_OBSTACLE*)
        ((= const 2) 'yoyo_msgs::DetectionState::*NO_OBSTACLE*)
        ((= const 0) 'yoyo_msgs::DetectionState::*ALONG_WALL*)
        ((= const 1) 'yoyo_msgs::DetectionState::*AWAY_FROM_WALL*)
        ((= const 2) 'yoyo_msgs::DetectionState::*NO_WALL*)
        (t nil)))

(defclass yoyo_msgs::DetectionState
  :super ros::object
  :slots (_header _heading _heading_left _heading_right _left _right _heading_range _heading_left_range _heading_right_range _left_range _right_range ))

(defmethod yoyo_msgs::DetectionState
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:heading __heading) 0)
    ((:heading_left __heading_left) 0)
    ((:heading_right __heading_right) 0)
    ((:left __left) 0)
    ((:right __right) 0)
    ((:heading_range __heading_range) 0.0)
    ((:heading_left_range __heading_left_range) 0.0)
    ((:heading_right_range __heading_right_range) 0.0)
    ((:left_range __left_range) 0.0)
    ((:right_range __right_range) 0.0)
    )
   (send-super :init)
   (setq _header __header)
   (setq _heading (round __heading))
   (setq _heading_left (round __heading_left))
   (setq _heading_right (round __heading_right))
   (setq _left (round __left))
   (setq _right (round __right))
   (setq _heading_range (float __heading_range))
   (setq _heading_left_range (float __heading_left_range))
   (setq _heading_right_range (float __heading_right_range))
   (setq _left_range (float __left_range))
   (setq _right_range (float __right_range))
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:heading
   (&optional __heading)
   (if __heading (setq _heading __heading)) _heading)
  (:heading_left
   (&optional __heading_left)
   (if __heading_left (setq _heading_left __heading_left)) _heading_left)
  (:heading_right
   (&optional __heading_right)
   (if __heading_right (setq _heading_right __heading_right)) _heading_right)
  (:left
   (&optional __left)
   (if __left (setq _left __left)) _left)
  (:right
   (&optional __right)
   (if __right (setq _right __right)) _right)
  (:heading_range
   (&optional __heading_range)
   (if __heading_range (setq _heading_range __heading_range)) _heading_range)
  (:heading_left_range
   (&optional __heading_left_range)
   (if __heading_left_range (setq _heading_left_range __heading_left_range)) _heading_left_range)
  (:heading_right_range
   (&optional __heading_right_range)
   (if __heading_right_range (setq _heading_right_range __heading_right_range)) _heading_right_range)
  (:left_range
   (&optional __left_range)
   (if __left_range (setq _left_range __left_range)) _left_range)
  (:right_range
   (&optional __right_range)
   (if __right_range (setq _right_range __right_range)) _right_range)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; uint8 _heading
    1
    ;; uint8 _heading_left
    1
    ;; uint8 _heading_right
    1
    ;; uint8 _left
    1
    ;; uint8 _right
    1
    ;; float32 _heading_range
    4
    ;; float32 _heading_left_range
    4
    ;; float32 _heading_right_range
    4
    ;; float32 _left_range
    4
    ;; float32 _right_range
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; uint8 _heading
       (write-byte _heading s)
     ;; uint8 _heading_left
       (write-byte _heading_left s)
     ;; uint8 _heading_right
       (write-byte _heading_right s)
     ;; uint8 _left
       (write-byte _left s)
     ;; uint8 _right
       (write-byte _right s)
     ;; float32 _heading_range
       (sys::poke _heading_range (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _heading_left_range
       (sys::poke _heading_left_range (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _heading_right_range
       (sys::poke _heading_right_range (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _left_range
       (sys::poke _left_range (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _right_range
       (sys::poke _right_range (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; uint8 _heading
     (setq _heading (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _heading_left
     (setq _heading_left (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _heading_right
     (setq _heading_right (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _left
     (setq _left (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _right
     (setq _right (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; float32 _heading_range
     (setq _heading_range (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _heading_left_range
     (setq _heading_left_range (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _heading_right_range
     (setq _heading_right_range (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _left_range
     (setq _left_range (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _right_range
     (setq _right_range (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get yoyo_msgs::DetectionState :md5sum-) "5e6396829fd0b0f0fb5d54f399343fd9")
(setf (get yoyo_msgs::DetectionState :datatype-) "yoyo_msgs/DetectionState")
(setf (get yoyo_msgs::DetectionState :definition-)
      "# 前方传感器信息
# 接触到障碍物
uint8 COLLIDED = 0
# 靠近障碍物
uint8 NEAR_OBSTACLE = 1
uint8 NO_OBSTACLE = 2

# 侧方传感器信息
uint8 ALONG_WALL = 0
uint8 AWAY_FROM_WALL = 1
uint8 NO_WALL = 2

Header header
uint8 heading
uint8 heading_left
uint8 heading_right
uint8 left
uint8 right

float32 heading_range
float32 heading_left_range
float32 heading_right_range
float32 left_range
float32 right_range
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



(provide :yoyo_msgs/DetectionState "5e6396829fd0b0f0fb5d54f399343fd9")


