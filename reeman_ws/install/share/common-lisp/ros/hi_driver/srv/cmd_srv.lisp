; Auto-generated. Do not edit!


(cl:in-package hi_driver-srv)


;//! \htmlinclude cmd_srv-request.msg.html

(cl:defclass <cmd_srv-request> (roslisp-msg-protocol:ros-message)
  ((cmd
    :reader cmd
    :initarg :cmd
    :type cl:integer
    :initform 0))
)

(cl:defclass cmd_srv-request (<cmd_srv-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <cmd_srv-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'cmd_srv-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hi_driver-srv:<cmd_srv-request> is deprecated: use hi_driver-srv:cmd_srv-request instead.")))

(cl:ensure-generic-function 'cmd-val :lambda-list '(m))
(cl:defmethod cmd-val ((m <cmd_srv-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hi_driver-srv:cmd-val is deprecated.  Use hi_driver-srv:cmd instead.")
  (cmd m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <cmd_srv-request>) ostream)
  "Serializes a message object of type '<cmd_srv-request>"
  (cl:let* ((signed (cl:slot-value msg 'cmd)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <cmd_srv-request>) istream)
  "Deserializes a message object of type '<cmd_srv-request>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'cmd) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<cmd_srv-request>)))
  "Returns string type for a service object of type '<cmd_srv-request>"
  "hi_driver/cmd_srvRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'cmd_srv-request)))
  "Returns string type for a service object of type 'cmd_srv-request"
  "hi_driver/cmd_srvRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<cmd_srv-request>)))
  "Returns md5sum for a message object of type '<cmd_srv-request>"
  "6994773f5315107a0c5594ba1f2a2d98")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'cmd_srv-request)))
  "Returns md5sum for a message object of type 'cmd_srv-request"
  "6994773f5315107a0c5594ba1f2a2d98")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<cmd_srv-request>)))
  "Returns full string definition for message of type '<cmd_srv-request>"
  (cl:format cl:nil "int32 cmd~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'cmd_srv-request)))
  "Returns full string definition for message of type 'cmd_srv-request"
  (cl:format cl:nil "int32 cmd~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <cmd_srv-request>))
  (cl:+ 0
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <cmd_srv-request>))
  "Converts a ROS message object to a list"
  (cl:list 'cmd_srv-request
    (cl:cons ':cmd (cmd msg))
))
;//! \htmlinclude cmd_srv-response.msg.html

(cl:defclass <cmd_srv-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass cmd_srv-response (<cmd_srv-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <cmd_srv-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'cmd_srv-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hi_driver-srv:<cmd_srv-response> is deprecated: use hi_driver-srv:cmd_srv-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <cmd_srv-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hi_driver-srv:success-val is deprecated.  Use hi_driver-srv:success instead.")
  (success m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <cmd_srv-response>) ostream)
  "Serializes a message object of type '<cmd_srv-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <cmd_srv-response>) istream)
  "Deserializes a message object of type '<cmd_srv-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<cmd_srv-response>)))
  "Returns string type for a service object of type '<cmd_srv-response>"
  "hi_driver/cmd_srvResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'cmd_srv-response)))
  "Returns string type for a service object of type 'cmd_srv-response"
  "hi_driver/cmd_srvResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<cmd_srv-response>)))
  "Returns md5sum for a message object of type '<cmd_srv-response>"
  "6994773f5315107a0c5594ba1f2a2d98")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'cmd_srv-response)))
  "Returns md5sum for a message object of type 'cmd_srv-response"
  "6994773f5315107a0c5594ba1f2a2d98")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<cmd_srv-response>)))
  "Returns full string definition for message of type '<cmd_srv-response>"
  (cl:format cl:nil "bool success~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'cmd_srv-response)))
  "Returns full string definition for message of type 'cmd_srv-response"
  (cl:format cl:nil "bool success~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <cmd_srv-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <cmd_srv-response>))
  "Converts a ROS message object to a list"
  (cl:list 'cmd_srv-response
    (cl:cons ':success (success msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'cmd_srv)))
  'cmd_srv-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'cmd_srv)))
  'cmd_srv-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'cmd_srv)))
  "Returns string type for a service object of type '<cmd_srv>"
  "hi_driver/cmd_srv")