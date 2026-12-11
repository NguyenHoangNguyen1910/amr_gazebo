;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::MakePlanService)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'MakePlanService (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::MAKEPLANSERVICE")
  (make-package "YOYO_MSGS::MAKEPLANSERVICE"))
(unless (find-package "YOYO_MSGS::MAKEPLANSERVICEREQUEST")
  (make-package "YOYO_MSGS::MAKEPLANSERVICEREQUEST"))
(unless (find-package "YOYO_MSGS::MAKEPLANSERVICERESPONSE")
  (make-package "YOYO_MSGS::MAKEPLANSERVICERESPONSE"))

(in-package "ROS")



(if (not (find-package "NAV_MSGS"))
  (ros::roseus-add-msgs "nav_msgs"))


(defclass yoyo_msgs::MakePlanServiceRequest
  :super ros::object
  :slots (_name ))

(defmethod yoyo_msgs::MakePlanServiceRequest
  (:init
   (&key
    ((:name __name) "")
    )
   (send-super :init)
   (setq _name (string __name))
   self)
  (:name
   (&optional __name)
   (if __name (setq _name __name)) _name)
  (:serialization-length
   ()
   (+
    ;; string _name
    4 (length _name)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _name
       (write-long (length _name) s) (princ _name s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass yoyo_msgs::MakePlanServiceResponse
  :super ros::object
  :slots (_path ))

(defmethod yoyo_msgs::MakePlanServiceResponse
  (:init
   (&key
    ((:path __path) (instance nav_msgs::Path :init))
    )
   (send-super :init)
   (setq _path __path)
   self)
  (:path
   (&rest __path)
   (if (keywordp (car __path))
       (send* _path __path)
     (progn
       (if __path (setq _path (car __path)))
       _path)))
  (:serialization-length
   ()
   (+
    ;; nav_msgs/Path _path
    (send _path :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; nav_msgs/Path _path
       (send _path :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; nav_msgs/Path _path
     (send _path :deserialize buf ptr-) (incf ptr- (send _path :serialization-length))
   ;;
   self)
  )

(defclass yoyo_msgs::MakePlanService
  :super ros::object
  :slots ())

(setf (get yoyo_msgs::MakePlanService :md5sum-) "bc56d742d5ceb4c07f2bf0ebc1698385")
(setf (get yoyo_msgs::MakePlanService :datatype-) "yoyo_msgs/MakePlanService")
(setf (get yoyo_msgs::MakePlanService :request) yoyo_msgs::MakePlanServiceRequest)
(setf (get yoyo_msgs::MakePlanService :response) yoyo_msgs::MakePlanServiceResponse)

(defmethod yoyo_msgs::MakePlanServiceRequest
  (:response () (instance yoyo_msgs::MakePlanServiceResponse :init)))

(setf (get yoyo_msgs::MakePlanServiceRequest :md5sum-) "bc56d742d5ceb4c07f2bf0ebc1698385")
(setf (get yoyo_msgs::MakePlanServiceRequest :datatype-) "yoyo_msgs/MakePlanServiceRequest")
(setf (get yoyo_msgs::MakePlanServiceRequest :definition-)
      "string name
---
nav_msgs/Path path

================================================================================
MSG: nav_msgs/Path
#An array of poses that represents a Path for a robot to follow
Header header
geometry_msgs/PoseStamped[] poses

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

================================================================================
MSG: geometry_msgs/PoseStamped
# A Pose with reference coordinate frame and timestamp
Header header
Pose pose

================================================================================
MSG: geometry_msgs/Pose
# A representation of pose in free space, composed of position and orientation. 
Point position
Quaternion orientation

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

================================================================================
MSG: geometry_msgs/Quaternion
# This represents an orientation in free space in quaternion form.

float64 x
float64 y
float64 z
float64 w
")

(setf (get yoyo_msgs::MakePlanServiceResponse :md5sum-) "bc56d742d5ceb4c07f2bf0ebc1698385")
(setf (get yoyo_msgs::MakePlanServiceResponse :datatype-) "yoyo_msgs/MakePlanServiceResponse")
(setf (get yoyo_msgs::MakePlanServiceResponse :definition-)
      "string name
---
nav_msgs/Path path

================================================================================
MSG: nav_msgs/Path
#An array of poses that represents a Path for a robot to follow
Header header
geometry_msgs/PoseStamped[] poses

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

================================================================================
MSG: geometry_msgs/PoseStamped
# A Pose with reference coordinate frame and timestamp
Header header
Pose pose

================================================================================
MSG: geometry_msgs/Pose
# A representation of pose in free space, composed of position and orientation. 
Point position
Quaternion orientation

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

================================================================================
MSG: geometry_msgs/Quaternion
# This represents an orientation in free space in quaternion form.

float64 x
float64 y
float64 z
float64 w
")



(provide :yoyo_msgs/MakePlanService "bc56d742d5ceb4c07f2bf0ebc1698385")


