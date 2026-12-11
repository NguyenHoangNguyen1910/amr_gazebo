;; Auto-generated. Do not edit!


(when (boundp 'driver_msgs::BumperEvent)
  (if (not (find-package "DRIVER_MSGS"))
    (make-package "DRIVER_MSGS"))
  (shadow 'BumperEvent (find-package "DRIVER_MSGS")))
(unless (find-package "DRIVER_MSGS::BUMPEREVENT")
  (make-package "DRIVER_MSGS::BUMPEREVENT"))

(in-package "ROS")
;;//! \htmlinclude BumperEvent.msg.html


(intern "*LEFT*" (find-package "DRIVER_MSGS::BUMPEREVENT"))
(shadow '*LEFT* (find-package "DRIVER_MSGS::BUMPEREVENT"))
(defconstant driver_msgs::BumperEvent::*LEFT* 0)
(intern "*CENTER*" (find-package "DRIVER_MSGS::BUMPEREVENT"))
(shadow '*CENTER* (find-package "DRIVER_MSGS::BUMPEREVENT"))
(defconstant driver_msgs::BumperEvent::*CENTER* 1)
(intern "*RIGHT*" (find-package "DRIVER_MSGS::BUMPEREVENT"))
(shadow '*RIGHT* (find-package "DRIVER_MSGS::BUMPEREVENT"))
(defconstant driver_msgs::BumperEvent::*RIGHT* 2)
(intern "*BACK*" (find-package "DRIVER_MSGS::BUMPEREVENT"))
(shadow '*BACK* (find-package "DRIVER_MSGS::BUMPEREVENT"))
(defconstant driver_msgs::BumperEvent::*BACK* 3)
(intern "*NONE*" (find-package "DRIVER_MSGS::BUMPEREVENT"))
(shadow '*NONE* (find-package "DRIVER_MSGS::BUMPEREVENT"))
(defconstant driver_msgs::BumperEvent::*NONE* 4)
(intern "*RELEASED*" (find-package "DRIVER_MSGS::BUMPEREVENT"))
(shadow '*RELEASED* (find-package "DRIVER_MSGS::BUMPEREVENT"))
(defconstant driver_msgs::BumperEvent::*RELEASED* 0)
(intern "*PRESSED*" (find-package "DRIVER_MSGS::BUMPEREVENT"))
(shadow '*PRESSED* (find-package "DRIVER_MSGS::BUMPEREVENT"))
(defconstant driver_msgs::BumperEvent::*PRESSED* 1)

(defun driver_msgs::BumperEvent-to-symbol (const)
  (cond
        ((= const 0) 'driver_msgs::BumperEvent::*LEFT*)
        ((= const 1) 'driver_msgs::BumperEvent::*CENTER*)
        ((= const 2) 'driver_msgs::BumperEvent::*RIGHT*)
        ((= const 3) 'driver_msgs::BumperEvent::*BACK*)
        ((= const 4) 'driver_msgs::BumperEvent::*NONE*)
        ((= const 0) 'driver_msgs::BumperEvent::*RELEASED*)
        ((= const 1) 'driver_msgs::BumperEvent::*PRESSED*)
        (t nil)))

(defclass driver_msgs::BumperEvent
  :super ros::object
  :slots (_bumper _state ))

(defmethod driver_msgs::BumperEvent
  (:init
   (&key
    ((:bumper __bumper) 0)
    ((:state __state) 0)
    )
   (send-super :init)
   (setq _bumper (round __bumper))
   (setq _state (round __state))
   self)
  (:bumper
   (&optional __bumper)
   (if __bumper (setq _bumper __bumper)) _bumper)
  (:state
   (&optional __state)
   (if __state (setq _state __state)) _state)
  (:serialization-length
   ()
   (+
    ;; uint8 _bumper
    1
    ;; uint8 _state
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _bumper
       (write-byte _bumper s)
     ;; uint8 _state
       (write-byte _state s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _bumper
     (setq _bumper (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _state
     (setq _state (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get driver_msgs::BumperEvent :md5sum-) "3f6e560e0c0dc3b95eba4e77fa72cfe7")
(setf (get driver_msgs::BumperEvent :datatype-) "driver_msgs/BumperEvent")
(setf (get driver_msgs::BumperEvent :definition-)
      "# Provides a bumper event.
# This message is generated whenever a particular bumper is pressed or released.
# Note that, despite bumper field on SensorState messages, state field is not a
# bitmask, but the new state of a single sensor.

# bumper
uint8 LEFT   = 0
uint8 CENTER = 1
uint8 RIGHT  = 2
uint8 BACK 	 = 3
uint8 NONE 	 = 4

# state
uint8 RELEASED = 0
uint8 PRESSED  = 1

uint8 bumper
uint8 state

")



(provide :driver_msgs/BumperEvent "3f6e560e0c0dc3b95eba4e77fa72cfe7")


