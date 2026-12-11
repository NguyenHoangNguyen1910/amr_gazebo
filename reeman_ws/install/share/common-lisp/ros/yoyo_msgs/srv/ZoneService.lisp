; Auto-generated. Do not edit!


(cl:in-package yoyo_msgs-srv)


;//! \htmlinclude ZoneService-request.msg.html

(cl:defclass <ZoneService-request> (roslisp-msg-protocol:ros-message)
  ((area
    :reader area
    :initarg :area
    :type yoyo_msgs-msg:Form
    :initform (cl:make-instance 'yoyo_msgs-msg:Form)))
)

(cl:defclass ZoneService-request (<ZoneService-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ZoneService-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ZoneService-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-srv:<ZoneService-request> is deprecated: use yoyo_msgs-srv:ZoneService-request instead.")))

(cl:ensure-generic-function 'area-val :lambda-list '(m))
(cl:defmethod area-val ((m <ZoneService-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:area-val is deprecated.  Use yoyo_msgs-srv:area instead.")
  (area m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ZoneService-request>) ostream)
  "Serializes a message object of type '<ZoneService-request>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'area) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ZoneService-request>) istream)
  "Deserializes a message object of type '<ZoneService-request>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'area) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ZoneService-request>)))
  "Returns string type for a service object of type '<ZoneService-request>"
  "yoyo_msgs/ZoneServiceRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ZoneService-request)))
  "Returns string type for a service object of type 'ZoneService-request"
  "yoyo_msgs/ZoneServiceRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ZoneService-request>)))
  "Returns md5sum for a message object of type '<ZoneService-request>"
  "19870cf61b287457c3149d806c54ace7")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ZoneService-request)))
  "Returns md5sum for a message object of type 'ZoneService-request"
  "19870cf61b287457c3149d806c54ace7")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ZoneService-request>)))
  "Returns full string definition for message of type '<ZoneService-request>"
  (cl:format cl:nil "yoyo_msgs/Form area~%~%================================================================================~%MSG: yoyo_msgs/Form~%geometry_msgs/Point[] form         ~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ZoneService-request)))
  "Returns full string definition for message of type 'ZoneService-request"
  (cl:format cl:nil "yoyo_msgs/Form area~%~%================================================================================~%MSG: yoyo_msgs/Form~%geometry_msgs/Point[] form         ~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ZoneService-request>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'area))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ZoneService-request>))
  "Converts a ROS message object to a list"
  (cl:list 'ZoneService-request
    (cl:cons ':area (area msg))
))
;//! \htmlinclude ZoneService-response.msg.html

(cl:defclass <ZoneService-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass ZoneService-response (<ZoneService-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ZoneService-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ZoneService-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-srv:<ZoneService-response> is deprecated: use yoyo_msgs-srv:ZoneService-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <ZoneService-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:success-val is deprecated.  Use yoyo_msgs-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <ZoneService-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:message-val is deprecated.  Use yoyo_msgs-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ZoneService-response>) ostream)
  "Serializes a message object of type '<ZoneService-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ZoneService-response>) istream)
  "Deserializes a message object of type '<ZoneService-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ZoneService-response>)))
  "Returns string type for a service object of type '<ZoneService-response>"
  "yoyo_msgs/ZoneServiceResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ZoneService-response)))
  "Returns string type for a service object of type 'ZoneService-response"
  "yoyo_msgs/ZoneServiceResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ZoneService-response>)))
  "Returns md5sum for a message object of type '<ZoneService-response>"
  "19870cf61b287457c3149d806c54ace7")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ZoneService-response)))
  "Returns md5sum for a message object of type 'ZoneService-response"
  "19870cf61b287457c3149d806c54ace7")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ZoneService-response>)))
  "Returns full string definition for message of type '<ZoneService-response>"
  (cl:format cl:nil "bool success~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ZoneService-response)))
  "Returns full string definition for message of type 'ZoneService-response"
  (cl:format cl:nil "bool success~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ZoneService-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ZoneService-response>))
  "Converts a ROS message object to a list"
  (cl:list 'ZoneService-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'ZoneService)))
  'ZoneService-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'ZoneService)))
  'ZoneService-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ZoneService)))
  "Returns string type for a service object of type '<ZoneService>"
  "yoyo_msgs/ZoneService")