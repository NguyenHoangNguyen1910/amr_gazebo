;; Auto-generated. Do not edit!


(when (boundp 'driver_msgs::KeyboardInput)
  (if (not (find-package "DRIVER_MSGS"))
    (make-package "DRIVER_MSGS"))
  (shadow 'KeyboardInput (find-package "DRIVER_MSGS")))
(unless (find-package "DRIVER_MSGS::KEYBOARDINPUT")
  (make-package "DRIVER_MSGS::KEYBOARDINPUT"))

(in-package "ROS")
;;//! \htmlinclude KeyboardInput.msg.html


(intern "*KEYCODE_RIGHT*" (find-package "DRIVER_MSGS::KEYBOARDINPUT"))
(shadow '*KEYCODE_RIGHT* (find-package "DRIVER_MSGS::KEYBOARDINPUT"))
(defconstant driver_msgs::KeyboardInput::*KEYCODE_RIGHT* 67)
(intern "*KEYCODE_LEFT*" (find-package "DRIVER_MSGS::KEYBOARDINPUT"))
(shadow '*KEYCODE_LEFT* (find-package "DRIVER_MSGS::KEYBOARDINPUT"))
(defconstant driver_msgs::KeyboardInput::*KEYCODE_LEFT* 68)
(intern "*KEYCODE_UP*" (find-package "DRIVER_MSGS::KEYBOARDINPUT"))
(shadow '*KEYCODE_UP* (find-package "DRIVER_MSGS::KEYBOARDINPUT"))
(defconstant driver_msgs::KeyboardInput::*KEYCODE_UP* 65)
(intern "*KEYCODE_DOWN*" (find-package "DRIVER_MSGS::KEYBOARDINPUT"))
(shadow '*KEYCODE_DOWN* (find-package "DRIVER_MSGS::KEYBOARDINPUT"))
(defconstant driver_msgs::KeyboardInput::*KEYCODE_DOWN* 66)
(intern "*KEYCODE_SPACE*" (find-package "DRIVER_MSGS::KEYBOARDINPUT"))
(shadow '*KEYCODE_SPACE* (find-package "DRIVER_MSGS::KEYBOARDINPUT"))
(defconstant driver_msgs::KeyboardInput::*KEYCODE_SPACE* 32)
(intern "*KEYCODE_ENABLE*" (find-package "DRIVER_MSGS::KEYBOARDINPUT"))
(shadow '*KEYCODE_ENABLE* (find-package "DRIVER_MSGS::KEYBOARDINPUT"))
(defconstant driver_msgs::KeyboardInput::*KEYCODE_ENABLE* 101)
(intern "*KEYCODE_DISABLE*" (find-package "DRIVER_MSGS::KEYBOARDINPUT"))
(shadow '*KEYCODE_DISABLE* (find-package "DRIVER_MSGS::KEYBOARDINPUT"))
(defconstant driver_msgs::KeyboardInput::*KEYCODE_DISABLE* 100)

(defun driver_msgs::KeyboardInput-to-symbol (const)
  (cond
        ((= const 67) 'driver_msgs::KeyboardInput::*KeyCode_Right*)
        ((= const 68) 'driver_msgs::KeyboardInput::*KeyCode_Left*)
        ((= const 65) 'driver_msgs::KeyboardInput::*KeyCode_Up*)
        ((= const 66) 'driver_msgs::KeyboardInput::*KeyCode_Down*)
        ((= const 32) 'driver_msgs::KeyboardInput::*KeyCode_Space*)
        ((= const 101) 'driver_msgs::KeyboardInput::*KeyCode_Enable*)
        ((= const 100) 'driver_msgs::KeyboardInput::*KeyCode_Disable*)
        (t nil)))

(defclass driver_msgs::KeyboardInput
  :super ros::object
  :slots (_pressedKey ))

(defmethod driver_msgs::KeyboardInput
  (:init
   (&key
    ((:pressedKey __pressedKey) 0)
    )
   (send-super :init)
   (setq _pressedKey (round __pressedKey))
   self)
  (:pressedKey
   (&optional __pressedKey)
   (if __pressedKey (setq _pressedKey __pressedKey)) _pressedKey)
  (:serialization-length
   ()
   (+
    ;; uint8 _pressedKey
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _pressedKey
       (write-byte _pressedKey s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _pressedKey
     (setq _pressedKey (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get driver_msgs::KeyboardInput :md5sum-) "9288b95cb32b48719d84d696be253401")
(setf (get driver_msgs::KeyboardInput :datatype-) "driver_msgs/KeyboardInput")
(setf (get driver_msgs::KeyboardInput :definition-)
      "# KEYBOARD INPUT
# 
# Keycodes to be transferred for remote teleops.

uint8  KeyCode_Right    = 67     # 0x43
uint8  KeyCode_Left     = 68     # 0x44
uint8  KeyCode_Up       = 65     # 0x41
uint8  KeyCode_Down     = 66     # 0x42
uint8  KeyCode_Space    = 32     # 0x20
uint8  KeyCode_Enable   = 101    # 0x65, 'e'
uint8  KeyCode_Disable  = 100    # 0x64, 'd'

uint8 pressedKey
")



(provide :driver_msgs/KeyboardInput "9288b95cb32b48719d84d696be253401")


