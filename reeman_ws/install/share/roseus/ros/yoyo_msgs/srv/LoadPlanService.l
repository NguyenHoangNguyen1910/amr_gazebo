;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::LoadPlanService)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'LoadPlanService (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::LOADPLANSERVICE")
  (make-package "YOYO_MSGS::LOADPLANSERVICE"))
(unless (find-package "YOYO_MSGS::LOADPLANSERVICEREQUEST")
  (make-package "YOYO_MSGS::LOADPLANSERVICEREQUEST"))
(unless (find-package "YOYO_MSGS::LOADPLANSERVICERESPONSE")
  (make-package "YOYO_MSGS::LOADPLANSERVICERESPONSE"))

(in-package "ROS")



(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))


(intern "*CLEAR*" (find-package "YOYO_MSGS::LOADPLANSERVICEREQUEST"))
(shadow '*CLEAR* (find-package "YOYO_MSGS::LOADPLANSERVICEREQUEST"))
(defconstant yoyo_msgs::LoadPlanServiceRequest::*CLEAR* 0)
(intern "*LOAD*" (find-package "YOYO_MSGS::LOADPLANSERVICEREQUEST"))
(shadow '*LOAD* (find-package "YOYO_MSGS::LOADPLANSERVICEREQUEST"))
(defconstant yoyo_msgs::LoadPlanServiceRequest::*LOAD* 1)
(intern "*SETS*" (find-package "YOYO_MSGS::LOADPLANSERVICEREQUEST"))
(shadow '*SETS* (find-package "YOYO_MSGS::LOADPLANSERVICEREQUEST"))
(defconstant yoyo_msgs::LoadPlanServiceRequest::*SETS* 2)

(defun yoyo_msgs::LoadPlanServiceRequest-to-symbol (const)
  (cond
        ((= const 0) 'yoyo_msgs::LoadPlanServiceRequest::*CLEAR*)
        ((= const 1) 'yoyo_msgs::LoadPlanServiceRequest::*LOAD*)
        ((= const 2) 'yoyo_msgs::LoadPlanServiceRequest::*SETS*)
        (t nil)))

(defclass yoyo_msgs::LoadPlanServiceRequest
  :super ros::object
  :slots (_cmd _name ))

(defmethod yoyo_msgs::LoadPlanServiceRequest
  (:init
   (&key
    ((:cmd __cmd) 0)
    ((:name __name) "")
    )
   (send-super :init)
   (setq _cmd (round __cmd))
   (setq _name (string __name))
   self)
  (:cmd
   (&optional __cmd)
   (if __cmd (setq _cmd __cmd)) _cmd)
  (:name
   (&optional __name)
   (if __name (setq _name __name)) _name)
  (:serialization-length
   ()
   (+
    ;; uint8 _cmd
    1
    ;; string _name
    4 (length _name)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _cmd
       (write-byte _cmd s)
     ;; string _name
       (write-long (length _name) s) (princ _name s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _cmd
     (setq _cmd (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; string _name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(intern "*RESULT_SUCCESS*" (find-package "YOYO_MSGS::LOADPLANSERVICERESPONSE"))
(shadow '*RESULT_SUCCESS* (find-package "YOYO_MSGS::LOADPLANSERVICERESPONSE"))
(defconstant yoyo_msgs::LoadPlanServiceResponse::*RESULT_SUCCESS* 0)
(intern "*RESULT_FAIL*" (find-package "YOYO_MSGS::LOADPLANSERVICERESPONSE"))
(shadow '*RESULT_FAIL* (find-package "YOYO_MSGS::LOADPLANSERVICERESPONSE"))
(defconstant yoyo_msgs::LoadPlanServiceResponse::*RESULT_FAIL* 1)

(defun yoyo_msgs::LoadPlanServiceResponse-to-symbol (const)
  (cond
        ((= const 0) 'yoyo_msgs::LoadPlanServiceResponse::*RESULT_SUCCESS*)
        ((= const 1) 'yoyo_msgs::LoadPlanServiceResponse::*RESULT_FAIL*)
        (t nil)))

(defclass yoyo_msgs::LoadPlanServiceResponse
  :super ros::object
  :slots (_result _type _pose ))

(defmethod yoyo_msgs::LoadPlanServiceResponse
  (:init
   (&key
    ((:result __result) 0)
    ((:type __type) "")
    ((:pose __pose) (instance geometry_msgs::Pose :init))
    )
   (send-super :init)
   (setq _result (round __result))
   (setq _type (string __type))
   (setq _pose __pose)
   self)
  (:result
   (&optional __result)
   (if __result (setq _result __result)) _result)
  (:type
   (&optional __type)
   (if __type (setq _type __type)) _type)
  (:pose
   (&rest __pose)
   (if (keywordp (car __pose))
       (send* _pose __pose)
     (progn
       (if __pose (setq _pose (car __pose)))
       _pose)))
  (:serialization-length
   ()
   (+
    ;; int8 _result
    1
    ;; string _type
    4 (length _type)
    ;; geometry_msgs/Pose _pose
    (send _pose :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int8 _result
       (write-byte _result s)
     ;; string _type
       (write-long (length _type) s) (princ _type s)
     ;; geometry_msgs/Pose _pose
       (send _pose :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int8 _result
     (setq _result (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _result 127) (setq _result (- _result 256)))
   ;; string _type
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _type (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; geometry_msgs/Pose _pose
     (send _pose :deserialize buf ptr-) (incf ptr- (send _pose :serialization-length))
   ;;
   self)
  )

(defclass yoyo_msgs::LoadPlanService
  :super ros::object
  :slots ())

(setf (get yoyo_msgs::LoadPlanService :md5sum-) "0d4dca4b63bbadc6487025d0ce3293b9")
(setf (get yoyo_msgs::LoadPlanService :datatype-) "yoyo_msgs/LoadPlanService")
(setf (get yoyo_msgs::LoadPlanService :request) yoyo_msgs::LoadPlanServiceRequest)
(setf (get yoyo_msgs::LoadPlanService :response) yoyo_msgs::LoadPlanServiceResponse)

(defmethod yoyo_msgs::LoadPlanServiceRequest
  (:response () (instance yoyo_msgs::LoadPlanServiceResponse :init)))

(setf (get yoyo_msgs::LoadPlanServiceRequest :md5sum-) "0d4dca4b63bbadc6487025d0ce3293b9")
(setf (get yoyo_msgs::LoadPlanServiceRequest :datatype-) "yoyo_msgs/LoadPlanServiceRequest")
(setf (get yoyo_msgs::LoadPlanServiceRequest :definition-)
      "uint8 cmd
string name
uint8 CLEAR=0
uint8 LOAD=1
uint8 SETS=2
---
uint8 RESULT_SUCCESS=0
uint8 RESULT_FAIL=1
int8 result
string type
geometry_msgs/Pose pose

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

(setf (get yoyo_msgs::LoadPlanServiceResponse :md5sum-) "0d4dca4b63bbadc6487025d0ce3293b9")
(setf (get yoyo_msgs::LoadPlanServiceResponse :datatype-) "yoyo_msgs/LoadPlanServiceResponse")
(setf (get yoyo_msgs::LoadPlanServiceResponse :definition-)
      "uint8 cmd
string name
uint8 CLEAR=0
uint8 LOAD=1
uint8 SETS=2
---
uint8 RESULT_SUCCESS=0
uint8 RESULT_FAIL=1
int8 result
string type
geometry_msgs/Pose pose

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



(provide :yoyo_msgs/LoadPlanService "0d4dca4b63bbadc6487025d0ce3293b9")


