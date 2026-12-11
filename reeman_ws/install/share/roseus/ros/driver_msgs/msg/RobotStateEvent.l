;; Auto-generated. Do not edit!


(when (boundp 'driver_msgs::RobotStateEvent)
  (if (not (find-package "DRIVER_MSGS"))
    (make-package "DRIVER_MSGS"))
  (shadow 'RobotStateEvent (find-package "DRIVER_MSGS")))
(unless (find-package "DRIVER_MSGS::ROBOTSTATEEVENT")
  (make-package "DRIVER_MSGS::ROBOTSTATEEVENT"))

(in-package "ROS")
;;//! \htmlinclude RobotStateEvent.msg.html


(intern "*ONLINE*" (find-package "DRIVER_MSGS::ROBOTSTATEEVENT"))
(shadow '*ONLINE* (find-package "DRIVER_MSGS::ROBOTSTATEEVENT"))
(defconstant driver_msgs::RobotStateEvent::*ONLINE* 1)
(intern "*OFFLINE*" (find-package "DRIVER_MSGS::ROBOTSTATEEVENT"))
(shadow '*OFFLINE* (find-package "DRIVER_MSGS::ROBOTSTATEEVENT"))
(defconstant driver_msgs::RobotStateEvent::*OFFLINE* 0)

(defun driver_msgs::RobotStateEvent-to-symbol (const)
  (cond
        ((= const 1) 'driver_msgs::RobotStateEvent::*ONLINE*)
        ((= const 0) 'driver_msgs::RobotStateEvent::*OFFLINE*)
        (t nil)))

(defclass driver_msgs::RobotStateEvent
  :super ros::object
  :slots (_state ))

(defmethod driver_msgs::RobotStateEvent
  (:init
   (&key
    ((:state __state) 0)
    )
   (send-super :init)
   (setq _state (round __state))
   self)
  (:state
   (&optional __state)
   (if __state (setq _state __state)) _state)
  (:serialization-length
   ()
   (+
    ;; uint8 _state
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _state
       (write-byte _state s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _state
     (setq _state (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get driver_msgs::RobotStateEvent :md5sum-) "c6eccd4cb1f95df95635b56d6226ea32")
(setf (get driver_msgs::RobotStateEvent :datatype-) "driver_msgs/RobotStateEvent")
(setf (get driver_msgs::RobotStateEvent :definition-)
      "# Provides a robot state event
# This message is generated whenever the robot gets online/offline

uint8 ONLINE  = 1
uint8 OFFLINE = 0

uint8 state

")



(provide :driver_msgs/RobotStateEvent "c6eccd4cb1f95df95635b56d6226ea32")


