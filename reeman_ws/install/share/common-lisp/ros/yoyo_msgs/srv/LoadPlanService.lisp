; Auto-generated. Do not edit!


(cl:in-package yoyo_msgs-srv)


;//! \htmlinclude LoadPlanService-request.msg.html

(cl:defclass <LoadPlanService-request> (roslisp-msg-protocol:ros-message)
  ((cmd
    :reader cmd
    :initarg :cmd
    :type cl:fixnum
    :initform 0)
   (name
    :reader name
    :initarg :name
    :type cl:string
    :initform ""))
)

(cl:defclass LoadPlanService-request (<LoadPlanService-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LoadPlanService-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LoadPlanService-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-srv:<LoadPlanService-request> is deprecated: use yoyo_msgs-srv:LoadPlanService-request instead.")))

(cl:ensure-generic-function 'cmd-val :lambda-list '(m))
(cl:defmethod cmd-val ((m <LoadPlanService-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:cmd-val is deprecated.  Use yoyo_msgs-srv:cmd instead.")
  (cmd m))

(cl:ensure-generic-function 'name-val :lambda-list '(m))
(cl:defmethod name-val ((m <LoadPlanService-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:name-val is deprecated.  Use yoyo_msgs-srv:name instead.")
  (name m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<LoadPlanService-request>)))
    "Constants for message type '<LoadPlanService-request>"
  '((:CLEAR . 0)
    (:LOAD . 1)
    (:SETS . 2))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'LoadPlanService-request)))
    "Constants for message type 'LoadPlanService-request"
  '((:CLEAR . 0)
    (:LOAD . 1)
    (:SETS . 2))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LoadPlanService-request>) ostream)
  "Serializes a message object of type '<LoadPlanService-request>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'cmd)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'name))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LoadPlanService-request>) istream)
  "Deserializes a message object of type '<LoadPlanService-request>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'cmd)) (cl:read-byte istream))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LoadPlanService-request>)))
  "Returns string type for a service object of type '<LoadPlanService-request>"
  "yoyo_msgs/LoadPlanServiceRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LoadPlanService-request)))
  "Returns string type for a service object of type 'LoadPlanService-request"
  "yoyo_msgs/LoadPlanServiceRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LoadPlanService-request>)))
  "Returns md5sum for a message object of type '<LoadPlanService-request>"
  "0d4dca4b63bbadc6487025d0ce3293b9")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LoadPlanService-request)))
  "Returns md5sum for a message object of type 'LoadPlanService-request"
  "0d4dca4b63bbadc6487025d0ce3293b9")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LoadPlanService-request>)))
  "Returns full string definition for message of type '<LoadPlanService-request>"
  (cl:format cl:nil "uint8 cmd~%string name~%uint8 CLEAR=0~%uint8 LOAD=1~%uint8 SETS=2~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LoadPlanService-request)))
  "Returns full string definition for message of type 'LoadPlanService-request"
  (cl:format cl:nil "uint8 cmd~%string name~%uint8 CLEAR=0~%uint8 LOAD=1~%uint8 SETS=2~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LoadPlanService-request>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'name))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LoadPlanService-request>))
  "Converts a ROS message object to a list"
  (cl:list 'LoadPlanService-request
    (cl:cons ':cmd (cmd msg))
    (cl:cons ':name (name msg))
))
;//! \htmlinclude LoadPlanService-response.msg.html

(cl:defclass <LoadPlanService-response> (roslisp-msg-protocol:ros-message)
  ((result
    :reader result
    :initarg :result
    :type cl:fixnum
    :initform 0)
   (type
    :reader type
    :initarg :type
    :type cl:string
    :initform "")
   (pose
    :reader pose
    :initarg :pose
    :type geometry_msgs-msg:Pose
    :initform (cl:make-instance 'geometry_msgs-msg:Pose)))
)

(cl:defclass LoadPlanService-response (<LoadPlanService-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LoadPlanService-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LoadPlanService-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-srv:<LoadPlanService-response> is deprecated: use yoyo_msgs-srv:LoadPlanService-response instead.")))

(cl:ensure-generic-function 'result-val :lambda-list '(m))
(cl:defmethod result-val ((m <LoadPlanService-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:result-val is deprecated.  Use yoyo_msgs-srv:result instead.")
  (result m))

(cl:ensure-generic-function 'type-val :lambda-list '(m))
(cl:defmethod type-val ((m <LoadPlanService-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:type-val is deprecated.  Use yoyo_msgs-srv:type instead.")
  (type m))

(cl:ensure-generic-function 'pose-val :lambda-list '(m))
(cl:defmethod pose-val ((m <LoadPlanService-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:pose-val is deprecated.  Use yoyo_msgs-srv:pose instead.")
  (pose m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<LoadPlanService-response>)))
    "Constants for message type '<LoadPlanService-response>"
  '((:RESULT_SUCCESS . 0)
    (:RESULT_FAIL . 1))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'LoadPlanService-response)))
    "Constants for message type 'LoadPlanService-response"
  '((:RESULT_SUCCESS . 0)
    (:RESULT_FAIL . 1))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LoadPlanService-response>) ostream)
  "Serializes a message object of type '<LoadPlanService-response>"
  (cl:let* ((signed (cl:slot-value msg 'result)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'type))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'type))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'pose) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LoadPlanService-response>) istream)
  "Deserializes a message object of type '<LoadPlanService-response>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'result) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'type) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'type) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'pose) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LoadPlanService-response>)))
  "Returns string type for a service object of type '<LoadPlanService-response>"
  "yoyo_msgs/LoadPlanServiceResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LoadPlanService-response)))
  "Returns string type for a service object of type 'LoadPlanService-response"
  "yoyo_msgs/LoadPlanServiceResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LoadPlanService-response>)))
  "Returns md5sum for a message object of type '<LoadPlanService-response>"
  "0d4dca4b63bbadc6487025d0ce3293b9")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LoadPlanService-response)))
  "Returns md5sum for a message object of type 'LoadPlanService-response"
  "0d4dca4b63bbadc6487025d0ce3293b9")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LoadPlanService-response>)))
  "Returns full string definition for message of type '<LoadPlanService-response>"
  (cl:format cl:nil "uint8 RESULT_SUCCESS=0~%uint8 RESULT_FAIL=1~%int8 result~%string type~%geometry_msgs/Pose pose~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LoadPlanService-response)))
  "Returns full string definition for message of type 'LoadPlanService-response"
  (cl:format cl:nil "uint8 RESULT_SUCCESS=0~%uint8 RESULT_FAIL=1~%int8 result~%string type~%geometry_msgs/Pose pose~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LoadPlanService-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'type))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'pose))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LoadPlanService-response>))
  "Converts a ROS message object to a list"
  (cl:list 'LoadPlanService-response
    (cl:cons ':result (result msg))
    (cl:cons ':type (type msg))
    (cl:cons ':pose (pose msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'LoadPlanService)))
  'LoadPlanService-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'LoadPlanService)))
  'LoadPlanService-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LoadPlanService)))
  "Returns string type for a service object of type '<LoadPlanService>"
  "yoyo_msgs/LoadPlanService")