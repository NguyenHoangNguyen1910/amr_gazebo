; Auto-generated. Do not edit!


(cl:in-package yoyo_msgs-srv)


;//! \htmlinclude RecordPlanService-request.msg.html

(cl:defclass <RecordPlanService-request> (roslisp-msg-protocol:ros-message)
  ((cmd
    :reader cmd
    :initarg :cmd
    :type cl:fixnum
    :initform 0))
)

(cl:defclass RecordPlanService-request (<RecordPlanService-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <RecordPlanService-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'RecordPlanService-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-srv:<RecordPlanService-request> is deprecated: use yoyo_msgs-srv:RecordPlanService-request instead.")))

(cl:ensure-generic-function 'cmd-val :lambda-list '(m))
(cl:defmethod cmd-val ((m <RecordPlanService-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:cmd-val is deprecated.  Use yoyo_msgs-srv:cmd instead.")
  (cmd m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<RecordPlanService-request>)))
    "Constants for message type '<RecordPlanService-request>"
  '((:START_RECORD . 0)
    (:STOP_RECORD . 1))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'RecordPlanService-request)))
    "Constants for message type 'RecordPlanService-request"
  '((:START_RECORD . 0)
    (:STOP_RECORD . 1))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <RecordPlanService-request>) ostream)
  "Serializes a message object of type '<RecordPlanService-request>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'cmd)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <RecordPlanService-request>) istream)
  "Deserializes a message object of type '<RecordPlanService-request>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'cmd)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<RecordPlanService-request>)))
  "Returns string type for a service object of type '<RecordPlanService-request>"
  "yoyo_msgs/RecordPlanServiceRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'RecordPlanService-request)))
  "Returns string type for a service object of type 'RecordPlanService-request"
  "yoyo_msgs/RecordPlanServiceRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<RecordPlanService-request>)))
  "Returns md5sum for a message object of type '<RecordPlanService-request>"
  "7f148b4c1494e00c82c97beb738a2a86")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'RecordPlanService-request)))
  "Returns md5sum for a message object of type 'RecordPlanService-request"
  "7f148b4c1494e00c82c97beb738a2a86")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<RecordPlanService-request>)))
  "Returns full string definition for message of type '<RecordPlanService-request>"
  (cl:format cl:nil "uint8 cmd~%uint8 START_RECORD=0~%uint8 STOP_RECORD=1~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'RecordPlanService-request)))
  "Returns full string definition for message of type 'RecordPlanService-request"
  (cl:format cl:nil "uint8 cmd~%uint8 START_RECORD=0~%uint8 STOP_RECORD=1~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <RecordPlanService-request>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <RecordPlanService-request>))
  "Converts a ROS message object to a list"
  (cl:list 'RecordPlanService-request
    (cl:cons ':cmd (cmd msg))
))
;//! \htmlinclude RecordPlanService-response.msg.html

(cl:defclass <RecordPlanService-response> (roslisp-msg-protocol:ros-message)
  ((result
    :reader result
    :initarg :result
    :type cl:fixnum
    :initform 0))
)

(cl:defclass RecordPlanService-response (<RecordPlanService-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <RecordPlanService-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'RecordPlanService-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-srv:<RecordPlanService-response> is deprecated: use yoyo_msgs-srv:RecordPlanService-response instead.")))

(cl:ensure-generic-function 'result-val :lambda-list '(m))
(cl:defmethod result-val ((m <RecordPlanService-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:result-val is deprecated.  Use yoyo_msgs-srv:result instead.")
  (result m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<RecordPlanService-response>)))
    "Constants for message type '<RecordPlanService-response>"
  '((:RESULT_SUCCESS . 0)
    (:RESULT_FAIL . 1))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'RecordPlanService-response)))
    "Constants for message type 'RecordPlanService-response"
  '((:RESULT_SUCCESS . 0)
    (:RESULT_FAIL . 1))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <RecordPlanService-response>) ostream)
  "Serializes a message object of type '<RecordPlanService-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'result)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <RecordPlanService-response>) istream)
  "Deserializes a message object of type '<RecordPlanService-response>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'result)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<RecordPlanService-response>)))
  "Returns string type for a service object of type '<RecordPlanService-response>"
  "yoyo_msgs/RecordPlanServiceResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'RecordPlanService-response)))
  "Returns string type for a service object of type 'RecordPlanService-response"
  "yoyo_msgs/RecordPlanServiceResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<RecordPlanService-response>)))
  "Returns md5sum for a message object of type '<RecordPlanService-response>"
  "7f148b4c1494e00c82c97beb738a2a86")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'RecordPlanService-response)))
  "Returns md5sum for a message object of type 'RecordPlanService-response"
  "7f148b4c1494e00c82c97beb738a2a86")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<RecordPlanService-response>)))
  "Returns full string definition for message of type '<RecordPlanService-response>"
  (cl:format cl:nil "# Result code defintions~%uint8 RESULT_SUCCESS=0~%uint8 RESULT_FAIL=1~%uint8 result~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'RecordPlanService-response)))
  "Returns full string definition for message of type 'RecordPlanService-response"
  (cl:format cl:nil "# Result code defintions~%uint8 RESULT_SUCCESS=0~%uint8 RESULT_FAIL=1~%uint8 result~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <RecordPlanService-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <RecordPlanService-response>))
  "Converts a ROS message object to a list"
  (cl:list 'RecordPlanService-response
    (cl:cons ':result (result msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'RecordPlanService)))
  'RecordPlanService-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'RecordPlanService)))
  'RecordPlanService-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'RecordPlanService)))
  "Returns string type for a service object of type '<RecordPlanService>"
  "yoyo_msgs/RecordPlanService")