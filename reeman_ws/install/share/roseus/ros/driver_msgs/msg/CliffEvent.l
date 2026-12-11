;; Auto-generated. Do not edit!


(when (boundp 'driver_msgs::CliffEvent)
  (if (not (find-package "DRIVER_MSGS"))
    (make-package "DRIVER_MSGS"))
  (shadow 'CliffEvent (find-package "DRIVER_MSGS")))
(unless (find-package "DRIVER_MSGS::CLIFFEVENT")
  (make-package "DRIVER_MSGS::CLIFFEVENT"))

(in-package "ROS")
;;//! \htmlinclude CliffEvent.msg.html


(intern "*POINTCLOUD*" (find-package "DRIVER_MSGS::CLIFFEVENT"))
(shadow '*POINTCLOUD* (find-package "DRIVER_MSGS::CLIFFEVENT"))
(defconstant driver_msgs::CliffEvent::*POINTCLOUD* 0)
(intern "*FLOOR*" (find-package "DRIVER_MSGS::CLIFFEVENT"))
(shadow '*FLOOR* (find-package "DRIVER_MSGS::CLIFFEVENT"))
(defconstant driver_msgs::CliffEvent::*FLOOR* 0)
(intern "*CLIFF*" (find-package "DRIVER_MSGS::CLIFFEVENT"))
(shadow '*CLIFF* (find-package "DRIVER_MSGS::CLIFFEVENT"))
(defconstant driver_msgs::CliffEvent::*CLIFF* 1)

(defun driver_msgs::CliffEvent-to-symbol (const)
  (cond
        ((= const 0) 'driver_msgs::CliffEvent::*POINTCLOUD*)
        ((= const 0) 'driver_msgs::CliffEvent::*FLOOR*)
        ((= const 1) 'driver_msgs::CliffEvent::*CLIFF*)
        (t nil)))

(defclass driver_msgs::CliffEvent
  :super ros::object
  :slots (_sensor _state _bottom ))

(defmethod driver_msgs::CliffEvent
  (:init
   (&key
    ((:sensor __sensor) 0)
    ((:state __state) 0)
    ((:bottom __bottom) 0)
    )
   (send-super :init)
   (setq _sensor (round __sensor))
   (setq _state (round __state))
   (setq _bottom (round __bottom))
   self)
  (:sensor
   (&optional __sensor)
   (if __sensor (setq _sensor __sensor)) _sensor)
  (:state
   (&optional __state)
   (if __state (setq _state __state)) _state)
  (:bottom
   (&optional __bottom)
   (if __bottom (setq _bottom __bottom)) _bottom)
  (:serialization-length
   ()
   (+
    ;; uint8 _sensor
    1
    ;; uint8 _state
    1
    ;; uint16 _bottom
    2
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _sensor
       (write-byte _sensor s)
     ;; uint8 _state
       (write-byte _state s)
     ;; uint16 _bottom
       (write-word _bottom s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _sensor
     (setq _sensor (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _state
     (setq _state (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint16 _bottom
     (setq _bottom (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;;
   self)
  )

(setf (get driver_msgs::CliffEvent :md5sum-) "31f16d0192f6f8d1d47217735fa9bc21")
(setf (get driver_msgs::CliffEvent :datatype-) "driver_msgs/CliffEvent")
(setf (get driver_msgs::CliffEvent :definition-)
      "# Provides a cliff sensor event.
# This message is generated whenever a particular cliff sensor signals that the
# robot approaches or moves away from a cliff.
# Note that, despite cliff field on SensorState messages, state field is not a
# bitmask, but the new state of a single sensor.

# cliff sensor
uint8 POINTCLOUD   = 0

# cliff sensor state
uint8 FLOOR = 0
uint8 CLIFF = 1

uint8 sensor
uint8 state

# distance to floor when cliff was detected
uint16 bottom
")



(provide :driver_msgs/CliffEvent "31f16d0192f6f8d1d47217735fa9bc21")


