;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::MoveRobot)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'MoveRobot (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::MOVEROBOT")
  (make-package "YOYO_MSGS::MOVEROBOT"))

(in-package "ROS")
;;//! \htmlinclude MoveRobot.msg.html


(defclass yoyo_msgs::MoveRobot
  :super ros::object
  :slots (_dis_x _dis_angle _vel_x _vel_angle ))

(defmethod yoyo_msgs::MoveRobot
  (:init
   (&key
    ((:dis_x __dis_x) 0.0)
    ((:dis_angle __dis_angle) 0.0)
    ((:vel_x __vel_x) 0.0)
    ((:vel_angle __vel_angle) 0.0)
    )
   (send-super :init)
   (setq _dis_x (float __dis_x))
   (setq _dis_angle (float __dis_angle))
   (setq _vel_x (float __vel_x))
   (setq _vel_angle (float __vel_angle))
   self)
  (:dis_x
   (&optional __dis_x)
   (if __dis_x (setq _dis_x __dis_x)) _dis_x)
  (:dis_angle
   (&optional __dis_angle)
   (if __dis_angle (setq _dis_angle __dis_angle)) _dis_angle)
  (:vel_x
   (&optional __vel_x)
   (if __vel_x (setq _vel_x __vel_x)) _vel_x)
  (:vel_angle
   (&optional __vel_angle)
   (if __vel_angle (setq _vel_angle __vel_angle)) _vel_angle)
  (:serialization-length
   ()
   (+
    ;; float64 _dis_x
    8
    ;; float64 _dis_angle
    8
    ;; float64 _vel_x
    8
    ;; float64 _vel_angle
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _dis_x
       (sys::poke _dis_x (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _dis_angle
       (sys::poke _dis_angle (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _vel_x
       (sys::poke _vel_x (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _vel_angle
       (sys::poke _vel_angle (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _dis_x
     (setq _dis_x (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _dis_angle
     (setq _dis_angle (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _vel_x
     (setq _vel_x (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _vel_angle
     (setq _vel_angle (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get yoyo_msgs::MoveRobot :md5sum-) "309e1a5a5dd972ff018cd4c506e27ce0")
(setf (get yoyo_msgs::MoveRobot :datatype-) "yoyo_msgs/MoveRobot")
(setf (get yoyo_msgs::MoveRobot :definition-)
      "float64 dis_x
float64 dis_angle
float64 vel_x
float64 vel_angle
")



(provide :yoyo_msgs/MoveRobot "309e1a5a5dd972ff018cd4c506e27ce0")


