;; Auto-generated. Do not edit!


(when (boundp 'driver_msgs::WheelStatus)
  (if (not (find-package "DRIVER_MSGS"))
    (make-package "DRIVER_MSGS"))
  (shadow 'WheelStatus (find-package "DRIVER_MSGS")))
(unless (find-package "DRIVER_MSGS::WHEELSTATUS")
  (make-package "DRIVER_MSGS::WHEELSTATUS"))

(in-package "ROS")
;;//! \htmlinclude WheelStatus.msg.html


(defclass driver_msgs::WheelStatus
  :super ros::object
  :slots (_status _current_l _current_r _temp_l _temp_r _drive_templ _drive_tempr _error_l _error_r _version _model ))

(defmethod driver_msgs::WheelStatus
  (:init
   (&key
    ((:status __status) 0)
    ((:current_l __current_l) 0)
    ((:current_r __current_r) 0)
    ((:temp_l __temp_l) 0)
    ((:temp_r __temp_r) 0)
    ((:drive_templ __drive_templ) 0)
    ((:drive_tempr __drive_tempr) 0)
    ((:error_l __error_l) 0)
    ((:error_r __error_r) 0)
    ((:version __version) "")
    ((:model __model) "")
    )
   (send-super :init)
   (setq _status (round __status))
   (setq _current_l (round __current_l))
   (setq _current_r (round __current_r))
   (setq _temp_l (round __temp_l))
   (setq _temp_r (round __temp_r))
   (setq _drive_templ (round __drive_templ))
   (setq _drive_tempr (round __drive_tempr))
   (setq _error_l (round __error_l))
   (setq _error_r (round __error_r))
   (setq _version (string __version))
   (setq _model (string __model))
   self)
  (:status
   (&optional __status)
   (if __status (setq _status __status)) _status)
  (:current_l
   (&optional __current_l)
   (if __current_l (setq _current_l __current_l)) _current_l)
  (:current_r
   (&optional __current_r)
   (if __current_r (setq _current_r __current_r)) _current_r)
  (:temp_l
   (&optional __temp_l)
   (if __temp_l (setq _temp_l __temp_l)) _temp_l)
  (:temp_r
   (&optional __temp_r)
   (if __temp_r (setq _temp_r __temp_r)) _temp_r)
  (:drive_templ
   (&optional __drive_templ)
   (if __drive_templ (setq _drive_templ __drive_templ)) _drive_templ)
  (:drive_tempr
   (&optional __drive_tempr)
   (if __drive_tempr (setq _drive_tempr __drive_tempr)) _drive_tempr)
  (:error_l
   (&optional __error_l)
   (if __error_l (setq _error_l __error_l)) _error_l)
  (:error_r
   (&optional __error_r)
   (if __error_r (setq _error_r __error_r)) _error_r)
  (:version
   (&optional __version)
   (if __version (setq _version __version)) _version)
  (:model
   (&optional __model)
   (if __model (setq _model __model)) _model)
  (:serialization-length
   ()
   (+
    ;; uint16 _status
    2
    ;; uint16 _current_l
    2
    ;; uint16 _current_r
    2
    ;; uint16 _temp_l
    2
    ;; uint16 _temp_r
    2
    ;; uint16 _drive_templ
    2
    ;; uint16 _drive_tempr
    2
    ;; uint16 _error_l
    2
    ;; uint16 _error_r
    2
    ;; string _version
    4 (length _version)
    ;; string _model
    4 (length _model)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint16 _status
       (write-word _status s)
     ;; uint16 _current_l
       (write-word _current_l s)
     ;; uint16 _current_r
       (write-word _current_r s)
     ;; uint16 _temp_l
       (write-word _temp_l s)
     ;; uint16 _temp_r
       (write-word _temp_r s)
     ;; uint16 _drive_templ
       (write-word _drive_templ s)
     ;; uint16 _drive_tempr
       (write-word _drive_tempr s)
     ;; uint16 _error_l
       (write-word _error_l s)
     ;; uint16 _error_r
       (write-word _error_r s)
     ;; string _version
       (write-long (length _version) s) (princ _version s)
     ;; string _model
       (write-long (length _model) s) (princ _model s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint16 _status
     (setq _status (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _current_l
     (setq _current_l (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _current_r
     (setq _current_r (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _temp_l
     (setq _temp_l (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _temp_r
     (setq _temp_r (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _drive_templ
     (setq _drive_templ (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _drive_tempr
     (setq _drive_tempr (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _error_l
     (setq _error_l (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _error_r
     (setq _error_r (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; string _version
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _version (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _model
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _model (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get driver_msgs::WheelStatus :md5sum-) "b18ae0ebc141414fad58c6a8c82e2c65")
(setf (get driver_msgs::WheelStatus :datatype-) "driver_msgs/WheelStatus")
(setf (get driver_msgs::WheelStatus :definition-)
      "uint16 status
uint16 current_l
uint16 current_r
uint16 temp_l
uint16 temp_r
uint16 drive_templ
uint16 drive_tempr
uint16 error_l
uint16 error_r
string version
string model
")



(provide :driver_msgs/WheelStatus "b18ae0ebc141414fad58c6a8c82e2c65")


