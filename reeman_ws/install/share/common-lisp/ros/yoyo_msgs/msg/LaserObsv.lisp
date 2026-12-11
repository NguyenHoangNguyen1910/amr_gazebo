; Auto-generated. Do not edit!


(cl:in-package yoyo_msgs-msg)


;//! \htmlinclude LaserObsv.msg.html

(cl:defclass <LaserObsv> (roslisp-msg-protocol:ros-message)
  ((front_min
    :reader front_min
    :initarg :front_min
    :type cl:float
    :initform 0.0)
   (back_min
    :reader back_min
    :initarg :back_min
    :type cl:float
    :initform 0.0)
   (left_min
    :reader left_min
    :initarg :left_min
    :type cl:float
    :initform 0.0)
   (right_min
    :reader right_min
    :initarg :right_min
    :type cl:float
    :initform 0.0))
)

(cl:defclass LaserObsv (<LaserObsv>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LaserObsv>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LaserObsv)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-msg:<LaserObsv> is deprecated: use yoyo_msgs-msg:LaserObsv instead.")))

(cl:ensure-generic-function 'front_min-val :lambda-list '(m))
(cl:defmethod front_min-val ((m <LaserObsv>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:front_min-val is deprecated.  Use yoyo_msgs-msg:front_min instead.")
  (front_min m))

(cl:ensure-generic-function 'back_min-val :lambda-list '(m))
(cl:defmethod back_min-val ((m <LaserObsv>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:back_min-val is deprecated.  Use yoyo_msgs-msg:back_min instead.")
  (back_min m))

(cl:ensure-generic-function 'left_min-val :lambda-list '(m))
(cl:defmethod left_min-val ((m <LaserObsv>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:left_min-val is deprecated.  Use yoyo_msgs-msg:left_min instead.")
  (left_min m))

(cl:ensure-generic-function 'right_min-val :lambda-list '(m))
(cl:defmethod right_min-val ((m <LaserObsv>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:right_min-val is deprecated.  Use yoyo_msgs-msg:right_min instead.")
  (right_min m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LaserObsv>) ostream)
  "Serializes a message object of type '<LaserObsv>"
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'front_min))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'back_min))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'left_min))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'right_min))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LaserObsv>) istream)
  "Deserializes a message object of type '<LaserObsv>"
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'front_min) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'back_min) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'left_min) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'right_min) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LaserObsv>)))
  "Returns string type for a message object of type '<LaserObsv>"
  "yoyo_msgs/LaserObsv")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LaserObsv)))
  "Returns string type for a message object of type 'LaserObsv"
  "yoyo_msgs/LaserObsv")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LaserObsv>)))
  "Returns md5sum for a message object of type '<LaserObsv>"
  "124270bdc3f351ae0c548cd7f576e8d0")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LaserObsv)))
  "Returns md5sum for a message object of type 'LaserObsv"
  "124270bdc3f351ae0c548cd7f576e8d0")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LaserObsv>)))
  "Returns full string definition for message of type '<LaserObsv>"
  (cl:format cl:nil "float32 front_min~%float32 back_min~%float32 left_min~%float32 right_min~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LaserObsv)))
  "Returns full string definition for message of type 'LaserObsv"
  (cl:format cl:nil "float32 front_min~%float32 back_min~%float32 left_min~%float32 right_min~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LaserObsv>))
  (cl:+ 0
     4
     4
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LaserObsv>))
  "Converts a ROS message object to a list"
  (cl:list 'LaserObsv
    (cl:cons ':front_min (front_min msg))
    (cl:cons ':back_min (back_min msg))
    (cl:cons ':left_min (left_min msg))
    (cl:cons ':right_min (right_min msg))
))
