; Auto-generated. Do not edit!


(cl:in-package ltme_node-srv)


;//! \htmlinclude QueryModel-request.msg.html

(cl:defclass <QueryModel-request> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass QueryModel-request (<QueryModel-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <QueryModel-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'QueryModel-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name ltme_node-srv:<QueryModel-request> is deprecated: use ltme_node-srv:QueryModel-request instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <QueryModel-request>) ostream)
  "Serializes a message object of type '<QueryModel-request>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <QueryModel-request>) istream)
  "Deserializes a message object of type '<QueryModel-request>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<QueryModel-request>)))
  "Returns string type for a service object of type '<QueryModel-request>"
  "ltme_node/QueryModelRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'QueryModel-request)))
  "Returns string type for a service object of type 'QueryModel-request"
  "ltme_node/QueryModelRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<QueryModel-request>)))
  "Returns md5sum for a message object of type '<QueryModel-request>"
  "0147e4f36cba5cda7fa39c089e493413")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'QueryModel-request)))
  "Returns md5sum for a message object of type 'QueryModel-request"
  "0147e4f36cba5cda7fa39c089e493413")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<QueryModel-request>)))
  "Returns full string definition for message of type '<QueryModel-request>"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'QueryModel-request)))
  "Returns full string definition for message of type 'QueryModel-request"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <QueryModel-request>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <QueryModel-request>))
  "Converts a ROS message object to a list"
  (cl:list 'QueryModel-request
))
;//! \htmlinclude QueryModel-response.msg.html

(cl:defclass <QueryModel-response> (roslisp-msg-protocol:ros-message)
  ((model
    :reader model
    :initarg :model
    :type cl:string
    :initform ""))
)

(cl:defclass QueryModel-response (<QueryModel-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <QueryModel-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'QueryModel-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name ltme_node-srv:<QueryModel-response> is deprecated: use ltme_node-srv:QueryModel-response instead.")))

(cl:ensure-generic-function 'model-val :lambda-list '(m))
(cl:defmethod model-val ((m <QueryModel-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader ltme_node-srv:model-val is deprecated.  Use ltme_node-srv:model instead.")
  (model m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <QueryModel-response>) ostream)
  "Serializes a message object of type '<QueryModel-response>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'model))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'model))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <QueryModel-response>) istream)
  "Deserializes a message object of type '<QueryModel-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<QueryModel-response>)))
  "Returns string type for a service object of type '<QueryModel-response>"
  "ltme_node/QueryModelResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'QueryModel-response)))
  "Returns string type for a service object of type 'QueryModel-response"
  "ltme_node/QueryModelResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<QueryModel-response>)))
  "Returns md5sum for a message object of type '<QueryModel-response>"
  "0147e4f36cba5cda7fa39c089e493413")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'QueryModel-response)))
  "Returns md5sum for a message object of type 'QueryModel-response"
  "0147e4f36cba5cda7fa39c089e493413")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<QueryModel-response>)))
  "Returns full string definition for message of type '<QueryModel-response>"
  (cl:format cl:nil "string model~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'QueryModel-response)))
  "Returns full string definition for message of type 'QueryModel-response"
  (cl:format cl:nil "string model~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <QueryModel-response>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'model))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <QueryModel-response>))
  "Converts a ROS message object to a list"
  (cl:list 'QueryModel-response
    (cl:cons ':model (model msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'QueryModel)))
  'QueryModel-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'QueryModel)))
  'QueryModel-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'QueryModel)))
  "Returns string type for a service object of type '<QueryModel>"
  "ltme_node/QueryModel")