;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::RecordPlanService)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'RecordPlanService (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::RECORDPLANSERVICE")
  (make-package "YOYO_MSGS::RECORDPLANSERVICE"))
(unless (find-package "YOYO_MSGS::RECORDPLANSERVICEREQUEST")
  (make-package "YOYO_MSGS::RECORDPLANSERVICEREQUEST"))
(unless (find-package "YOYO_MSGS::RECORDPLANSERVICERESPONSE")
  (make-package "YOYO_MSGS::RECORDPLANSERVICERESPONSE"))

(in-package "ROS")





(intern "*START_RECORD*" (find-package "YOYO_MSGS::RECORDPLANSERVICEREQUEST"))
(shadow '*START_RECORD* (find-package "YOYO_MSGS::RECORDPLANSERVICEREQUEST"))
(defconstant yoyo_msgs::RecordPlanServiceRequest::*START_RECORD* 0)
(intern "*STOP_RECORD*" (find-package "YOYO_MSGS::RECORDPLANSERVICEREQUEST"))
(shadow '*STOP_RECORD* (find-package "YOYO_MSGS::RECORDPLANSERVICEREQUEST"))
(defconstant yoyo_msgs::RecordPlanServiceRequest::*STOP_RECORD* 1)

(defun yoyo_msgs::RecordPlanServiceRequest-to-symbol (const)
  (cond
        ((= const 0) 'yoyo_msgs::RecordPlanServiceRequest::*START_RECORD*)
        ((= const 1) 'yoyo_msgs::RecordPlanServiceRequest::*STOP_RECORD*)
        (t nil)))

(defclass yoyo_msgs::RecordPlanServiceRequest
  :super ros::object
  :slots (_cmd ))

(defmethod yoyo_msgs::RecordPlanServiceRequest
  (:init
   (&key
    ((:cmd __cmd) 0)
    )
   (send-super :init)
   (setq _cmd (round __cmd))
   self)
  (:cmd
   (&optional __cmd)
   (if __cmd (setq _cmd __cmd)) _cmd)
  (:serialization-length
   ()
   (+
    ;; uint8 _cmd
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _cmd
       (write-byte _cmd s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _cmd
     (setq _cmd (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(intern "*RESULT_SUCCESS*" (find-package "YOYO_MSGS::RECORDPLANSERVICERESPONSE"))
(shadow '*RESULT_SUCCESS* (find-package "YOYO_MSGS::RECORDPLANSERVICERESPONSE"))
(defconstant yoyo_msgs::RecordPlanServiceResponse::*RESULT_SUCCESS* 0)
(intern "*RESULT_FAIL*" (find-package "YOYO_MSGS::RECORDPLANSERVICERESPONSE"))
(shadow '*RESULT_FAIL* (find-package "YOYO_MSGS::RECORDPLANSERVICERESPONSE"))
(defconstant yoyo_msgs::RecordPlanServiceResponse::*RESULT_FAIL* 1)

(defun yoyo_msgs::RecordPlanServiceResponse-to-symbol (const)
  (cond
        ((= const 0) 'yoyo_msgs::RecordPlanServiceResponse::*RESULT_SUCCESS*)
        ((= const 1) 'yoyo_msgs::RecordPlanServiceResponse::*RESULT_FAIL*)
        (t nil)))

(defclass yoyo_msgs::RecordPlanServiceResponse
  :super ros::object
  :slots (_result ))

(defmethod yoyo_msgs::RecordPlanServiceResponse
  (:init
   (&key
    ((:result __result) 0)
    )
   (send-super :init)
   (setq _result (round __result))
   self)
  (:result
   (&optional __result)
   (if __result (setq _result __result)) _result)
  (:serialization-length
   ()
   (+
    ;; uint8 _result
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _result
       (write-byte _result s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _result
     (setq _result (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(defclass yoyo_msgs::RecordPlanService
  :super ros::object
  :slots ())

(setf (get yoyo_msgs::RecordPlanService :md5sum-) "7f148b4c1494e00c82c97beb738a2a86")
(setf (get yoyo_msgs::RecordPlanService :datatype-) "yoyo_msgs/RecordPlanService")
(setf (get yoyo_msgs::RecordPlanService :request) yoyo_msgs::RecordPlanServiceRequest)
(setf (get yoyo_msgs::RecordPlanService :response) yoyo_msgs::RecordPlanServiceResponse)

(defmethod yoyo_msgs::RecordPlanServiceRequest
  (:response () (instance yoyo_msgs::RecordPlanServiceResponse :init)))

(setf (get yoyo_msgs::RecordPlanServiceRequest :md5sum-) "7f148b4c1494e00c82c97beb738a2a86")
(setf (get yoyo_msgs::RecordPlanServiceRequest :datatype-) "yoyo_msgs/RecordPlanServiceRequest")
(setf (get yoyo_msgs::RecordPlanServiceRequest :definition-)
      "uint8 cmd
uint8 START_RECORD=0
uint8 STOP_RECORD=1
---
# Result code defintions
uint8 RESULT_SUCCESS=0
uint8 RESULT_FAIL=1
uint8 result
")

(setf (get yoyo_msgs::RecordPlanServiceResponse :md5sum-) "7f148b4c1494e00c82c97beb738a2a86")
(setf (get yoyo_msgs::RecordPlanServiceResponse :datatype-) "yoyo_msgs/RecordPlanServiceResponse")
(setf (get yoyo_msgs::RecordPlanServiceResponse :definition-)
      "uint8 cmd
uint8 START_RECORD=0
uint8 STOP_RECORD=1
---
# Result code defintions
uint8 RESULT_SUCCESS=0
uint8 RESULT_FAIL=1
uint8 result
")



(provide :yoyo_msgs/RecordPlanService "7f148b4c1494e00c82c97beb738a2a86")


