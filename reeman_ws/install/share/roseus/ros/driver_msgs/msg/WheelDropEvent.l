;; Auto-generated. Do not edit!


(when (boundp 'driver_msgs::WheelDropEvent)
  (if (not (find-package "DRIVER_MSGS"))
    (make-package "DRIVER_MSGS"))
  (shadow 'WheelDropEvent (find-package "DRIVER_MSGS")))
(unless (find-package "DRIVER_MSGS::WHEELDROPEVENT")
  (make-package "DRIVER_MSGS::WHEELDROPEVENT"))

(in-package "ROS")
;;//! \htmlinclude WheelDropEvent.msg.html


(intern "*LEFT*" (find-package "DRIVER_MSGS::WHEELDROPEVENT"))
(shadow '*LEFT* (find-package "DRIVER_MSGS::WHEELDROPEVENT"))
(defconstant driver_msgs::WheelDropEvent::*LEFT* 0)
(intern "*RIGHT*" (find-package "DRIVER_MSGS::WHEELDROPEVENT"))
(shadow '*RIGHT* (find-package "DRIVER_MSGS::WHEELDROPEVENT"))
(defconstant driver_msgs::WheelDropEvent::*RIGHT* 1)
(intern "*RAISED*" (find-package "DRIVER_MSGS::WHEELDROPEVENT"))
(shadow '*RAISED* (find-package "DRIVER_MSGS::WHEELDROPEVENT"))
(defconstant driver_msgs::WheelDropEvent::*RAISED* 0)
(intern "*DROPPED*" (find-package "DRIVER_MSGS::WHEELDROPEVENT"))
(shadow '*DROPPED* (find-package "DRIVER_MSGS::WHEELDROPEVENT"))
(defconstant driver_msgs::WheelDropEvent::*DROPPED* 1)

(defun driver_msgs::WheelDropEvent-to-symbol (const)
  (cond
        ((= const 0) 'driver_msgs::WheelDropEvent::*LEFT*)
        ((= const 1) 'driver_msgs::WheelDropEvent::*RIGHT*)
        ((= const 0) 'driver_msgs::WheelDropEvent::*RAISED*)
        ((= const 1) 'driver_msgs::WheelDropEvent::*DROPPED*)
        (t nil)))

(defclass driver_msgs::WheelDropEvent
  :super ros::object
  :slots (_wheel _state ))

(defmethod driver_msgs::WheelDropEvent
  (:init
   (&key
    ((:wheel __wheel) 0)
    ((:state __state) 0)
    )
   (send-super :init)
   (setq _wheel (round __wheel))
   (setq _state (round __state))
   self)
  (:wheel
   (&optional __wheel)
   (if __wheel (setq _wheel __wheel)) _wheel)
  (:state
   (&optional __state)
   (if __state (setq _state __state)) _state)
  (:serialization-length
   ()
   (+
    ;; uint8 _wheel
    1
    ;; uint8 _state
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _wheel
       (write-byte _wheel s)
     ;; uint8 _state
       (write-byte _state s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _wheel
     (setq _wheel (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _state
     (setq _state (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get driver_msgs::WheelDropEvent :md5sum-) "e102837d89384d67669a0df86b63f33b")
(setf (get driver_msgs::WheelDropEvent :datatype-) "driver_msgs/WheelDropEvent")
(setf (get driver_msgs::WheelDropEvent :definition-)
      "# Provides a wheel drop event.
# This message is generated whenever one of the wheels is dropped (robot fell
# or was raised) or raised (normal condition).
# Note that, despite wheel_drop field on SensorState messages, state field is
# not a bitmask, but the new state of a single sensor.

# wheel
uint8 LEFT  = 0
uint8 RIGHT = 1

# state
uint8 RAISED  = 0
uint8 DROPPED = 1

uint8 wheel
uint8 state

")



(provide :driver_msgs/WheelDropEvent "e102837d89384d67669a0df86b63f33b")


