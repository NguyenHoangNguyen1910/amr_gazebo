; Auto-generated. Do not edit!


(cl:in-package yoyo_msgs-srv)


;//! \htmlinclude MakePlanService-request.msg.html

(cl:defclass <MakePlanService-request> (roslisp-msg-protocol:ros-message)
  ((name
    :reader name
    :initarg :name
    :type cl:string
    :initform ""))
)

(cl:defclass MakePlanService-request (<MakePlanService-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MakePlanService-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MakePlanService-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-srv:<MakePlanService-request> is deprecated: use yoyo_msgs-srv:MakePlanService-request instead.")))

(cl:ensure-generic-function 'name-val :lambda-list '(m))
(cl:defmethod name-val ((m <MakePlanService-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:name-val is deprecated.  Use yoyo_msgs-srv:name instead.")
  (name m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MakePlanService-request>) ostream)
  "Serializes a message object of type '<MakePlanService-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'name))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MakePlanService-request>) istream)
  "Deserializes a message object of type '<MakePlanService-request>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MakePlanService-request>)))
  "Returns string type for a service object of type '<MakePlanService-request>"
  "yoyo_msgs/MakePlanServiceRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MakePlanService-request)))
  "Returns string type for a service object of type 'MakePlanService-request"
  "yoyo_msgs/MakePlanServiceRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MakePlanService-request>)))
  "Returns md5sum for a message object of type '<MakePlanService-request>"
  "bc56d742d5ceb4c07f2bf0ebc1698385")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MakePlanService-request)))
  "Returns md5sum for a message object of type 'MakePlanService-request"
  "bc56d742d5ceb4c07f2bf0ebc1698385")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MakePlanService-request>)))
  "Returns full string definition for message of type '<MakePlanService-request>"
  (cl:format cl:nil "string name~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MakePlanService-request)))
  "Returns full string definition for message of type 'MakePlanService-request"
  (cl:format cl:nil "string name~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MakePlanService-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'name))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MakePlanService-request>))
  "Converts a ROS message object to a list"
  (cl:list 'MakePlanService-request
    (cl:cons ':name (name msg))
))
;//! \htmlinclude MakePlanService-response.msg.html

(cl:defclass <MakePlanService-response> (roslisp-msg-protocol:ros-message)
  ((path
    :reader path
    :initarg :path
    :type nav_msgs-msg:Path
    :initform (cl:make-instance 'nav_msgs-msg:Path)))
)

(cl:defclass MakePlanService-response (<MakePlanService-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MakePlanService-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MakePlanService-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-srv:<MakePlanService-response> is deprecated: use yoyo_msgs-srv:MakePlanService-response instead.")))

(cl:ensure-generic-function 'path-val :lambda-list '(m))
(cl:defmethod path-val ((m <MakePlanService-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-srv:path-val is deprecated.  Use yoyo_msgs-srv:path instead.")
  (path m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MakePlanService-response>) ostream)
  "Serializes a message object of type '<MakePlanService-response>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'path) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MakePlanService-response>) istream)
  "Deserializes a message object of type '<MakePlanService-response>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'path) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MakePlanService-response>)))
  "Returns string type for a service object of type '<MakePlanService-response>"
  "yoyo_msgs/MakePlanServiceResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MakePlanService-response)))
  "Returns string type for a service object of type 'MakePlanService-response"
  "yoyo_msgs/MakePlanServiceResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MakePlanService-response>)))
  "Returns md5sum for a message object of type '<MakePlanService-response>"
  "bc56d742d5ceb4c07f2bf0ebc1698385")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MakePlanService-response)))
  "Returns md5sum for a message object of type 'MakePlanService-response"
  "bc56d742d5ceb4c07f2bf0ebc1698385")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MakePlanService-response>)))
  "Returns full string definition for message of type '<MakePlanService-response>"
  (cl:format cl:nil "nav_msgs/Path path~%~%================================================================================~%MSG: nav_msgs/Path~%#An array of poses that represents a Path for a robot to follow~%Header header~%geometry_msgs/PoseStamped[] poses~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: geometry_msgs/PoseStamped~%# A Pose with reference coordinate frame and timestamp~%Header header~%Pose pose~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MakePlanService-response)))
  "Returns full string definition for message of type 'MakePlanService-response"
  (cl:format cl:nil "nav_msgs/Path path~%~%================================================================================~%MSG: nav_msgs/Path~%#An array of poses that represents a Path for a robot to follow~%Header header~%geometry_msgs/PoseStamped[] poses~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: geometry_msgs/PoseStamped~%# A Pose with reference coordinate frame and timestamp~%Header header~%Pose pose~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MakePlanService-response>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'path))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MakePlanService-response>))
  "Converts a ROS message object to a list"
  (cl:list 'MakePlanService-response
    (cl:cons ':path (path msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'MakePlanService)))
  'MakePlanService-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'MakePlanService)))
  'MakePlanService-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MakePlanService)))
  "Returns string type for a service object of type '<MakePlanService>"
  "yoyo_msgs/MakePlanService")