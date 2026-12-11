; Auto-generated. Do not edit!


(cl:in-package yoyo_msgs-msg)


;//! \htmlinclude MakePlan.msg.html

(cl:defclass <MakePlan> (roslisp-msg-protocol:ros-message)
  ((name
    :reader name
    :initarg :name
    :type cl:string
    :initform "")
   (mode
    :reader mode
    :initarg :mode
    :type cl:fixnum
    :initform 0)
   (tolerance
    :reader tolerance
    :initarg :tolerance
    :type cl:float
    :initform 0.0)
   (x
    :reader x
    :initarg :x
    :type cl:float
    :initform 0.0)
   (y
    :reader y
    :initarg :y
    :type cl:float
    :initform 0.0)
   (z
    :reader z
    :initarg :z
    :type cl:float
    :initform 0.0))
)

(cl:defclass MakePlan (<MakePlan>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MakePlan>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MakePlan)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-msg:<MakePlan> is deprecated: use yoyo_msgs-msg:MakePlan instead.")))

(cl:ensure-generic-function 'name-val :lambda-list '(m))
(cl:defmethod name-val ((m <MakePlan>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:name-val is deprecated.  Use yoyo_msgs-msg:name instead.")
  (name m))

(cl:ensure-generic-function 'mode-val :lambda-list '(m))
(cl:defmethod mode-val ((m <MakePlan>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:mode-val is deprecated.  Use yoyo_msgs-msg:mode instead.")
  (mode m))

(cl:ensure-generic-function 'tolerance-val :lambda-list '(m))
(cl:defmethod tolerance-val ((m <MakePlan>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:tolerance-val is deprecated.  Use yoyo_msgs-msg:tolerance instead.")
  (tolerance m))

(cl:ensure-generic-function 'x-val :lambda-list '(m))
(cl:defmethod x-val ((m <MakePlan>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:x-val is deprecated.  Use yoyo_msgs-msg:x instead.")
  (x m))

(cl:ensure-generic-function 'y-val :lambda-list '(m))
(cl:defmethod y-val ((m <MakePlan>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:y-val is deprecated.  Use yoyo_msgs-msg:y instead.")
  (y m))

(cl:ensure-generic-function 'z-val :lambda-list '(m))
(cl:defmethod z-val ((m <MakePlan>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:z-val is deprecated.  Use yoyo_msgs-msg:z instead.")
  (z m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<MakePlan>)))
    "Constants for message type '<MakePlan>"
  '((:POINT . 0)
    (:DEFINED . 1))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'MakePlan)))
    "Constants for message type 'MakePlan"
  '((:POINT . 0)
    (:DEFINED . 1))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MakePlan>) ostream)
  "Serializes a message object of type '<MakePlan>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'name))
  (cl:let* ((signed (cl:slot-value msg 'mode)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'tolerance))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'x))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'y))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'z))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MakePlan>) istream)
  "Deserializes a message object of type '<MakePlan>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'mode) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'tolerance) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'x) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'y) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'z) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MakePlan>)))
  "Returns string type for a message object of type '<MakePlan>"
  "yoyo_msgs/MakePlan")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MakePlan)))
  "Returns string type for a message object of type 'MakePlan"
  "yoyo_msgs/MakePlan")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MakePlan>)))
  "Returns md5sum for a message object of type '<MakePlan>"
  "edbf2349d87863eff0b0f0a91606ec64")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MakePlan)))
  "Returns md5sum for a message object of type 'MakePlan"
  "edbf2349d87863eff0b0f0a91606ec64")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MakePlan>)))
  "Returns full string definition for message of type '<MakePlan>"
  (cl:format cl:nil "string name~%int8 mode~%float32 tolerance~%float32 x~%float32 y~%float32 z~%~%int8 POINT = 0~%int8 DEFINED = 1~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MakePlan)))
  "Returns full string definition for message of type 'MakePlan"
  (cl:format cl:nil "string name~%int8 mode~%float32 tolerance~%float32 x~%float32 y~%float32 z~%~%int8 POINT = 0~%int8 DEFINED = 1~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MakePlan>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'name))
     1
     4
     4
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MakePlan>))
  "Converts a ROS message object to a list"
  (cl:list 'MakePlan
    (cl:cons ':name (name msg))
    (cl:cons ':mode (mode msg))
    (cl:cons ':tolerance (tolerance msg))
    (cl:cons ':x (x msg))
    (cl:cons ':y (y msg))
    (cl:cons ':z (z msg))
))
