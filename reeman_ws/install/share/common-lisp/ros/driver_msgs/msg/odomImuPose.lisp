; Auto-generated. Do not edit!


(cl:in-package driver_msgs-msg)


;//! \htmlinclude odomImuPose.msg.html

(cl:defclass <odomImuPose> (roslisp-msg-protocol:ros-message)
  ((imu_angle
    :reader imu_angle
    :initarg :imu_angle
    :type cl:fixnum
    :initform 0)
   (odom_x
    :reader odom_x
    :initarg :odom_x
    :type cl:integer
    :initform 0)
   (odom_y
    :reader odom_y
    :initarg :odom_y
    :type cl:integer
    :initform 0)
   (odom_yaw
    :reader odom_yaw
    :initarg :odom_yaw
    :type cl:fixnum
    :initform 0))
)

(cl:defclass odomImuPose (<odomImuPose>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <odomImuPose>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'odomImuPose)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name driver_msgs-msg:<odomImuPose> is deprecated: use driver_msgs-msg:odomImuPose instead.")))

(cl:ensure-generic-function 'imu_angle-val :lambda-list '(m))
(cl:defmethod imu_angle-val ((m <odomImuPose>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:imu_angle-val is deprecated.  Use driver_msgs-msg:imu_angle instead.")
  (imu_angle m))

(cl:ensure-generic-function 'odom_x-val :lambda-list '(m))
(cl:defmethod odom_x-val ((m <odomImuPose>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:odom_x-val is deprecated.  Use driver_msgs-msg:odom_x instead.")
  (odom_x m))

(cl:ensure-generic-function 'odom_y-val :lambda-list '(m))
(cl:defmethod odom_y-val ((m <odomImuPose>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:odom_y-val is deprecated.  Use driver_msgs-msg:odom_y instead.")
  (odom_y m))

(cl:ensure-generic-function 'odom_yaw-val :lambda-list '(m))
(cl:defmethod odom_yaw-val ((m <odomImuPose>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:odom_yaw-val is deprecated.  Use driver_msgs-msg:odom_yaw instead.")
  (odom_yaw m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <odomImuPose>) ostream)
  "Serializes a message object of type '<odomImuPose>"
  (cl:let* ((signed (cl:slot-value msg 'imu_angle)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 65536) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'odom_x)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'odom_y)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'odom_yaw)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 65536) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <odomImuPose>) istream)
  "Deserializes a message object of type '<odomImuPose>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'imu_angle) (cl:if (cl:< unsigned 32768) unsigned (cl:- unsigned 65536))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'odom_x) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'odom_y) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'odom_yaw) (cl:if (cl:< unsigned 32768) unsigned (cl:- unsigned 65536))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<odomImuPose>)))
  "Returns string type for a message object of type '<odomImuPose>"
  "driver_msgs/odomImuPose")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'odomImuPose)))
  "Returns string type for a message object of type 'odomImuPose"
  "driver_msgs/odomImuPose")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<odomImuPose>)))
  "Returns md5sum for a message object of type '<odomImuPose>"
  "3dae7f3e6f42457b89a64cf086f35f7f")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'odomImuPose)))
  "Returns md5sum for a message object of type 'odomImuPose"
  "3dae7f3e6f42457b89a64cf086f35f7f")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<odomImuPose>)))
  "Returns full string definition for message of type '<odomImuPose>"
  (cl:format cl:nil "int16 imu_angle~%int32 odom_x~%int32 odom_y~%int16 odom_yaw~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'odomImuPose)))
  "Returns full string definition for message of type 'odomImuPose"
  (cl:format cl:nil "int16 imu_angle~%int32 odom_x~%int32 odom_y~%int16 odom_yaw~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <odomImuPose>))
  (cl:+ 0
     2
     4
     4
     2
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <odomImuPose>))
  "Converts a ROS message object to a list"
  (cl:list 'odomImuPose
    (cl:cons ':imu_angle (imu_angle msg))
    (cl:cons ':odom_x (odom_x msg))
    (cl:cons ':odom_y (odom_y msg))
    (cl:cons ':odom_yaw (odom_yaw msg))
))
