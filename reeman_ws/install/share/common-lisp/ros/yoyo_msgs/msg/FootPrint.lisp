; Auto-generated. Do not edit!


(cl:in-package yoyo_msgs-msg)


;//! \htmlinclude FootPrint.msg.html

(cl:defclass <FootPrint> (roslisp-msg-protocol:ros-message)
  ((length
    :reader length
    :initarg :length
    :type cl:float
    :initform 0.0)
   (width
    :reader width
    :initarg :width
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
   (d_x
    :reader d_x
    :initarg :d_x
    :type cl:float
    :initform 0.0)
   (d_y
    :reader d_y
    :initarg :d_y
    :type cl:float
    :initform 0.0)
   (inflation_radius
    :reader inflation_radius
    :initarg :inflation_radius
    :type cl:float
    :initform 0.0))
)

(cl:defclass FootPrint (<FootPrint>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <FootPrint>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'FootPrint)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-msg:<FootPrint> is deprecated: use yoyo_msgs-msg:FootPrint instead.")))

(cl:ensure-generic-function 'length-val :lambda-list '(m))
(cl:defmethod length-val ((m <FootPrint>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:length-val is deprecated.  Use yoyo_msgs-msg:length instead.")
  (length m))

(cl:ensure-generic-function 'width-val :lambda-list '(m))
(cl:defmethod width-val ((m <FootPrint>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:width-val is deprecated.  Use yoyo_msgs-msg:width instead.")
  (width m))

(cl:ensure-generic-function 'x-val :lambda-list '(m))
(cl:defmethod x-val ((m <FootPrint>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:x-val is deprecated.  Use yoyo_msgs-msg:x instead.")
  (x m))

(cl:ensure-generic-function 'y-val :lambda-list '(m))
(cl:defmethod y-val ((m <FootPrint>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:y-val is deprecated.  Use yoyo_msgs-msg:y instead.")
  (y m))

(cl:ensure-generic-function 'd_x-val :lambda-list '(m))
(cl:defmethod d_x-val ((m <FootPrint>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:d_x-val is deprecated.  Use yoyo_msgs-msg:d_x instead.")
  (d_x m))

(cl:ensure-generic-function 'd_y-val :lambda-list '(m))
(cl:defmethod d_y-val ((m <FootPrint>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:d_y-val is deprecated.  Use yoyo_msgs-msg:d_y instead.")
  (d_y m))

(cl:ensure-generic-function 'inflation_radius-val :lambda-list '(m))
(cl:defmethod inflation_radius-val ((m <FootPrint>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:inflation_radius-val is deprecated.  Use yoyo_msgs-msg:inflation_radius instead.")
  (inflation_radius m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <FootPrint>) ostream)
  "Serializes a message object of type '<FootPrint>"
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'length))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'width))))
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
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'd_x))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'd_y))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'inflation_radius))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <FootPrint>) istream)
  "Deserializes a message object of type '<FootPrint>"
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'length) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'width) (roslisp-utils:decode-single-float-bits bits)))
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
    (cl:setf (cl:slot-value msg 'd_x) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'd_y) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'inflation_radius) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<FootPrint>)))
  "Returns string type for a message object of type '<FootPrint>"
  "yoyo_msgs/FootPrint")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'FootPrint)))
  "Returns string type for a message object of type 'FootPrint"
  "yoyo_msgs/FootPrint")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<FootPrint>)))
  "Returns md5sum for a message object of type '<FootPrint>"
  "36227096ed4e7876ed28904c6d6cefcb")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'FootPrint)))
  "Returns md5sum for a message object of type 'FootPrint"
  "36227096ed4e7876ed28904c6d6cefcb")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<FootPrint>)))
  "Returns full string definition for message of type '<FootPrint>"
  (cl:format cl:nil "float32 length~%float32 width~%float32 x~%float32 y~%float32 d_x~%float32 d_y~%float32 inflation_radius~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'FootPrint)))
  "Returns full string definition for message of type 'FootPrint"
  (cl:format cl:nil "float32 length~%float32 width~%float32 x~%float32 y~%float32 d_x~%float32 d_y~%float32 inflation_radius~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <FootPrint>))
  (cl:+ 0
     4
     4
     4
     4
     4
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <FootPrint>))
  "Converts a ROS message object to a list"
  (cl:list 'FootPrint
    (cl:cons ':length (length msg))
    (cl:cons ':width (width msg))
    (cl:cons ':x (x msg))
    (cl:cons ':y (y msg))
    (cl:cons ':d_x (d_x msg))
    (cl:cons ':d_y (d_y msg))
    (cl:cons ':inflation_radius (inflation_radius msg))
))
