;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::GetPlanService)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'GetPlanService (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::GETPLANSERVICE")
  (make-package "YOYO_MSGS::GETPLANSERVICE"))
(unless (find-package "YOYO_MSGS::GETPLANSERVICEREQUEST")
  (make-package "YOYO_MSGS::GETPLANSERVICEREQUEST"))
(unless (find-package "YOYO_MSGS::GETPLANSERVICERESPONSE")
  (make-package "YOYO_MSGS::GETPLANSERVICERESPONSE"))

(in-package "ROS")



(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))


(defclass yoyo_msgs::GetPlanServiceRequest
  :super ros::object
  :slots (_name ))

(defmethod yoyo_msgs::GetPlanServiceRequest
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

(intern "*RESULT_SUCCESS*" (find-package "YOYO_MSGS::GETPLANSERVICERESPONSE"))
(shadow '*RESULT_SUCCESS* (find-package "YOYO_MSGS::GETPLANSERVICERESPONSE"))
(defconstant yoyo_msgs::GetPlanServiceResponse::*RESULT_SUCCESS* 0)
(intern "*RESULT_FAIL*" (find-package "YOYO_MSGS::GETPLANSERVICERESPONSE"))
(shadow '*RESULT_FAIL* (find-package "YOYO_MSGS::GETPLANSERVICERESPONSE"))
(defconstant yoyo_msgs::GetPlanServiceResponse::*RESULT_FAIL* 1)

(defun yoyo_msgs::GetPlanServiceResponse-to-symbol (const)
  (cond
        ((= const 0) 'yoyo_msgs::GetPlanServiceResponse::*RESULT_SUCCESS*)
        ((= const 1) 'yoyo_msgs::GetPlanServiceResponse::*RESULT_FAIL*)
        (t nil)))

(defclass yoyo_msgs::GetPlanServiceResponse
  :super ros::object
  :slots (_result _plan ))

(defmethod yoyo_msgs::GetPlanServiceResponse
  (:init
   (&key
    ((:result __result) 0)
    ((:plan __plan) (instance geometry_msgs::PoseArray :init))
    )
   (send-super :init)
   (setq _result (round __result))
   (setq _plan __plan)
   self)
  (:result
   (&optional __result)
   (if __result (setq _result __result)) _result)
  (:plan
   (&rest __plan)
   (if (keywordp (car __plan))
       (send* _plan __plan)
     (progn
       (if __plan (setq _plan (car __plan)))
       _plan)))
  (:serialization-length
   ()
   (+
    ;; uint8 _result
    1
    ;; geometry_msgs/PoseArray _plan
    (send _plan :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _result
       (write-byte _result s)
     ;; geometry_msgs/PoseArray _plan
       (send _plan :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _result
     (setq _result (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; geometry_msgs/PoseArray _plan
     (send _plan :deserialize buf ptr-) (incf ptr- (send _plan :serialization-length))
   ;;
   self)
  )

(defclass yoyo_msgs::GetPlanService
  :super ros::object
  :slots ())

(setf (get yoyo_msgs::GetPlanService :md5sum-) "c3f363ab6bc5fc79e0abf26bc3c41dee")
(setf (get yoyo_msgs::GetPlanService :datatype-) "yoyo_msgs/GetPlanService")
(setf (get yoyo_msgs::GetPlanService :request) yoyo_msgs::GetPlanServiceRequest)
(setf (get yoyo_msgs::GetPlanService :response) yoyo_msgs::GetPlanServiceResponse)

(defmethod yoyo_msgs::GetPlanServiceRequest
  (:response () (instance yoyo_msgs::GetPlanServiceResponse :init)))

(setf (get yoyo_msgs::GetPlanServiceRequest :md5sum-) "c3f363ab6bc5fc79e0abf26bc3c41dee")
(setf (get yoyo_msgs::GetPlanServiceRequest :datatype-) "yoyo_msgs/GetPlanServiceRequest")
(setf (get yoyo_msgs::GetPlanServiceRequest :definition-)
      "string name
---
# Result code defintions
uint8 RESULT_SUCCESS=0
uint8 RESULT_FAIL=1
uint8 result
geometry_msgs/PoseArray plan

================================================================================
MSG: geometry_msgs/PoseArray
# An array of poses with a header for global reference.

Header header

Pose[] poses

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

(setf (get yoyo_msgs::GetPlanServiceResponse :md5sum-) "c3f363ab6bc5fc79e0abf26bc3c41dee")
(setf (get yoyo_msgs::GetPlanServiceResponse :datatype-) "yoyo_msgs/GetPlanServiceResponse")
(setf (get yoyo_msgs::GetPlanServiceResponse :definition-)
      "string name
---
# Result code defintions
uint8 RESULT_SUCCESS=0
uint8 RESULT_FAIL=1
uint8 result
geometry_msgs/PoseArray plan

================================================================================
MSG: geometry_msgs/PoseArray
# An array of poses with a header for global reference.

Header header

Pose[] poses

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



(provide :yoyo_msgs/GetPlanService "c3f363ab6bc5fc79e0abf26bc3c41dee")


