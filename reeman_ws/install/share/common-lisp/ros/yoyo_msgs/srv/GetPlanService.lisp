; Auto-generated. Do not edit!


(cl:in-package yoyo_msgs-srv)


;//! \htmlinclude GetPlanService-request.msg.html

(cl:defclass <GetPlanService-request> (roslisp-msg-protocol:ros-message)
  ((name
    :reader name
    :initarg :name
    :type cl:string
    :initform ""))
)

(cl:defclass GetPlanService-request (<GetPlanService-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <GetPlanService-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'GetPlanService-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-srv:<GetPlanService-request> is deprecated: use yoyo_msgs-srv:GetPlanService-request instead.")))

(cl:ensure-generic-function 'name-val :lambda-list '(m))
(cl:defmethod name-val ((m <GetPlanService-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:name-val is deprecated.  Use yoyo_msgs-srv:name instead.")
  (name m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <GetPlanService-request>) ostream)
  "Serializes a message object of type '<GetPlanService-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'name))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <GetPlanService-request>) istream)
  "Deserializes a message object of type '<GetPlanService-request>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<GetPlanService-request>)))
  "Returns string type for a service object of type '<GetPlanService-request>"
  "yoyo_msgs/GetPlanServiceRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetPlanService-request)))
  "Returns string type for a service object of type 'GetPlanService-request"
  "yoyo_msgs/GetPlanServiceRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<GetPlanService-request>)))
  "Returns md5sum for a message object of type '<GetPlanService-request>"
  "c3f363ab6bc5fc79e0abf26bc3c41dee")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'GetPlanService-request)))
  "Returns md5sum for a message object of type 'GetPlanService-request"
  "c3f363ab6bc5fc79e0abf26bc3c41dee")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<GetPlanService-request>)))
  "Returns full string definition for message of type '<GetPlanService-request>"
  (cl:format cl:nil "string name~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'GetPlanService-request)))
  "Returns full string definition for message of type 'GetPlanService-request"
  (cl:format cl:nil "string name~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <GetPlanService-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'name))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <GetPlanService-request>))
  "Converts a ROS message object to a list"
  (cl:list 'GetPlanService-request
    (cl:cons ':name (name msg))
))
;//! \htmlinclude GetPlanService-response.msg.html

(cl:defclass <GetPlanService-response> (roslisp-msg-protocol:ros-message)
  ((result
    :reader result
    :initarg :result
    :type cl:fixnum
    :initform 0)
   (plan
    :reader plan
    :initarg :plan
    :type geometry_msgs-msg:PoseArray
    :initform (cl:make-instance 'geometry_msgs-msg:PoseArray)))
)

(cl:defclass GetPlanService-response (<GetPlanService-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <GetPlanService-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'GetPlanService-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-srv:<GetPlanService-response> is deprecated: use yoyo_msgs-srv:GetPlanService-response instead.")))

(cl:ensure-generic-function 'result-val :lambda-list '(m))
(cl:defmethod result-val ((m <GetPlanService-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:result-val is deprecated.  Use yoyo_msgs-srv:result instead.")
  (result m))

(cl:ensure-generic-function 'plan-val :lambda-list '(m))
(cl:defmethod plan-val ((m <GetPlanService-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:plan-val is deprecated.  Use yoyo_msgs-srv:plan instead.")
  (plan m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<GetPlanService-response>)))
    "Constants for message type '<GetPlanService-response>"
  '((:RESULT_SUCCESS . 0)
    (:RESULT_FAIL . 1))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'GetPlanService-response)))
    "Constants for message type 'GetPlanService-response"
  '((:RESULT_SUCCESS . 0)
    (:RESULT_FAIL . 1))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <GetPlanService-response>) ostream)
  "Serializes a message object of type '<GetPlanService-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'result)) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'plan) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <GetPlanService-response>) istream)
  "Deserializes a message object of type '<GetPlanService-response>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'result)) (cl:read-byte istream))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'plan) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<GetPlanService-response>)))
  "Returns string type for a service object of type '<GetPlanService-response>"
  "yoyo_msgs/GetPlanServiceResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetPlanService-response)))
  "Returns string type for a service object of type 'GetPlanService-response"
  "yoyo_msgs/GetPlanServiceResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<GetPlanService-response>)))
  "Returns md5sum for a message object of type '<GetPlanService-response>"
  "c3f363ab6bc5fc79e0abf26bc3c41dee")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'GetPlanService-response)))
  "Returns md5sum for a message object of type 'GetPlanService-response"
  "c3f363ab6bc5fc79e0abf26bc3c41dee")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<GetPlanService-response>)))
  "Returns full string definition for message of type '<GetPlanService-response>"
  (cl:format cl:nil "# Result code defintions~%uint8 RESULT_SUCCESS=0~%uint8 RESULT_FAIL=1~%uint8 result~%geometry_msgs/PoseArray plan~%~%================================================================================~%MSG: geometry_msgs/PoseArray~%# An array of poses with a header for global reference.~%~%Header header~%~%Pose[] poses~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'GetPlanService-response)))
  "Returns full string definition for message of type 'GetPlanService-response"
  (cl:format cl:nil "# Result code defintions~%uint8 RESULT_SUCCESS=0~%uint8 RESULT_FAIL=1~%uint8 result~%geometry_msgs/PoseArray plan~%~%================================================================================~%MSG: geometry_msgs/PoseArray~%# An array of poses with a header for global reference.~%~%Header header~%~%Pose[] poses~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <GetPlanService-response>))
  (cl:+ 0
     1
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'plan))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <GetPlanService-response>))
  "Converts a ROS message object to a list"
  (cl:list 'GetPlanService-response
    (cl:cons ':result (result msg))
    (cl:cons ':plan (plan msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'GetPlanService)))
  'GetPlanService-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'GetPlanService)))
  'GetPlanService-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetPlanService)))
  "Returns string type for a service object of type '<GetPlanService>"
  "yoyo_msgs/GetPlanService")