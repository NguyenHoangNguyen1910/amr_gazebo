; Auto-generated. Do not edit!


(cl:in-package yoyo_msgs-msg)


;//! \htmlinclude AgvTagPose.msg.html

(cl:defclass <AgvTagPose> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (dis_x
    :reader dis_x
    :initarg :dis_x
    :type cl:float
    :initform 0.0)
   (dis_y
    :reader dis_y
    :initarg :dis_y
    :type cl:float
    :initform 0.0)
   (angle
    :reader angle
    :initarg :angle
    :type cl:float
    :initform 0.0)
   (tag
    :reader tag
    :initarg :tag
    :type cl:string
    :initform ""))
)

(cl:defclass AgvTagPose (<AgvTagPose>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <AgvTagPose>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'AgvTagPose)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-msg:<AgvTagPose> is deprecated: use yoyo_msgs-msg:AgvTagPose instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <AgvTagPose>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:header-val is deprecated.  Use yoyo_msgs-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'dis_x-val :lambda-list '(m))
(cl:defmethod dis_x-val ((m <AgvTagPose>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:dis_x-val is deprecated.  Use yoyo_msgs-msg:dis_x instead.")
  (dis_x m))

(cl:ensure-generic-function 'dis_y-val :lambda-list '(m))
(cl:defmethod dis_y-val ((m <AgvTagPose>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:dis_y-val is deprecated.  Use yoyo_msgs-msg:dis_y instead.")
  (dis_y m))

(cl:ensure-generic-function 'angle-val :lambda-list '(m))
(cl:defmethod angle-val ((m <AgvTagPose>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:angle-val is deprecated.  Use yoyo_msgs-msg:angle instead.")
  (angle m))

(cl:ensure-generic-function 'tag-val :lambda-list '(m))
(cl:defmethod tag-val ((m <AgvTagPose>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:tag-val is deprecated.  Use yoyo_msgs-msg:tag instead.")
  (tag m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <AgvTagPose>) ostream)
  "Serializes a message object of type '<AgvTagPose>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'dis_x))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'dis_y))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'angle))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'tag))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'tag))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <AgvTagPose>) istream)
  "Deserializes a message object of type '<AgvTagPose>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'dis_x) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'dis_y) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'angle) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'tag) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'tag) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<AgvTagPose>)))
  "Returns string type for a message object of type '<AgvTagPose>"
  "yoyo_msgs/AgvTagPose")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'AgvTagPose)))
  "Returns string type for a message object of type 'AgvTagPose"
  "yoyo_msgs/AgvTagPose")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<AgvTagPose>)))
  "Returns md5sum for a message object of type '<AgvTagPose>"
  "069b9d953be86a68d04af77e2207e8e0")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'AgvTagPose)))
  "Returns md5sum for a message object of type 'AgvTagPose"
  "069b9d953be86a68d04af77e2207e8e0")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<AgvTagPose>)))
  "Returns full string definition for message of type '<AgvTagPose>"
  (cl:format cl:nil "std_msgs/Header header~%float32 dis_x~%float32 dis_y~%float32 angle~%string tag~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'AgvTagPose)))
  "Returns full string definition for message of type 'AgvTagPose"
  (cl:format cl:nil "std_msgs/Header header~%float32 dis_x~%float32 dis_y~%float32 angle~%string tag~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <AgvTagPose>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     4
     4
     4
     4 (cl:length (cl:slot-value msg 'tag))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <AgvTagPose>))
  "Converts a ROS message object to a list"
  (cl:list 'AgvTagPose
    (cl:cons ':header (header msg))
    (cl:cons ':dis_x (dis_x msg))
    (cl:cons ':dis_y (dis_y msg))
    (cl:cons ':angle (angle msg))
    (cl:cons ':tag (tag msg))
))
