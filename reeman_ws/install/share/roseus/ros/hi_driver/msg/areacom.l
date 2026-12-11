;; Auto-generated. Do not edit!


(when (boundp 'hi_driver::areacom)
  (if (not (find-package "HI_DRIVER"))
    (make-package "HI_DRIVER"))
  (shadow 'areacom (find-package "HI_DRIVER")))
(unless (find-package "HI_DRIVER::AREACOM")
  (make-package "HI_DRIVER::AREACOM"))

(in-package "ROS")
;;//! \htmlinclude areacom.msg.html


(defclass hi_driver::areacom
  :super ros::object
  :slots (_mode _channel _angle _speed _channel_group ))

(defmethod hi_driver::areacom
  (:init
   (&key
    ((:mode __mode) 0)
    ((:channel __channel) 0)
    ((:angle __angle) 0)
    ((:speed __speed) 0)
    ((:channel_group __channel_group) 0)
    )
   (send-super :init)
   (setq _mode (round __mode))
   (setq _channel (round __channel))
   (setq _angle (round __angle))
   (setq _speed (round __speed))
   (setq _channel_group (round __channel_group))
   self)
  (:mode
   (&optional __mode)
   (if __mode (setq _mode __mode)) _mode)
  (:channel
   (&optional __channel)
   (if __channel (setq _channel __channel)) _channel)
  (:angle
   (&optional __angle)
   (if __angle (setq _angle __angle)) _angle)
  (:speed
   (&optional __speed)
   (if __speed (setq _speed __speed)) _speed)
  (:channel_group
   (&optional __channel_group)
   (if __channel_group (setq _channel_group __channel_group)) _channel_group)
  (:serialization-length
   ()
   (+
    ;; uint8 _mode
    1
    ;; uint8 _channel
    1
    ;; int16 _angle
    2
    ;; int16 _speed
    2
    ;; uint16 _channel_group
    2
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _mode
       (write-byte _mode s)
     ;; uint8 _channel
       (write-byte _channel s)
     ;; int16 _angle
       (write-word _angle s)
     ;; int16 _speed
       (write-word _speed s)
     ;; uint16 _channel_group
       (write-word _channel_group s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _mode
     (setq _mode (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _channel
     (setq _channel (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; int16 _angle
     (setq _angle (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; int16 _speed
     (setq _speed (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _channel_group
     (setq _channel_group (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;;
   self)
  )

(setf (get hi_driver::areacom :md5sum-) "7b76e91c05400bb91b663a09316cdc39")
(setf (get hi_driver::areacom :datatype-) "hi_driver/areacom")
(setf (get hi_driver::areacom :definition-)
      "uint8 mode
uint8 channel
int16 angle
int16 speed
uint16 channel_group


")



(provide :hi_driver/areacom "7b76e91c05400bb91b663a09316cdc39")


