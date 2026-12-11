;; Auto-generated. Do not edit!


(when (boundp 'yocs_msgs::NavigationControlStatus)
  (if (not (find-package "YOCS_MSGS"))
    (make-package "YOCS_MSGS"))
  (shadow 'NavigationControlStatus (find-package "YOCS_MSGS")))
(unless (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS")
  (make-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))

(in-package "ROS")
;;//! \htmlinclude NavigationControlStatus.msg.html


(intern "*ERROR*" (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(shadow '*ERROR* (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(defconstant yocs_msgs::NavigationControlStatus::*ERROR* -1)
(intern "*IDLING*" (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(shadow '*IDLING* (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(defconstant yocs_msgs::NavigationControlStatus::*IDLING* 0)
(intern "*RUNNING*" (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(shadow '*RUNNING* (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(defconstant yocs_msgs::NavigationControlStatus::*RUNNING* 1)
(intern "*PAUSED*" (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(shadow '*PAUSED* (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(defconstant yocs_msgs::NavigationControlStatus::*PAUSED* 2)
(intern "*COMPLETED*" (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(shadow '*COMPLETED* (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(defconstant yocs_msgs::NavigationControlStatus::*COMPLETED* 3)
(intern "*CANCELLED*" (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(shadow '*CANCELLED* (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(defconstant yocs_msgs::NavigationControlStatus::*CANCELLED* 4)
(intern "*RESUME*" (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(shadow '*RESUME* (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(defconstant yocs_msgs::NavigationControlStatus::*RESUME* 5)
(intern "*START*" (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(shadow '*START* (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(defconstant yocs_msgs::NavigationControlStatus::*START* 6)
(intern "*ERROR_DOCKING*" (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(shadow '*ERROR_DOCKING* (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(defconstant yocs_msgs::NavigationControlStatus::*ERROR_DOCKING* -1)
(intern "*ERROR_STOPBTN*" (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(shadow '*ERROR_STOPBTN* (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(defconstant yocs_msgs::NavigationControlStatus::*ERROR_STOPBTN* -2)
(intern "*ERROR_ADAPTER*" (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(shadow '*ERROR_ADAPTER* (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(defconstant yocs_msgs::NavigationControlStatus::*ERROR_ADAPTER* -3)
(intern "*ERROR_NOFIND*" (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(shadow '*ERROR_NOFIND* (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(defconstant yocs_msgs::NavigationControlStatus::*ERROR_NOFIND* -4)
(intern "*ERROR_AGVING*" (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(shadow '*ERROR_AGVING* (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(defconstant yocs_msgs::NavigationControlStatus::*ERROR_AGVING* -5)
(intern "*ERROR_COMMANDING*" (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(shadow '*ERROR_COMMANDING* (find-package "YOCS_MSGS::NAVIGATIONCONTROLSTATUS"))
(defconstant yocs_msgs::NavigationControlStatus::*ERROR_COMMANDING* -10)

(defun yocs_msgs::NavigationControlStatus-to-symbol (const)
  (cond
        ((= const -1) 'yocs_msgs::NavigationControlStatus::*ERROR*)
        ((= const 0) 'yocs_msgs::NavigationControlStatus::*IDLING*)
        ((= const 1) 'yocs_msgs::NavigationControlStatus::*RUNNING*)
        ((= const 2) 'yocs_msgs::NavigationControlStatus::*PAUSED*)
        ((= const 3) 'yocs_msgs::NavigationControlStatus::*COMPLETED*)
        ((= const 4) 'yocs_msgs::NavigationControlStatus::*CANCELLED*)
        ((= const 5) 'yocs_msgs::NavigationControlStatus::*RESUME*)
        ((= const 6) 'yocs_msgs::NavigationControlStatus::*START*)
        ((= const -1) 'yocs_msgs::NavigationControlStatus::*ERROR_DOCKING*)
        ((= const -2) 'yocs_msgs::NavigationControlStatus::*ERROR_STOPBTN*)
        ((= const -3) 'yocs_msgs::NavigationControlStatus::*ERROR_ADAPTER*)
        ((= const -4) 'yocs_msgs::NavigationControlStatus::*ERROR_NOFIND*)
        ((= const -5) 'yocs_msgs::NavigationControlStatus::*ERROR_AGVING*)
        ((= const -10) 'yocs_msgs::NavigationControlStatus::*ERROR_COMMANDING*)
        (t nil)))

(defclass yocs_msgs::NavigationControlStatus
  :super ros::object
  :slots (_status _status_desc ))

(defmethod yocs_msgs::NavigationControlStatus
  (:init
   (&key
    ((:status __status) 0)
    ((:status_desc __status_desc) "")
    )
   (send-super :init)
   (setq _status (round __status))
   (setq _status_desc (string __status_desc))
   self)
  (:status
   (&optional __status)
   (if __status (setq _status __status)) _status)
  (:status_desc
   (&optional __status_desc)
   (if __status_desc (setq _status_desc __status_desc)) _status_desc)
  (:serialization-length
   ()
   (+
    ;; int8 _status
    1
    ;; string _status_desc
    4 (length _status_desc)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int8 _status
       (write-byte _status s)
     ;; string _status_desc
       (write-long (length _status_desc) s) (princ _status_desc s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int8 _status
     (setq _status (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _status 127) (setq _status (- _status 256)))
   ;; string _status_desc
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _status_desc (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get yocs_msgs::NavigationControlStatus :md5sum-) "045af97a4e6f6fc3b614ec8d91fb455f")
(setf (get yocs_msgs::NavigationControlStatus :datatype-) "yocs_msgs/NavigationControlStatus")
(setf (get yocs_msgs::NavigationControlStatus :definition-)
      "# Control the way point/trajectory navigation
int8 status

int8 ERROR     = -1
int8 IDLING    = 0
int8 RUNNING   = 1
int8 PAUSED    = 2
int8 COMPLETED = 3
int8 CANCELLED = 4
int8 RESUME	   = 5
int8 START	   = 6

int8 ERROR_DOCKING   = -1
int8 ERROR_STOPBTN   = -2
int8 ERROR_ADAPTER   = -3
int8 ERROR_NOFIND    = -4 
int8 ERROR_AGVING    = -5

# -6~-9 used
int8 ERROR_COMMANDING    = -10

# Human-readable status description
string status_desc
")



(provide :yocs_msgs/NavigationControlStatus "045af97a4e6f6fc3b614ec8d91fb455f")


