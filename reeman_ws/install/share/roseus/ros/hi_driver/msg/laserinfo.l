;; Auto-generated. Do not edit!


(when (boundp 'hi_driver::laserinfo)
  (if (not (find-package "HI_DRIVER"))
    (make-package "HI_DRIVER"))
  (shadow 'laserinfo (find-package "HI_DRIVER")))
(unless (find-package "HI_DRIVER::LASERINFO")
  (make-package "HI_DRIVER::LASERINFO"))

(in-package "ROS")
;;//! \htmlinclude laserinfo.msg.html


(defclass hi_driver::laserinfo
  :super ros::object
  :slots (_laserstate _area1 _area2 _area3 _channel _devicecode _deviceversion _devicesn ))

(defmethod hi_driver::laserinfo
  (:init
   (&key
    ((:laserstate __laserstate) 0)
    ((:area1 __area1) 0)
    ((:area2 __area2) 0)
    ((:area3 __area3) 0)
    ((:channel __channel) 0)
    ((:devicecode __devicecode) 0)
    ((:deviceversion __deviceversion) 0)
    ((:devicesn __devicesn) 0)
    )
   (send-super :init)
   (setq _laserstate (round __laserstate))
   (setq _area1 (round __area1))
   (setq _area2 (round __area2))
   (setq _area3 (round __area3))
   (setq _channel (round __channel))
   (setq _devicecode (round __devicecode))
   (setq _deviceversion (round __deviceversion))
   (setq _devicesn (round __devicesn))
   self)
  (:laserstate
   (&optional __laserstate)
   (if __laserstate (setq _laserstate __laserstate)) _laserstate)
  (:area1
   (&optional __area1)
   (if __area1 (setq _area1 __area1)) _area1)
  (:area2
   (&optional __area2)
   (if __area2 (setq _area2 __area2)) _area2)
  (:area3
   (&optional __area3)
   (if __area3 (setq _area3 __area3)) _area3)
  (:channel
   (&optional __channel)
   (if __channel (setq _channel __channel)) _channel)
  (:devicecode
   (&optional __devicecode)
   (if __devicecode (setq _devicecode __devicecode)) _devicecode)
  (:deviceversion
   (&optional __deviceversion)
   (if __deviceversion (setq _deviceversion __deviceversion)) _deviceversion)
  (:devicesn
   (&optional __devicesn)
   (if __devicesn (setq _devicesn __devicesn)) _devicesn)
  (:serialization-length
   ()
   (+
    ;; uint32 _laserstate
    4
    ;; uint8 _area1
    1
    ;; uint8 _area2
    1
    ;; uint8 _area3
    1
    ;; uint32 _channel
    4
    ;; uint16 _devicecode
    2
    ;; uint16 _deviceversion
    2
    ;; uint16 _devicesn
    2
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint32 _laserstate
       (write-long _laserstate s)
     ;; uint8 _area1
       (write-byte _area1 s)
     ;; uint8 _area2
       (write-byte _area2 s)
     ;; uint8 _area3
       (write-byte _area3 s)
     ;; uint32 _channel
       (write-long _channel s)
     ;; uint16 _devicecode
       (write-word _devicecode s)
     ;; uint16 _deviceversion
       (write-word _deviceversion s)
     ;; uint16 _devicesn
       (write-word _devicesn s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint32 _laserstate
     (setq _laserstate (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint8 _area1
     (setq _area1 (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _area2
     (setq _area2 (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _area3
     (setq _area3 (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint32 _channel
     (setq _channel (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint16 _devicecode
     (setq _devicecode (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _deviceversion
     (setq _deviceversion (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _devicesn
     (setq _devicesn (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;;
   self)
  )

(setf (get hi_driver::laserinfo :md5sum-) "9cfe7f2776e9b856b424d5a495a1edf7")
(setf (get hi_driver::laserinfo :datatype-) "hi_driver/laserinfo")
(setf (get hi_driver::laserinfo :definition-)
      "uint32 laserstate
uint8 area1
uint8 area2
uint8 area3
uint32 channel
uint16 devicecode
uint16 deviceversion
uint16 devicesn
")



(provide :hi_driver/laserinfo "9cfe7f2776e9b856b424d5a495a1edf7")


