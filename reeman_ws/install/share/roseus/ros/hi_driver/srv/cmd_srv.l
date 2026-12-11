;; Auto-generated. Do not edit!


(when (boundp 'hi_driver::cmd_srv)
  (if (not (find-package "HI_DRIVER"))
    (make-package "HI_DRIVER"))
  (shadow 'cmd_srv (find-package "HI_DRIVER")))
(unless (find-package "HI_DRIVER::CMD_SRV")
  (make-package "HI_DRIVER::CMD_SRV"))
(unless (find-package "HI_DRIVER::CMD_SRVREQUEST")
  (make-package "HI_DRIVER::CMD_SRVREQUEST"))
(unless (find-package "HI_DRIVER::CMD_SRVRESPONSE")
  (make-package "HI_DRIVER::CMD_SRVRESPONSE"))

(in-package "ROS")





(defclass hi_driver::cmd_srvRequest
  :super ros::object
  :slots (_cmd ))

(defmethod hi_driver::cmd_srvRequest
  (:init
   (&key
    ((:cmd __cmd) 0)
    )
   (send-super :init)
   (setq _cmd (round __cmd))
   self)
  (:cmd
   (&optional __cmd)
   (if __cmd (setq _cmd __cmd)) _cmd)
  (:serialization-length
   ()
   (+
    ;; int32 _cmd
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _cmd
       (write-long _cmd s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _cmd
     (setq _cmd (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass hi_driver::cmd_srvResponse
  :super ros::object
  :slots (_success ))

(defmethod hi_driver::cmd_srvResponse
  (:init
   (&key
    ((:success __success) nil)
    )
   (send-super :init)
   (setq _success __success)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass hi_driver::cmd_srv
  :super ros::object
  :slots ())

(setf (get hi_driver::cmd_srv :md5sum-) "6994773f5315107a0c5594ba1f2a2d98")
(setf (get hi_driver::cmd_srv :datatype-) "hi_driver/cmd_srv")
(setf (get hi_driver::cmd_srv :request) hi_driver::cmd_srvRequest)
(setf (get hi_driver::cmd_srv :response) hi_driver::cmd_srvResponse)

(defmethod hi_driver::cmd_srvRequest
  (:response () (instance hi_driver::cmd_srvResponse :init)))

(setf (get hi_driver::cmd_srvRequest :md5sum-) "6994773f5315107a0c5594ba1f2a2d98")
(setf (get hi_driver::cmd_srvRequest :datatype-) "hi_driver/cmd_srvRequest")
(setf (get hi_driver::cmd_srvRequest :definition-)
      "int32 cmd
---
bool success

")

(setf (get hi_driver::cmd_srvResponse :md5sum-) "6994773f5315107a0c5594ba1f2a2d98")
(setf (get hi_driver::cmd_srvResponse :datatype-) "hi_driver/cmd_srvResponse")
(setf (get hi_driver::cmd_srvResponse :definition-)
      "int32 cmd
---
bool success

")



(provide :hi_driver/cmd_srv "6994773f5315107a0c5594ba1f2a2d98")


