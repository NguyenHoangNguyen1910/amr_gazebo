;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::AgvTagPose)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'AgvTagPose (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::AGVTAGPOSE")
  (make-package "YOYO_MSGS::AGVTAGPOSE"))

(in-package "ROS")
;;//! \htmlinclude AgvTagPose.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass yoyo_msgs::AgvTagPose
  :super ros::object
  :slots (_header _dis_x _dis_y _angle _tag ))

(defmethod yoyo_msgs::AgvTagPose
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:dis_x __dis_x) 0.0)
    ((:dis_y __dis_y) 0.0)
    ((:angle __angle) 0.0)
    ((:tag __tag) "")
    )
   (send-super :init)
   (setq _header __header)
   (setq _dis_x (float __dis_x))
   (setq _dis_y (float __dis_y))
   (setq _angle (float __angle))
   (setq _tag (string __tag))
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:dis_x
   (&optional __dis_x)
   (if __dis_x (setq _dis_x __dis_x)) _dis_x)
  (:dis_y
   (&optional __dis_y)
   (if __dis_y (setq _dis_y __dis_y)) _dis_y)
  (:angle
   (&optional __angle)
   (if __angle (setq _angle __angle)) _angle)
  (:tag
   (&optional __tag)
   (if __tag (setq _tag __tag)) _tag)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; float32 _dis_x
    4
    ;; float32 _dis_y
    4
    ;; float32 _angle
    4
    ;; string _tag
    4 (length _tag)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; float32 _dis_x
       (sys::poke _dis_x (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _dis_y
       (sys::poke _dis_y (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _angle
       (sys::poke _angle (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; string _tag
       (write-long (length _tag) s) (princ _tag s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; float32 _dis_x
     (setq _dis_x (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _dis_y
     (setq _dis_y (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _angle
     (setq _angle (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; string _tag
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _tag (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get yoyo_msgs::AgvTagPose :md5sum-) "069b9d953be86a68d04af77e2207e8e0")
(setf (get yoyo_msgs::AgvTagPose :datatype-) "yoyo_msgs/AgvTagPose")
(setf (get yoyo_msgs::AgvTagPose :definition-)
      "std_msgs/Header header
float32 dis_x
float32 dis_y
float32 angle
string tag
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



(provide :yoyo_msgs/AgvTagPose "069b9d953be86a68d04af77e2207e8e0")


