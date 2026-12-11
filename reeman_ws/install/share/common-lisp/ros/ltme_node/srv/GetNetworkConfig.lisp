; Auto-generated. Do not edit!


(cl:in-package ltme_node-srv)


;//! \htmlinclude GetNetworkConfig-request.msg.html

(cl:defclass <GetNetworkConfig-request> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass GetNetworkConfig-request (<GetNetworkConfig-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <GetNetworkConfig-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'GetNetworkConfig-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name ltme_node-srv:<GetNetworkConfig-request> is deprecated: use ltme_node-srv:GetNetworkConfig-request instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <GetNetworkConfig-request>) ostream)
  "Serializes a message object of type '<GetNetworkConfig-request>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <GetNetworkConfig-request>) istream)
  "Deserializes a message object of type '<GetNetworkConfig-request>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<GetNetworkConfig-request>)))
  "Returns string type for a service object of type '<GetNetworkConfig-request>"
  "ltme_node/GetNetworkConfigRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetNetworkConfig-request)))
  "Returns string type for a service object of type 'GetNetworkConfig-request"
  "ltme_node/GetNetworkConfigRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<GetNetworkConfig-request>)))
  "Returns md5sum for a message object of type '<GetNetworkConfig-request>"
  "63633eab7b97195a975c0b23c038b3b2")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'GetNetworkConfig-request)))
  "Returns md5sum for a message object of type 'GetNetworkConfig-request"
  "63633eab7b97195a975c0b23c038b3b2")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<GetNetworkConfig-request>)))
  "Returns full string definition for message of type '<GetNetworkConfig-request>"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'GetNetworkConfig-request)))
  "Returns full string definition for message of type 'GetNetworkConfig-request"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <GetNetworkConfig-request>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <GetNetworkConfig-request>))
  "Converts a ROS message object to a list"
  (cl:list 'GetNetworkConfig-request
))
;//! \htmlinclude GetNetworkConfig-response.msg.html

(cl:defclass <GetNetworkConfig-response> (roslisp-msg-protocol:ros-message)
  ((ip_address
    :reader ip_address
    :initarg :ip_address
    :type cl:string
    :initform "")
   (subnet_mask
    :reader subnet_mask
    :initarg :subnet_mask
    :type cl:string
    :initform ""))
)

(cl:defclass GetNetworkConfig-response (<GetNetworkConfig-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <GetNetworkConfig-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'GetNetworkConfig-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name ltme_node-srv:<GetNetworkConfig-response> is deprecated: use ltme_node-srv:GetNetworkConfig-response instead.")))

(cl:ensure-generic-function 'ip_address-val :lambda-list '(m))
(cl:defmethod ip_address-val ((m <GetNetworkConfig-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader ltme_node-srv:ip_address-val is deprecated.  Use ltme_node-srv:ip_address instead.")
  (ip_address m))

(cl:ensure-generic-function 'subnet_mask-val :lambda-list '(m))
(cl:defmethod subnet_mask-val ((m <GetNetworkConfig-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader ltme_node-srv:subnet_mask-val is deprecated.  Use ltme_node-srv:subnet_mask instead.")
  (subnet_mask m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <GetNetworkConfig-response>) ostream)
  "Serializes a message object of type '<GetNetworkConfig-response>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'ip_address))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'ip_address))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'subnet_mask))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'subnet_mask))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <GetNetworkConfig-response>) istream)
  "Deserializes a message object of type '<GetNetworkConfig-response>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'ip_address) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'ip_address) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'subnet_mask) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'subnet_mask) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<GetNetworkConfig-response>)))
  "Returns string type for a service object of type '<GetNetworkConfig-response>"
  "ltme_node/GetNetworkConfigResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetNetworkConfig-response)))
  "Returns string type for a service object of type 'GetNetworkConfig-response"
  "ltme_node/GetNetworkConfigResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<GetNetworkConfig-response>)))
  "Returns md5sum for a message object of type '<GetNetworkConfig-response>"
  "63633eab7b97195a975c0b23c038b3b2")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'GetNetworkConfig-response)))
  "Returns md5sum for a message object of type 'GetNetworkConfig-response"
  "63633eab7b97195a975c0b23c038b3b2")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<GetNetworkConfig-response>)))
  "Returns full string definition for message of type '<GetNetworkConfig-response>"
  (cl:format cl:nil "string ip_address~%string subnet_mask~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'GetNetworkConfig-response)))
  "Returns full string definition for message of type 'GetNetworkConfig-response"
  (cl:format cl:nil "string ip_address~%string subnet_mask~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <GetNetworkConfig-response>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'ip_address))
     4 (cl:length (cl:slot-value msg 'subnet_mask))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <GetNetworkConfig-response>))
  "Converts a ROS message object to a list"
  (cl:list 'GetNetworkConfig-response
    (cl:cons ':ip_address (ip_address msg))
    (cl:cons ':subnet_mask (subnet_mask msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'GetNetworkConfig)))
  'GetNetworkConfig-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'GetNetworkConfig)))
  'GetNetworkConfig-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetNetworkConfig)))
  "Returns string type for a service object of type '<GetNetworkConfig>"
  "ltme_node/GetNetworkConfig")