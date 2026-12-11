;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::ObstacleService)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'ObstacleService (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::OBSTACLESERVICE")
  (make-package "YOYO_MSGS::OBSTACLESERVICE"))
(unless (find-package "YOYO_MSGS::OBSTACLESERVICEREQUEST")
  (make-package "YOYO_MSGS::OBSTACLESERVICEREQUEST"))
(unless (find-package "YOYO_MSGS::OBSTACLESERVICERESPONSE")
  (make-package "YOYO_MSGS::OBSTACLESERVICERESPONSE"))

(in-package "ROS")





(defclass yoyo_msgs::ObstacleServiceRequest
  :super ros::object
  :slots (_list ))

(defmethod yoyo_msgs::ObstacleServiceRequest
  (:init
   (&key
    ((:list __list) ())
    )
   (send-super :init)
   (setq _list __list)
   self)
  (:list
   (&rest __list)
   (if (keywordp (car __list))
       (send* _list __list)
     (progn
       (if __list (setq _list (car __list)))
       _list)))
  (:serialization-length
   ()
   (+
    ;; yoyo_msgs/Form[] _list
    (apply #'+ (send-all _list :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; yoyo_msgs/Form[] _list
     (write-long (length _list) s)
     (dolist (elem _list)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; yoyo_msgs/Form[] _list
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _list (let (r) (dotimes (i n) (push (instance yoyo_msgs::Form :init) r)) r))
     (dolist (elem- _list)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(defclass yoyo_msgs::ObstacleServiceResponse
  :super ros::object
  :slots (_success _message ))

(defmethod yoyo_msgs::ObstacleServiceResponse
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

(defclass yoyo_msgs::ObstacleService
  :super ros::object
  :slots ())

(setf (get yoyo_msgs::ObstacleService :md5sum-) "6a716bfa49b03d24df0129c7417b28c9")
(setf (get yoyo_msgs::ObstacleService :datatype-) "yoyo_msgs/ObstacleService")
(setf (get yoyo_msgs::ObstacleService :request) yoyo_msgs::ObstacleServiceRequest)
(setf (get yoyo_msgs::ObstacleService :response) yoyo_msgs::ObstacleServiceResponse)

(defmethod yoyo_msgs::ObstacleServiceRequest
  (:response () (instance yoyo_msgs::ObstacleServiceResponse :init)))

(setf (get yoyo_msgs::ObstacleServiceRequest :md5sum-) "6a716bfa49b03d24df0129c7417b28c9")
(setf (get yoyo_msgs::ObstacleServiceRequest :datatype-) "yoyo_msgs/ObstacleServiceRequest")
(setf (get yoyo_msgs::ObstacleServiceRequest :definition-)
      "yoyo_msgs/Form[] list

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

(setf (get yoyo_msgs::ObstacleServiceResponse :md5sum-) "6a716bfa49b03d24df0129c7417b28c9")
(setf (get yoyo_msgs::ObstacleServiceResponse :datatype-) "yoyo_msgs/ObstacleServiceResponse")
(setf (get yoyo_msgs::ObstacleServiceResponse :definition-)
      "yoyo_msgs/Form[] list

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



(provide :yoyo_msgs/ObstacleService "6a716bfa49b03d24df0129c7417b28c9")


