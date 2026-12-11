;; Auto-generated. Do not edit!


(when (boundp 'driver_msgs::ExternalPower)
  (if (not (find-package "DRIVER_MSGS"))
    (make-package "DRIVER_MSGS"))
  (shadow 'ExternalPower (find-package "DRIVER_MSGS")))
(unless (find-package "DRIVER_MSGS::EXTERNALPOWER")
  (make-package "DRIVER_MSGS::EXTERNALPOWER"))

(in-package "ROS")
;;//! \htmlinclude ExternalPower.msg.html


(intern "*PWR_3_3V1A*" (find-package "DRIVER_MSGS::EXTERNALPOWER"))
(shadow '*PWR_3_3V1A* (find-package "DRIVER_MSGS::EXTERNALPOWER"))
(defconstant driver_msgs::ExternalPower::*PWR_3_3V1A* 0)
(intern "*PWR_5V1A*" (find-package "DRIVER_MSGS::EXTERNALPOWER"))
(shadow '*PWR_5V1A* (find-package "DRIVER_MSGS::EXTERNALPOWER"))
(defconstant driver_msgs::ExternalPower::*PWR_5V1A* 1)
(intern "*PWR_12V5A*" (find-package "DRIVER_MSGS::EXTERNALPOWER"))
(shadow '*PWR_12V5A* (find-package "DRIVER_MSGS::EXTERNALPOWER"))
(defconstant driver_msgs::ExternalPower::*PWR_12V5A* 2)
(intern "*PWR_12V1_5A*" (find-package "DRIVER_MSGS::EXTERNALPOWER"))
(shadow '*PWR_12V1_5A* (find-package "DRIVER_MSGS::EXTERNALPOWER"))
(defconstant driver_msgs::ExternalPower::*PWR_12V1_5A* 3)
(intern "*OFF*" (find-package "DRIVER_MSGS::EXTERNALPOWER"))
(shadow '*OFF* (find-package "DRIVER_MSGS::EXTERNALPOWER"))
(defconstant driver_msgs::ExternalPower::*OFF* 1)
(intern "*REBOOT*" (find-package "DRIVER_MSGS::EXTERNALPOWER"))
(shadow '*REBOOT* (find-package "DRIVER_MSGS::EXTERNALPOWER"))
(defconstant driver_msgs::ExternalPower::*REBOOT* 2)
(intern "*STANDBY*" (find-package "DRIVER_MSGS::EXTERNALPOWER"))
(shadow '*STANDBY* (find-package "DRIVER_MSGS::EXTERNALPOWER"))
(defconstant driver_msgs::ExternalPower::*STANDBY* 5)

(defun driver_msgs::ExternalPower-to-symbol (const)
  (cond
        ((= const 0) 'driver_msgs::ExternalPower::*PWR_3_3V1A*)
        ((= const 1) 'driver_msgs::ExternalPower::*PWR_5V1A*)
        ((= const 2) 'driver_msgs::ExternalPower::*PWR_12V5A*)
        ((= const 3) 'driver_msgs::ExternalPower::*PWR_12V1_5A*)
        ((= const 1) 'driver_msgs::ExternalPower::*OFF*)
        ((= const 2) 'driver_msgs::ExternalPower::*REBOOT*)
        ((= const 5) 'driver_msgs::ExternalPower::*STANDBY*)
        (t nil)))

(defclass driver_msgs::ExternalPower
  :super ros::object
  :slots (_source _state ))

(defmethod driver_msgs::ExternalPower
  (:init
   (&key
    ((:source __source) 0)
    ((:state __state) 0)
    )
   (send-super :init)
   (setq _source (round __source))
   (setq _state (round __state))
   self)
  (:source
   (&optional __source)
   (if __source (setq _source __source)) _source)
  (:state
   (&optional __state)
   (if __state (setq _state __state)) _state)
  (:serialization-length
   ()
   (+
    ;; uint8 _source
    1
    ;; uint8 _state
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _source
       (write-byte _source s)
     ;; uint8 _state
       (write-byte _state s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _source
     (setq _source (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _state
     (setq _state (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get driver_msgs::ExternalPower :md5sum-) "75c3bb5a21fd21905bdccd9edf307f86")
(setf (get driver_msgs::ExternalPower :datatype-) "driver_msgs/ExternalPower")
(setf (get driver_msgs::ExternalPower :definition-)
      "# Turn on/off Kobuki's external power sources

# Power sources
uint8 PWR_3_3V1A  = 0 # DB25 connector only
uint8 PWR_5V1A    = 1 # DB25 connector and Micro Molex connector
uint8 PWR_12V5A   = 2 # Micro Molex connector only
uint8 PWR_12V1_5A = 3 # Micro Molex connector only

# State
uint8 OFF = 1
uint8 REBOOT  = 2
uint8 STANDBY = 5

uint8 source

uint8 state
")



(provide :driver_msgs/ExternalPower "75c3bb5a21fd21905bdccd9edf307f86")


