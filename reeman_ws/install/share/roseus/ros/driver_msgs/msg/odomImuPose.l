;; Auto-generated. Do not edit!


(when (boundp 'driver_msgs::odomImuPose)
  (if (not (find-package "DRIVER_MSGS"))
    (make-package "DRIVER_MSGS"))
  (shadow 'odomImuPose (find-package "DRIVER_MSGS")))
(unless (find-package "DRIVER_MSGS::ODOMIMUPOSE")
  (make-package "DRIVER_MSGS::ODOMIMUPOSE"))

(in-package "ROS")
;;//! \htmlinclude odomImuPose.msg.html


(defclass driver_msgs::odomImuPose
  :super ros::object
  :slots (_imu_angle _odom_x _odom_y _odom_yaw ))

(defmethod driver_msgs::odomImuPose
  (:init
   (&key
    ((:imu_angle __imu_angle) 0)
    ((:odom_x __odom_x) 0)
    ((:odom_y __odom_y) 0)
    ((:odom_yaw __odom_yaw) 0)
    )
   (send-super :init)
   (setq _imu_angle (round __imu_angle))
   (setq _odom_x (round __odom_x))
   (setq _odom_y (round __odom_y))
   (setq _odom_yaw (round __odom_yaw))
   self)
  (:imu_angle
   (&optional __imu_angle)
   (if __imu_angle (setq _imu_angle __imu_angle)) _imu_angle)
  (:odom_x
   (&optional __odom_x)
   (if __odom_x (setq _odom_x __odom_x)) _odom_x)
  (:odom_y
   (&optional __odom_y)
   (if __odom_y (setq _odom_y __odom_y)) _odom_y)
  (:odom_yaw
   (&optional __odom_yaw)
   (if __odom_yaw (setq _odom_yaw __odom_yaw)) _odom_yaw)
  (:serialization-length
   ()
   (+
    ;; int16 _imu_angle
    2
    ;; int32 _odom_x
    4
    ;; int32 _odom_y
    4
    ;; int16 _odom_yaw
    2
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int16 _imu_angle
       (write-word _imu_angle s)
     ;; int32 _odom_x
       (write-long _odom_x s)
     ;; int32 _odom_y
       (write-long _odom_y s)
     ;; int16 _odom_yaw
       (write-word _odom_yaw s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int16 _imu_angle
     (setq _imu_angle (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; int32 _odom_x
     (setq _odom_x (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _odom_y
     (setq _odom_y (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int16 _odom_yaw
     (setq _odom_yaw (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;;
   self)
  )

(setf (get driver_msgs::odomImuPose :md5sum-) "3dae7f3e6f42457b89a64cf086f35f7f")
(setf (get driver_msgs::odomImuPose :datatype-) "driver_msgs/odomImuPose")
(setf (get driver_msgs::odomImuPose :definition-)
      "int16 imu_angle
int32 odom_x
int32 odom_y
int16 odom_yaw
")



(provide :driver_msgs/odomImuPose "3dae7f3e6f42457b89a64cf086f35f7f")


