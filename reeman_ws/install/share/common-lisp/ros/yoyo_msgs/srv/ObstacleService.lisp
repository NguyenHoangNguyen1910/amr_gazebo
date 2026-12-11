; Auto-generated. Do not edit!


(cl:in-package yoyo_msgs-srv)


;//! \htmlinclude ObstacleService-request.msg.html

(cl:defclass <ObstacleService-request> (roslisp-msg-protocol:ros-message)
  ((list
    :reader list
    :initarg :list
    :type (cl:vector yoyo_msgs-msg:Form)
   :initform (cl:make-array 0 :element-type 'yoyo_msgs-msg:Form :initial-element (cl:make-instance 'yoyo_msgs-msg:Form))))
)

(cl:defclass ObstacleService-request (<ObstacleService-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ObstacleService-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ObstacleService-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-srv:<ObstacleService-request> is deprecated: use yoyo_msgs-srv:ObstacleService-request instead.")))

(cl:ensure-generic-function 'list-val :lambda-list '(m))
(cl:defmethod list-val ((m <ObstacleService-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:list-val is deprecated.  Use yoyo_msgs-srv:list instead.")
  (list m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ObstacleService-request>) ostream)
  "Serializes a message object of type '<ObstacleService-request>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'list))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'list))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ObstacleService-request>) istream)
  "Deserializes a message object of type '<ObstacleService-request>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'list) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'list)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'yoyo_msgs-msg:Form))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ObstacleService-request>)))
  "Returns string type for a service object of type '<ObstacleService-request>"
  "yoyo_msgs/ObstacleServiceRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ObstacleService-request)))
  "Returns string type for a service object of type 'ObstacleService-request"
  "yoyo_msgs/ObstacleServiceRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ObstacleService-request>)))
  "Returns md5sum for a message object of type '<ObstacleService-request>"
  "6a716bfa49b03d24df0129c7417b28c9")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ObstacleService-request)))
  "Returns md5sum for a message object of type 'ObstacleService-request"
  "6a716bfa49b03d24df0129c7417b28c9")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ObstacleService-request>)))
  "Returns full string definition for message of type '<ObstacleService-request>"
  (cl:format cl:nil "yoyo_msgs/Form[] list~%~%================================================================================~%MSG: yoyo_msgs/Form~%geometry_msgs/Point[] form         ~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ObstacleService-request)))
  "Returns full string definition for message of type 'ObstacleService-request"
  (cl:format cl:nil "yoyo_msgs/Form[] list~%~%================================================================================~%MSG: yoyo_msgs/Form~%geometry_msgs/Point[] form         ~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ObstacleService-request>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'list) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ObstacleService-request>))
  "Converts a ROS message object to a list"
  (cl:list 'ObstacleService-request
    (cl:cons ':list (list msg))
))
;//! \htmlinclude ObstacleService-response.msg.html

(cl:defclass <ObstacleService-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform ""))
)

(cl:defclass ObstacleService-response (<ObstacleService-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ObstacleService-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ObstacleService-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-srv:<ObstacleService-response> is deprecated: use yoyo_msgs-srv:ObstacleService-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <ObstacleService-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:success-val is deprecated.  Use yoyo_msgs-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <ObstacleService-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:message-val is deprecated.  Use yoyo_msgs-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ObstacleService-response>) ostream)
  "Serializes a message object of type '<ObstacleService-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ObstacleService-response>) istream)
  "Deserializes a message object of type '<ObstacleService-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ObstacleService-response>)))
  "Returns string type for a service object of type '<ObstacleService-response>"
  "yoyo_msgs/ObstacleServiceResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ObstacleService-response)))
  "Returns string type for a service object of type 'ObstacleService-response"
  "yoyo_msgs/ObstacleServiceResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ObstacleService-response>)))
  "Returns md5sum for a message object of type '<ObstacleService-response>"
  "6a716bfa49b03d24df0129c7417b28c9")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ObstacleService-response)))
  "Returns md5sum for a message object of type 'ObstacleService-response"
  "6a716bfa49b03d24df0129c7417b28c9")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ObstacleService-response>)))
  "Returns full string definition for message of type '<ObstacleService-response>"
  (cl:format cl:nil "bool success~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ObstacleService-response)))
  "Returns full string definition for message of type 'ObstacleService-response"
  (cl:format cl:nil "bool success~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ObstacleService-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ObstacleService-response>))
  "Converts a ROS message object to a list"
  (cl:list 'ObstacleService-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'ObstacleService)))
  'ObstacleService-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'ObstacleService)))
  'ObstacleService-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ObstacleService)))
  "Returns string type for a service object of type '<ObstacleService>"
  "yoyo_msgs/ObstacleService")