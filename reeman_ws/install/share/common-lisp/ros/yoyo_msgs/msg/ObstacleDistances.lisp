; Auto-generated. Do not edit!


(cl:in-package yoyo_msgs-msg)


;//! \htmlinclude ObstacleDistances.msg.html

(cl:defclass <ObstacleDistances> (roslisp-msg-protocol:ros-message)
  ((obs
    :reader obs
    :initarg :obs
    :type (cl:vector cl:fixnum)
   :initform (cl:make-array 0 :element-type 'cl:fixnum :initial-element 0))
   (obsDouble
    :reader obsDouble
    :initarg :obsDouble
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0)))
)

(cl:defclass ObstacleDistances (<ObstacleDistances>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ObstacleDistances>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ObstacleDistances)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-msg:<ObstacleDistances> is deprecated: use yoyo_msgs-msg:ObstacleDistances instead.")))

(cl:ensure-generic-function 'obs-val :lambda-list '(m))
(cl:defmethod obs-val ((m <ObstacleDistances>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:obs-val is deprecated.  Use yoyo_msgs-msg:obs instead.")
  (obs m))

(cl:ensure-generic-function 'obsDouble-val :lambda-list '(m))
(cl:defmethod obsDouble-val ((m <ObstacleDistances>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:obsDouble-val is deprecated.  Use yoyo_msgs-msg:obsDouble instead.")
  (obsDouble m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ObstacleDistances>) ostream)
  "Serializes a message object of type '<ObstacleDistances>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'obs))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) ele) ostream))
   (cl:slot-value msg 'obs))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'obsDouble))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-double-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream)))
   (cl:slot-value msg 'obsDouble))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ObstacleDistances>) istream)
  "Deserializes a message object of type '<ObstacleDistances>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'obs) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'obs)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:aref vals i)) (cl:read-byte istream)))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'obsDouble) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'obsDouble)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-double-float-bits bits))))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ObstacleDistances>)))
  "Returns string type for a message object of type '<ObstacleDistances>"
  "yoyo_msgs/ObstacleDistances")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ObstacleDistances)))
  "Returns string type for a message object of type 'ObstacleDistances"
  "yoyo_msgs/ObstacleDistances")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ObstacleDistances>)))
  "Returns md5sum for a message object of type '<ObstacleDistances>"
  "489a600fa70f7218e394297e3ec058d2")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ObstacleDistances)))
  "Returns md5sum for a message object of type 'ObstacleDistances"
  "489a600fa70f7218e394297e3ec058d2")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ObstacleDistances>)))
  "Returns full string definition for message of type '<ObstacleDistances>"
  (cl:format cl:nil "# The nearesr obstacles distance array, in every 10 degree distrit, from -90 to 90 degree~%uint8[] obs~%float64[] obsDouble~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ObstacleDistances)))
  "Returns full string definition for message of type 'ObstacleDistances"
  (cl:format cl:nil "# The nearesr obstacles distance array, in every 10 degree distrit, from -90 to 90 degree~%uint8[] obs~%float64[] obsDouble~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ObstacleDistances>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'obs) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 1)))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'obsDouble) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 8)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ObstacleDistances>))
  "Converts a ROS message object to a list"
  (cl:list 'ObstacleDistances
    (cl:cons ':obs (obs msg))
    (cl:cons ':obsDouble (obsDouble msg))
))
