;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::MileageVel)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'MileageVel (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::MILEAGEVEL")
  (make-package "YOYO_MSGS::MILEAGEVEL"))

(in-package "ROS")
;;//! \htmlinclude MileageVel.msg.html


(defclass yoyo_msgs::MileageVel
  :super ros::object
  :slots (_dis_x _dis_z _vel_x _vel_z ))

(defmethod yoyo_msgs::MileageVel
  (:init
   (&key
    ((:dis_x __dis_x) 0.0)
    ((:dis_z __dis_z) 0.0)
    ((:vel_x __vel_x) 0.0)
    ((:vel_z __vel_z) 0.0)
    )
   (send-super :init)
   (setq _dis_x (float __dis_x))
   (setq _dis_z (float __dis_z))
   (setq _vel_x (float __vel_x))
   (setq _vel_z (float __vel_z))
   self)
  (:dis_x
   (&optional __dis_x)
   (if __dis_x (setq _dis_x __dis_x)) _dis_x)
  (:dis_z
   (&optional __dis_z)
   (if __dis_z (setq _dis_z __dis_z)) _dis_z)
  (:vel_x
   (&optional __vel_x)
   (if __vel_x (setq _vel_x __vel_x)) _vel_x)
  (:vel_z
   (&optional __vel_z)
   (if __vel_z (setq _vel_z __vel_z)) _vel_z)
  (:serialization-length
   ()
   (+
    ;; float32 _dis_x
    4
    ;; float32 _dis_z
    4
    ;; float32 _vel_x
    4
    ;; float32 _vel_z
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float32 _dis_x
       (sys::poke _dis_x (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _dis_z
       (sys::poke _dis_z (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _vel_x
       (sys::poke _vel_x (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _vel_z
       (sys::poke _vel_z (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float32 _dis_x
     (setq _dis_x (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _dis_z
     (setq _dis_z (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _vel_x
     (setq _vel_x (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _vel_z
     (setq _vel_z (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get yoyo_msgs::MileageVel :md5sum-) "749f24de01355bb031cf2562469d0de0")
(setf (get yoyo_msgs::MileageVel :datatype-) "yoyo_msgs/MileageVel")
(setf (get yoyo_msgs::MileageVel :definition-)
      "float32 dis_x
float32 dis_z
float32 vel_x
float32 vel_z
")



(provide :yoyo_msgs/MileageVel "749f24de01355bb031cf2562469d0de0")


