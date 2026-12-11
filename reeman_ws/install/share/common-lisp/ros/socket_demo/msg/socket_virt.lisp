; Auto-generated. Do not edit!


(cl:in-package socket_demo-msg)


;//! \htmlinclude socket_virt.msg.html

(cl:defclass <socket_virt> (roslisp-msg-protocol:ros-message)
  ((x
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
    :initform 0.0)
   (d
    :reader d
    :initarg :d
    :type cl:float
    :initform 0.0)
   (n
    :reader n
    :initarg :n
    :type cl:string
    :initform ""))
)

(cl:defclass socket_virt (<socket_virt>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <socket_virt>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'socket_virt)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name socket_demo-msg:<socket_virt> is deprecated: use socket_demo-msg:socket_virt instead.")))

(cl:ensure-generic-function 'x-val :lambda-list '(m))
(cl:defmethod x-val ((m <socket_virt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader socket_demo-msg:x-val is deprecated.  Use socket_demo-msg:x instead.")
  (x m))

(cl:ensure-generic-function 'y-val :lambda-list '(m))
(cl:defmethod y-val ((m <socket_virt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader socket_demo-msg:y-val is deprecated.  Use socket_demo-msg:y instead.")
  (y m))

(cl:ensure-generic-function 'z-val :lambda-list '(m))
(cl:defmethod z-val ((m <socket_virt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader socket_demo-msg:z-val is deprecated.  Use socket_demo-msg:z instead.")
  (z m))

(cl:ensure-generic-function 'd-val :lambda-list '(m))
(cl:defmethod d-val ((m <socket_virt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader socket_demo-msg:d-val is deprecated.  Use socket_demo-msg:d instead.")
  (d m))

(cl:ensure-generic-function 'n-val :lambda-list '(m))
(cl:defmethod n-val ((m <socket_virt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader socket_demo-msg:n-val is deprecated.  Use socket_demo-msg:n instead.")
  (n m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <socket_virt>) ostream)
  "Serializes a message object of type '<socket_virt>"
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
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'd))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'n))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'n))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <socket_virt>) istream)
  "Deserializes a message object of type '<socket_virt>"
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
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'd) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'n) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'n) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<socket_virt>)))
  "Returns string type for a message object of type '<socket_virt>"
  "socket_demo/socket_virt")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'socket_virt)))
  "Returns string type for a message object of type 'socket_virt"
  "socket_demo/socket_virt")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<socket_virt>)))
  "Returns md5sum for a message object of type '<socket_virt>"
  "a76c63f8c79da7f4da5bc2dc3b4a1259")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'socket_virt)))
  "Returns md5sum for a message object of type 'socket_virt"
  "a76c63f8c79da7f4da5bc2dc3b4a1259")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<socket_virt>)))
  "Returns full string definition for message of type '<socket_virt>"
  (cl:format cl:nil "float32 x~%float32 y~%float32 z~%float32 d~%string  n~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'socket_virt)))
  "Returns full string definition for message of type 'socket_virt"
  (cl:format cl:nil "float32 x~%float32 y~%float32 z~%float32 d~%string  n~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <socket_virt>))
  (cl:+ 0
     4
     4
     4
     4
     4 (cl:length (cl:slot-value msg 'n))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <socket_virt>))
  "Converts a ROS message object to a list"
  (cl:list 'socket_virt
    (cl:cons ':x (x msg))
    (cl:cons ':y (y msg))
    (cl:cons ':z (z msg))
    (cl:cons ':d (d msg))
    (cl:cons ':n (n msg))
))
