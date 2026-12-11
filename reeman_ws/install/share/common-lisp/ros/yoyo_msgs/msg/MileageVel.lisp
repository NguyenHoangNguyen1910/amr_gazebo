; Auto-generated. Do not edit!


(cl:in-package yoyo_msgs-msg)


;//! \htmlinclude MileageVel.msg.html

(cl:defclass <MileageVel> (roslisp-msg-protocol:ros-message)
  ((dis_x
    :reader dis_x
    :initarg :dis_x
    :type cl:float
    :initform 0.0)
   (dis_z
    :reader dis_z
    :initarg :dis_z
    :type cl:float
    :initform 0.0)
   (vel_x
    :reader vel_x
    :initarg :vel_x
    :type cl:float
    :initform 0.0)
   (vel_z
    :reader vel_z
    :initarg :vel_z
    :type cl:float
    :initform 0.0))
)

(cl:defclass MileageVel (<MileageVel>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MileageVel>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MileageVel)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-msg:<MileageVel> is deprecated: use yoyo_msgs-msg:MileageVel instead.")))

(cl:ensure-generic-function 'dis_x-val :lambda-list '(m))
(cl:defmethod dis_x-val ((m <MileageVel>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:dis_x-val is deprecated.  Use yoyo_msgs-msg:dis_x instead.")
  (dis_x m))

(cl:ensure-generic-function 'dis_z-val :lambda-list '(m))
(cl:defmethod dis_z-val ((m <MileageVel>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:dis_z-val is deprecated.  Use yoyo_msgs-msg:dis_z instead.")
  (dis_z m))

(cl:ensure-generic-function 'vel_x-val :lambda-list '(m))
(cl:defmethod vel_x-val ((m <MileageVel>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:vel_x-val is deprecated.  Use yoyo_msgs-msg:vel_x instead.")
  (vel_x m))

(cl:ensure-generic-function 'vel_z-val :lambda-list '(m))
(cl:defmethod vel_z-val ((m <MileageVel>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:vel_z-val is deprecated.  Use yoyo_msgs-msg:vel_z instead.")
  (vel_z m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MileageVel>) ostream)
  "Serializes a message object of type '<MileageVel>"
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'dis_x))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'dis_z))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'vel_x))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'vel_z))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MileageVel>) istream)
  "Deserializes a message object of type '<MileageVel>"
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'dis_x) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'dis_z) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'vel_x) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'vel_z) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MileageVel>)))
  "Returns string type for a message object of type '<MileageVel>"
  "yoyo_msgs/MileageVel")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MileageVel)))
  "Returns string type for a message object of type 'MileageVel"
  "yoyo_msgs/MileageVel")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MileageVel>)))
  "Returns md5sum for a message object of type '<MileageVel>"
  "749f24de01355bb031cf2562469d0de0")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MileageVel)))
  "Returns md5sum for a message object of type 'MileageVel"
  "749f24de01355bb031cf2562469d0de0")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MileageVel>)))
  "Returns full string definition for message of type '<MileageVel>"
  (cl:format cl:nil "float32 dis_x~%float32 dis_z~%float32 vel_x~%float32 vel_z~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MileageVel)))
  "Returns full string definition for message of type 'MileageVel"
  (cl:format cl:nil "float32 dis_x~%float32 dis_z~%float32 vel_x~%float32 vel_z~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MileageVel>))
  (cl:+ 0
     4
     4
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MileageVel>))
  "Converts a ROS message object to a list"
  (cl:list 'MileageVel
    (cl:cons ':dis_x (dis_x msg))
    (cl:cons ':dis_z (dis_z msg))
    (cl:cons ':vel_x (vel_x msg))
    (cl:cons ':vel_z (vel_z msg))
))
