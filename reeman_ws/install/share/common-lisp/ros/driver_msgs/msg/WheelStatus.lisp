; Auto-generated. Do not edit!


(cl:in-package driver_msgs-msg)


;//! \htmlinclude WheelStatus.msg.html

(cl:defclass <WheelStatus> (roslisp-msg-protocol:ros-message)
  ((status
    :reader status
    :initarg :status
    :type cl:fixnum
    :initform 0)
   (current_l
    :reader current_l
    :initarg :current_l
    :type cl:fixnum
    :initform 0)
   (current_r
    :reader current_r
    :initarg :current_r
    :type cl:fixnum
    :initform 0)
   (temp_l
    :reader temp_l
    :initarg :temp_l
    :type cl:fixnum
    :initform 0)
   (temp_r
    :reader temp_r
    :initarg :temp_r
    :type cl:fixnum
    :initform 0)
   (drive_templ
    :reader drive_templ
    :initarg :drive_templ
    :type cl:fixnum
    :initform 0)
   (drive_tempr
    :reader drive_tempr
    :initarg :drive_tempr
    :type cl:fixnum
    :initform 0)
   (error_l
    :reader error_l
    :initarg :error_l
    :type cl:fixnum
    :initform 0)
   (error_r
    :reader error_r
    :initarg :error_r
    :type cl:fixnum
    :initform 0)
   (version
    :reader version
    :initarg :version
    :type cl:string
    :initform "")
   (model
    :reader model
    :initarg :model
    :type cl:string
    :initform ""))
)

(cl:defclass WheelStatus (<WheelStatus>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <WheelStatus>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'WheelStatus)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name driver_msgs-msg:<WheelStatus> is deprecated: use driver_msgs-msg:WheelStatus instead.")))

(cl:ensure-generic-function 'status-val :lambda-list '(m))
(cl:defmethod status-val ((m <WheelStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:status-val is deprecated.  Use driver_msgs-msg:status instead.")
  (status m))

(cl:ensure-generic-function 'current_l-val :lambda-list '(m))
(cl:defmethod current_l-val ((m <WheelStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:current_l-val is deprecated.  Use driver_msgs-msg:current_l instead.")
  (current_l m))

(cl:ensure-generic-function 'current_r-val :lambda-list '(m))
(cl:defmethod current_r-val ((m <WheelStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:current_r-val is deprecated.  Use driver_msgs-msg:current_r instead.")
  (current_r m))

(cl:ensure-generic-function 'temp_l-val :lambda-list '(m))
(cl:defmethod temp_l-val ((m <WheelStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:temp_l-val is deprecated.  Use driver_msgs-msg:temp_l instead.")
  (temp_l m))

(cl:ensure-generic-function 'temp_r-val :lambda-list '(m))
(cl:defmethod temp_r-val ((m <WheelStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:temp_r-val is deprecated.  Use driver_msgs-msg:temp_r instead.")
  (temp_r m))

(cl:ensure-generic-function 'drive_templ-val :lambda-list '(m))
(cl:defmethod drive_templ-val ((m <WheelStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:drive_templ-val is deprecated.  Use driver_msgs-msg:drive_templ instead.")
  (drive_templ m))

(cl:ensure-generic-function 'drive_tempr-val :lambda-list '(m))
(cl:defmethod drive_tempr-val ((m <WheelStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:drive_tempr-val is deprecated.  Use driver_msgs-msg:drive_tempr instead.")
  (drive_tempr m))

(cl:ensure-generic-function 'error_l-val :lambda-list '(m))
(cl:defmethod error_l-val ((m <WheelStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:error_l-val is deprecated.  Use driver_msgs-msg:error_l instead.")
  (error_l m))

(cl:ensure-generic-function 'error_r-val :lambda-list '(m))
(cl:defmethod error_r-val ((m <WheelStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:error_r-val is deprecated.  Use driver_msgs-msg:error_r instead.")
  (error_r m))

(cl:ensure-generic-function 'version-val :lambda-list '(m))
(cl:defmethod version-val ((m <WheelStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:version-val is deprecated.  Use driver_msgs-msg:version instead.")
  (version m))

(cl:ensure-generic-function 'model-val :lambda-list '(m))
(cl:defmethod model-val ((m <WheelStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:model-val is deprecated.  Use driver_msgs-msg:model instead.")
  (model m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <WheelStatus>) ostream)
  "Serializes a message object of type '<WheelStatus>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'status)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'status)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'current_l)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'current_l)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'current_r)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'current_r)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'temp_l)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'temp_l)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'temp_r)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'temp_r)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'drive_templ)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'drive_templ)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'drive_tempr)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'drive_tempr)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'error_l)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'error_l)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'error_r)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'error_r)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'version))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'version))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'model))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'model))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <WheelStatus>) istream)
  "Deserializes a message object of type '<WheelStatus>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'status)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'status)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'current_l)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'current_l)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'current_r)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'current_r)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'temp_l)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'temp_l)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'temp_r)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'temp_r)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'drive_templ)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'drive_templ)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'drive_tempr)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'drive_tempr)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'error_l)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'error_l)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'error_r)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'error_r)) (cl:read-byte istream))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'version) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'version) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'model) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'model) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<WheelStatus>)))
  "Returns string type for a message object of type '<WheelStatus>"
  "driver_msgs/WheelStatus")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'WheelStatus)))
  "Returns string type for a message object of type 'WheelStatus"
  "driver_msgs/WheelStatus")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<WheelStatus>)))
  "Returns md5sum for a message object of type '<WheelStatus>"
  "b18ae0ebc141414fad58c6a8c82e2c65")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'WheelStatus)))
  "Returns md5sum for a message object of type 'WheelStatus"
  "b18ae0ebc141414fad58c6a8c82e2c65")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<WheelStatus>)))
  "Returns full string definition for message of type '<WheelStatus>"
  (cl:format cl:nil "uint16 status~%uint16 current_l~%uint16 current_r~%uint16 temp_l~%uint16 temp_r~%uint16 drive_templ~%uint16 drive_tempr~%uint16 error_l~%uint16 error_r~%string version~%string model~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'WheelStatus)))
  "Returns full string definition for message of type 'WheelStatus"
  (cl:format cl:nil "uint16 status~%uint16 current_l~%uint16 current_r~%uint16 temp_l~%uint16 temp_r~%uint16 drive_templ~%uint16 drive_tempr~%uint16 error_l~%uint16 error_r~%string version~%string model~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <WheelStatus>))
  (cl:+ 0
     2
     2
     2
     2
     2
     2
     2
     2
     2
     4 (cl:length (cl:slot-value msg 'version))
     4 (cl:length (cl:slot-value msg 'model))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <WheelStatus>))
  "Converts a ROS message object to a list"
  (cl:list 'WheelStatus
    (cl:cons ':status (status msg))
    (cl:cons ':current_l (current_l msg))
    (cl:cons ':current_r (current_r msg))
    (cl:cons ':temp_l (temp_l msg))
    (cl:cons ':temp_r (temp_r msg))
    (cl:cons ':drive_templ (drive_templ msg))
    (cl:cons ':drive_tempr (drive_tempr msg))
    (cl:cons ':error_l (error_l msg))
    (cl:cons ':error_r (error_r msg))
    (cl:cons ':version (version msg))
    (cl:cons ':model (model msg))
))
