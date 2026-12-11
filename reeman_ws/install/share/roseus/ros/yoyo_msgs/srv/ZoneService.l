;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::ZoneService)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'ZoneService (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::ZONESERVICE")
  (make-package "YOYO_MSGS::ZONESERVICE"))
(unless (find-package "YOYO_MSGS::ZONESERVICEREQUEST")
  (make-package "YOYO_MSGS::ZONESERVICEREQUEST"))
(unless (find-package "YOYO_MSGS::ZONESERVICERESPONSE")
  (make-package "YOYO_MSGS::ZONESERVICERESPONSE"))

(in-package "ROS")





(defclass yoyo_msgs::ZoneServiceRequest
  :super ros::object
  :slots (_area ))

(defmethod yoyo_msgs::ZoneServiceRequest
  (:init
   (&key
    ((:area __area) (instance yoyo_msgs::Form :init))
    )
   (send-super :init)
   (setq _area __area)
   self)
  (:area
   (&rest __area)
   (if (keywordp (car __area))
       (send* _area __area)
     (progn
       (if __area (setq _area (car __area)))
       _area)))
  (:serialization-length
   ()
   (+
    ;; yoyo_msgs/Form _area
    (send _area :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; yoyo_msgs/Form _area
       (send _area :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; yoyo_msgs/Form _area
     (send _area :deserialize buf ptr-) (incf ptr- (send _area :serialization-length))
   ;;
   self)
  )

(defclass yoyo_msgs::ZoneServiceResponse
  :super ros::object
  :slots (_success _message ))

(defmethod yoyo_msgs::ZoneServiceResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass yoyo_msgs::ZoneService
  :super ros::object
  :slots ())

(setf (get yoyo_msgs::ZoneService :md5sum-) "19870cf61b287457c3149d806c54ace7")
(setf (get yoyo_msgs::ZoneService :datatype-) "yoyo_msgs/ZoneService")
(setf (get yoyo_msgs::ZoneService :request) yoyo_msgs::ZoneServiceRequest)
(setf (get yoyo_msgs::ZoneService :response) yoyo_msgs::ZoneServiceResponse)

(defmethod yoyo_msgs::ZoneServiceRequest
  (:response () (instance yoyo_msgs::ZoneServiceResponse :init)))

(setf (get yoyo_msgs::ZoneServiceRequest :md5sum-) "19870cf61b287457c3149d806c54ace7")
(setf (get yoyo_msgs::ZoneServiceRequest :datatype-) "yoyo_msgs/ZoneServiceRequest")
(setf (get yoyo_msgs::ZoneServiceRequest :definition-)
      "yoyo_msgs/Form area

================================================================================
MSG: yoyo_msgs/Form
geometry_msgs/Point[] form         

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
---
bool success
string message

")

(setf (get yoyo_msgs::ZoneServiceResponse :md5sum-) "19870cf61b287457c3149d806c54ace7")
(setf (get yoyo_msgs::ZoneServiceResponse :datatype-) "yoyo_msgs/ZoneServiceResponse")
(setf (get yoyo_msgs::ZoneServiceResponse :definition-)
      "yoyo_msgs/Form area

================================================================================
MSG: yoyo_msgs/Form
geometry_msgs/Point[] form         

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
---
bool success
string message

")



(provide :yoyo_msgs/ZoneService "19870cf61b287457c3149d806c54ace7")


