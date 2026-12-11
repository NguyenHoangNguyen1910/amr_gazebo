;; Auto-generated. Do not edit!


(when (boundp 'driver_msgs::CurrentInfo)
  (if (not (find-package "DRIVER_MSGS"))
    (make-package "DRIVER_MSGS"))
  (shadow 'CurrentInfo (find-package "DRIVER_MSGS")))
(unless (find-package "DRIVER_MSGS::CURRENTINFO")
  (make-package "DRIVER_MSGS::CURRENTINFO"))

(in-package "ROS")
;;//! \htmlinclude CurrentInfo.msg.html


(defclass driver_msgs::CurrentInfo
  :super ros::object
  :slots (_voltage _current _adapter_current _warning _online ))

(defmethod driver_msgs::CurrentInfo
  (:init
   (&key
    ((:voltage __voltage) 0)
    ((:current __current) 0)
    ((:adapter_current __adapter_current) 0)
    ((:warning __warning) 0)
    ((:online __online) 0)
    )
   (send-super :init)
   (setq _voltage (round __voltage))
   (setq _current (round __current))
   (setq _adapter_current (round __adapter_current))
   (setq _warning (round __warning))
   (setq _online (round __online))
   self)
  (:voltage
   (&optional __voltage)
   (if __voltage (setq _voltage __voltage)) _voltage)
  (:current
   (&optional __current)
   (if __current (setq _current __current)) _current)
  (:adapter_current
   (&optional __adapter_current)
   (if __adapter_current (setq _adapter_current __adapter_current)) _adapter_current)
  (:warning
   (&optional __warning)
   (if __warning (setq _warning __warning)) _warning)
  (:online
   (&optional __online)
   (if __online (setq _online __online)) _online)
  (:serialization-length
   ()
   (+
    ;; uint16 _voltage
    2
    ;; int16 _current
    2
    ;; uint16 _adapter_current
    2
    ;; uint16 _warning
    2
    ;; uint8 _online
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint16 _voltage
       (write-word _voltage s)
     ;; int16 _current
       (write-word _current s)
     ;; uint16 _adapter_current
       (write-word _adapter_current s)
     ;; uint16 _warning
       (write-word _warning s)
     ;; uint8 _online
       (write-byte _online s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint16 _voltage
     (setq _voltage (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; int16 _current
     (setq _current (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _adapter_current
     (setq _adapter_current (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _warning
     (setq _warning (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint8 _online
     (setq _online (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get driver_msgs::CurrentInfo :md5sum-) "51d839130b9d0ae6fedc078df065e247")
(setf (get driver_msgs::CurrentInfo :datatype-) "driver_msgs/CurrentInfo")
(setf (get driver_msgs::CurrentInfo :definition-)
      "uint16 voltage
int16 current
uint16 adapter_current
uint16 warning
uint8 online
")



(provide :driver_msgs/CurrentInfo "51d839130b9d0ae6fedc078df065e247")


