; Auto-generated. Do not edit!


(cl:in-package ltme_node-srv)


;//! \htmlinclude SetNetworkConfig-request.msg.html

(cl:defclass <SetNetworkConfig-request> (roslisp-msg-protocol:ros-message)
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

(cl:defclass SetNetworkConfig-request (<SetNetworkConfig-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SetNetworkConfig-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SetNetworkConfig-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name ltme_node-srv:<SetNetworkConfig-request> is deprecated: use ltme_node-srv:SetNetworkConfig-request instead.")))

(cl:ensure-generic-function 'ip_address-val :lambda-list '(m))
(cl:defmethod ip_address-val ((m <SetNetworkConfig-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader ltme_node-srv:ip_address-val is deprecated.  Use ltme_node-srv:ip_address instead.")
  (ip_address m))

(cl:ensure-generic-function 'subnet_mask-val :lambda-list '(m))
(cl:defmethod subnet_mask-val ((m <SetNetworkConfig-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader ltme_node-srv:subnet_mask-val is deprecated.  Use ltme_node-srv:subnet_mask instead.")
  (subnet_mask m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SetNetworkConfig-request>) ostream)
  "Serializes a message object of type '<SetNetworkConfig-request>"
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
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SetNetworkConfig-request>) istream)
  "Deserializes a message object of type '<SetNetworkConfig-request>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SetNetworkConfig-request>)))
  "Returns string type for a service object of type '<SetNetworkConfig-request>"
  "ltme_node/SetNetworkConfigRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetNetworkConfig-request)))
  "Returns string type for a service object of type 'SetNetworkConfig-request"
  "ltme_node/SetNetworkConfigRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SetNetworkConfig-request>)))
  "Returns md5sum for a message object of type '<SetNetworkConfig-request>"
  "63633eab7b97195a975c0b23c038b3b2")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SetNetworkConfig-request)))
  "Returns md5sum for a message object of type 'SetNetworkConfig-request"
  "63633eab7b97195a975c0b23c038b3b2")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SetNetworkConfig-request>)))
  "Returns full string definition for message of type '<SetNetworkConfig-request>"
  (cl:format cl:nil "string ip_address~%string subnet_mask~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SetNetworkConfig-request)))
  "Returns full string definition for message of type 'SetNetworkConfig-request"
  (cl:format cl:nil "string ip_address~%string subnet_mask~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SetNetworkConfig-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'ip_address))
     4 (cl:length (cl:slot-value msg 'subnet_mask))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SetNetworkConfig-request>))
  "Converts a ROS message object to a list"
  (cl:list 'SetNetworkConfig-request
    (cl:cons ':ip_address (ip_address msg))
    (cl:cons ':subnet_mask (subnet_mask msg))
))
;//! \htmlinclude SetNetworkConfig-response.msg.html

(cl:defclass <SetNetworkConfig-response> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass SetNetworkConfig-response (<SetNetworkConfig-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SetNetworkConfig-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SetNetworkConfig-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name ltme_node-srv:<SetNetworkConfig-response> is deprecated: use ltme_node-srv:SetNetworkConfig-response instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SetNetworkConfig-response>) ostream)
  "Serializes a message object of type '<SetNetworkConfig-response>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SetNetworkConfig-response>) istream)
  "Deserializes a message object of type '<SetNetworkConfig-response>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SetNetworkConfig-response>)))
  "Returns string type for a service object of type '<SetNetworkConfig-response>"
  "ltme_node/SetNetworkConfigResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetNetworkConfig-response)))
  "Returns string type for a service object of type 'SetNetworkConfig-response"
  "ltme_node/SetNetworkConfigResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SetNetworkConfig-response>)))
  "Returns md5sum for a message object of type '<SetNetworkConfig-response>"
  "63633eab7b97195a975c0b23c038b3b2")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SetNetworkConfig-response)))
  "Returns md5sum for a message object of type 'SetNetworkConfig-response"
  "63633eab7b97195a975c0b23c038b3b2")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SetNetworkConfig-response>)))
  "Returns full string definition for message of type '<SetNetworkConfig-response>"
  (cl:format cl:nil "~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SetNetworkConfig-response)))
  "Returns full string definition for message of type 'SetNetworkConfig-response"
  (cl:format cl:nil "~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SetNetworkConfig-response>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SetNetworkConfig-response>))
  "Converts a ROS message object to a list"
  (cl:list 'SetNetworkConfig-response
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'SetNetworkConfig)))
  'SetNetworkConfig-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'SetNetworkConfig)))
  'SetNetworkConfig-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetNetworkConfig)))
  "Returns string type for a service object of type '<SetNetworkConfig>"
  "ltme_node/SetNetworkConfig")