; Auto-generated. Do not edit!


(cl:in-package driver_msgs-msg)


;//! \htmlinclude CurrentInfo.msg.html

(cl:defclass <CurrentInfo> (roslisp-msg-protocol:ros-message)
  ((voltage
    :reader voltage
    :initarg :voltage
    :type cl:fixnum
    :initform 0)
   (current
    :reader current
    :initarg :current
    :type cl:fixnum
    :initform 0)
   (adapter_current
    :reader adapter_current
    :initarg :adapter_current
    :type cl:fixnum
    :initform 0)
   (warning
    :reader warning
    :initarg :warning
    :type cl:fixnum
    :initform 0)
   (online
    :reader online
    :initarg :online
    :type cl:fixnum
    :initform 0))
)

(cl:defclass CurrentInfo (<CurrentInfo>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <CurrentInfo>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'CurrentInfo)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name driver_msgs-msg:<CurrentInfo> is deprecated: use driver_msgs-msg:CurrentInfo instead.")))

(cl:ensure-generic-function 'voltage-val :lambda-list '(m))
(cl:defmethod voltage-val ((m <CurrentInfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:voltage-val is deprecated.  Use driver_msgs-msg:voltage instead.")
  (voltage m))

(cl:ensure-generic-function 'current-val :lambda-list '(m))
(cl:defmethod current-val ((m <CurrentInfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:current-val is deprecated.  Use driver_msgs-msg:current instead.")
  (current m))

(cl:ensure-generic-function 'adapter_current-val :lambda-list '(m))
(cl:defmethod adapter_current-val ((m <CurrentInfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:adapter_current-val is deprecated.  Use driver_msgs-msg:adapter_current instead.")
  (adapter_current m))

(cl:ensure-generic-function 'warning-val :lambda-list '(m))
(cl:defmethod warning-val ((m <CurrentInfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:warning-val is deprecated.  Use driver_msgs-msg:warning instead.")
  (warning m))

(cl:ensure-generic-function 'online-val :lambda-list '(m))
(cl:defmethod online-val ((m <CurrentInfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:online-val is deprecated.  Use driver_msgs-msg:online instead.")
  (online m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <CurrentInfo>) ostream)
  "Serializes a message object of type '<CurrentInfo>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'voltage)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'voltage)) ostream)
  (cl:let* ((signed (cl:slot-value msg 'current)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 65536) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    )
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'adapter_current)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'adapter_current)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'warning)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'warning)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'online)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <CurrentInfo>) istream)
  "Deserializes a message object of type '<CurrentInfo>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'voltage)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'voltage)) (cl:read-byte istream))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'current) (cl:if (cl:< unsigned 32768) unsigned (cl:- unsigned 65536))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'adapter_current)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'adapter_current)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'warning)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'warning)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'online)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<CurrentInfo>)))
  "Returns string type for a message object of type '<CurrentInfo>"
  "driver_msgs/CurrentInfo")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'CurrentInfo)))
  "Returns string type for a message object of type 'CurrentInfo"
  "driver_msgs/CurrentInfo")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<CurrentInfo>)))
  "Returns md5sum for a message object of type '<CurrentInfo>"
  "51d839130b9d0ae6fedc078df065e247")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'CurrentInfo)))
  "Returns md5sum for a message object of type 'CurrentInfo"
  "51d839130b9d0ae6fedc078df065e247")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<CurrentInfo>)))
  "Returns full string definition for message of type '<CurrentInfo>"
  (cl:format cl:nil "uint16 voltage~%int16 current~%uint16 adapter_current~%uint16 warning~%uint8 online~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'CurrentInfo)))
  "Returns full string definition for message of type 'CurrentInfo"
  (cl:format cl:nil "uint16 voltage~%int16 current~%uint16 adapter_current~%uint16 warning~%uint8 online~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <CurrentInfo>))
  (cl:+ 0
     2
     2
     2
     2
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <CurrentInfo>))
  "Converts a ROS message object to a list"
  (cl:list 'CurrentInfo
    (cl:cons ':voltage (voltage msg))
    (cl:cons ':current (current msg))
    (cl:cons ':adapter_current (adapter_current msg))
    (cl:cons ':warning (warning msg))
    (cl:cons ':online (online msg))
))
