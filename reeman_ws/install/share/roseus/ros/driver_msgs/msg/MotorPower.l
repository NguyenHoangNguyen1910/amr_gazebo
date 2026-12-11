;; Auto-generated. Do not edit!


(when (boundp 'driver_msgs::MotorPower)
  (if (not (find-package "DRIVER_MSGS"))
    (make-package "DRIVER_MSGS"))
  (shadow 'MotorPower (find-package "DRIVER_MSGS")))
(unless (find-package "DRIVER_MSGS::MOTORPOWER")
  (make-package "DRIVER_MSGS::MOTORPOWER"))

(in-package "ROS")
;;//! \htmlinclude MotorPower.msg.html


(intern "*OFF*" (find-package "DRIVER_MSGS::MOTORPOWER"))
(shadow '*OFF* (find-package "DRIVER_MSGS::MOTORPOWER"))
(defconstant driver_msgs::MotorPower::*OFF* 0)
(intern "*ON*" (find-package "DRIVER_MSGS::MOTORPOWER"))
(shadow '*ON* (find-package "DRIVER_MSGS::MOTORPOWER"))
(defconstant driver_msgs::MotorPower::*ON* 1)

(defun driver_msgs::MotorPower-to-symbol (const)
  (cond
        ((= const 0) 'driver_msgs::MotorPower::*OFF*)
        ((= const 1) 'driver_msgs::MotorPower::*ON*)
        (t nil)))

(defclass driver_msgs::MotorPower
  :super ros::object
  :slots (_state ))

(defmethod driver_msgs::MotorPower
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

(setf (get driver_msgs::MotorPower :md5sum-) "8f77c0161e0f2021493136bb5f3f0e51")
(setf (get driver_msgs::MotorPower :datatype-) "driver_msgs/MotorPower")
(setf (get driver_msgs::MotorPower :definition-)
      "# Turn on/off Kobuki's motors

# State
uint8 OFF = 0
uint8 ON  = 1

uint8 state
")



(provide :driver_msgs/MotorPower "8f77c0161e0f2021493136bb5f3f0e51")


