; Auto-generated. Do not edit!


(cl:in-package hi_driver-msg)


;//! \htmlinclude areacom.msg.html

(cl:defclass <areacom> (roslisp-msg-protocol:ros-message)
  ((mode
    :reader mode
    :initarg :mode
    :type cl:fixnum
    :initform 0)
   (channel
    :reader channel
    :initarg :channel
    :type cl:fixnum
    :initform 0)
   (angle
    :reader angle
    :initarg :angle
    :type cl:fixnum
    :initform 0)
   (speed
    :reader speed
    :initarg :speed
    :type cl:fixnum
    :initform 0)
   (channel_group
    :reader channel_group
    :initarg :channel_group
    :type cl:fixnum
    :initform 0))
)

(cl:defclass areacom (<areacom>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <areacom>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'areacom)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hi_driver-msg:<areacom> is deprecated: use hi_driver-msg:areacom instead.")))

(cl:ensure-generic-function 'mode-val :lambda-list '(m))
(cl:defmethod mode-val ((m <areacom>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hi_driver-msg:mode-val is deprecated.  Use hi_driver-msg:mode instead.")
  (mode m))

(cl:ensure-generic-function 'channel-val :lambda-list '(m))
(cl:defmethod channel-val ((m <areacom>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hi_driver-msg:channel-val is deprecated.  Use hi_driver-msg:channel instead.")
  (channel m))

(cl:ensure-generic-function 'angle-val :lambda-list '(m))
(cl:defmethod angle-val ((m <areacom>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hi_driver-msg:angle-val is deprecated.  Use hi_driver-msg:angle instead.")
  (angle m))

(cl:ensure-generic-function 'speed-val :lambda-list '(m))
(cl:defmethod speed-val ((m <areacom>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hi_driver-msg:speed-val is deprecated.  Use hi_driver-msg:speed instead.")
  (speed m))

(cl:ensure-generic-function 'channel_group-val :lambda-list '(m))
(cl:defmethod channel_group-val ((m <areacom>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hi_driver-msg:channel_group-val is deprecated.  Use hi_driver-msg:channel_group instead.")
  (channel_group m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <areacom>) ostream)
  "Serializes a message object of type '<areacom>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'mode)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'channel)) ostream)
  (cl:let* ((signed (cl:slot-value msg 'angle)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 65536) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'speed)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 65536) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    )
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'channel_group)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'channel_group)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <areacom>) istream)
  "Deserializes a message object of type '<areacom>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'mode)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'channel)) (cl:read-byte istream))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'angle) (cl:if (cl:< unsigned 32768) unsigned (cl:- unsigned 65536))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'speed) (cl:if (cl:< unsigned 32768) unsigned (cl:- unsigned 65536))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'channel_group)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'channel_group)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<areacom>)))
  "Returns string type for a message object of type '<areacom>"
  "hi_driver/areacom")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'areacom)))
  "Returns string type for a message object of type 'areacom"
  "hi_driver/areacom")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<areacom>)))
  "Returns md5sum for a message object of type '<areacom>"
  "7b76e91c05400bb91b663a09316cdc39")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'areacom)))
  "Returns md5sum for a message object of type 'areacom"
  "7b76e91c05400bb91b663a09316cdc39")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<areacom>)))
  "Returns full string definition for message of type '<areacom>"
  (cl:format cl:nil "uint8 mode~%uint8 channel~%int16 angle~%int16 speed~%uint16 channel_group~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'areacom)))
  "Returns full string definition for message of type 'areacom"
  (cl:format cl:nil "uint8 mode~%uint8 channel~%int16 angle~%int16 speed~%uint16 channel_group~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <areacom>))
  (cl:+ 0
     1
     1
     2
     2
     2
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <areacom>))
  "Converts a ROS message object to a list"
  (cl:list 'areacom
    (cl:cons ':mode (mode msg))
    (cl:cons ':channel (channel msg))
    (cl:cons ':angle (angle msg))
    (cl:cons ':speed (speed msg))
    (cl:cons ':channel_group (channel_group msg))
))
