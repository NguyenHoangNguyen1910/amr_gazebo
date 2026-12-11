; Auto-generated. Do not edit!


(cl:in-package yoyo_msgs-msg)


;//! \htmlinclude DetectionState.msg.html

(cl:defclass <DetectionState> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (heading
    :reader heading
    :initarg :heading
    :type cl:fixnum
    :initform 0)
   (heading_left
    :reader heading_left
    :initarg :heading_left
    :type cl:fixnum
    :initform 0)
   (heading_right
    :reader heading_right
    :initarg :heading_right
    :type cl:fixnum
    :initform 0)
   (left
    :reader left
    :initarg :left
    :type cl:fixnum
    :initform 0)
   (right
    :reader right
    :initarg :right
    :type cl:fixnum
    :initform 0)
   (heading_range
    :reader heading_range
    :initarg :heading_range
    :type cl:float
    :initform 0.0)
   (heading_left_range
    :reader heading_left_range
    :initarg :heading_left_range
    :type cl:float
    :initform 0.0)
   (heading_right_range
    :reader heading_right_range
    :initarg :heading_right_range
    :type cl:float
    :initform 0.0)
   (left_range
    :reader left_range
    :initarg :left_range
    :type cl:float
    :initform 0.0)
   (right_range
    :reader right_range
    :initarg :right_range
    :type cl:float
    :initform 0.0))
)

(cl:defclass DetectionState (<DetectionState>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <DetectionState>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'DetectionState)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-msg:<DetectionState> is deprecated: use yoyo_msgs-msg:DetectionState instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <DetectionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:header-val is deprecated.  Use yoyo_msgs-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'heading-val :lambda-list '(m))
(cl:defmethod heading-val ((m <DetectionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:heading-val is deprecated.  Use yoyo_msgs-msg:heading instead.")
  (heading m))

(cl:ensure-generic-function 'heading_left-val :lambda-list '(m))
(cl:defmethod heading_left-val ((m <DetectionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:heading_left-val is deprecated.  Use yoyo_msgs-msg:heading_left instead.")
  (heading_left m))

(cl:ensure-generic-function 'heading_right-val :lambda-list '(m))
(cl:defmethod heading_right-val ((m <DetectionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:heading_right-val is deprecated.  Use yoyo_msgs-msg:heading_right instead.")
  (heading_right m))

(cl:ensure-generic-function 'left-val :lambda-list '(m))
(cl:defmethod left-val ((m <DetectionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:left-val is deprecated.  Use yoyo_msgs-msg:left instead.")
  (left m))

(cl:ensure-generic-function 'right-val :lambda-list '(m))
(cl:defmethod right-val ((m <DetectionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:right-val is deprecated.  Use yoyo_msgs-msg:right instead.")
  (right m))

(cl:ensure-generic-function 'heading_range-val :lambda-list '(m))
(cl:defmethod heading_range-val ((m <DetectionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:heading_range-val is deprecated.  Use yoyo_msgs-msg:heading_range instead.")
  (heading_range m))

(cl:ensure-generic-function 'heading_left_range-val :lambda-list '(m))
(cl:defmethod heading_left_range-val ((m <DetectionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:heading_left_range-val is deprecated.  Use yoyo_msgs-msg:heading_left_range instead.")
  (heading_left_range m))

(cl:ensure-generic-function 'heading_right_range-val :lambda-list '(m))
(cl:defmethod heading_right_range-val ((m <DetectionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:heading_right_range-val is deprecated.  Use yoyo_msgs-msg:heading_right_range instead.")
  (heading_right_range m))

(cl:ensure-generic-function 'left_range-val :lambda-list '(m))
(cl:defmethod left_range-val ((m <DetectionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:left_range-val is deprecated.  Use yoyo_msgs-msg:left_range instead.")
  (left_range m))

(cl:ensure-generic-function 'right_range-val :lambda-list '(m))
(cl:defmethod right_range-val ((m <DetectionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:right_range-val is deprecated.  Use yoyo_msgs-msg:right_range instead.")
  (right_range m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<DetectionState>)))
    "Constants for message type '<DetectionState>"
  '((:COLLIDED . 0)
    (:NEAR_OBSTACLE . 1)
    (:NO_OBSTACLE . 2)
    (:ALONG_WALL . 0)
    (:AWAY_FROM_WALL . 1)
    (:NO_WALL . 2))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'DetectionState)))
    "Constants for message type 'DetectionState"
  '((:COLLIDED . 0)
    (:NEAR_OBSTACLE . 1)
    (:NO_OBSTACLE . 2)
    (:ALONG_WALL . 0)
    (:AWAY_FROM_WALL . 1)
    (:NO_WALL . 2))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <DetectionState>) ostream)
  "Serializes a message object of type '<DetectionState>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'heading)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'heading_left)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'heading_right)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'left)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'right)) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'heading_range))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'heading_left_range))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'heading_right_range))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'left_range))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'right_range))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <DetectionState>) istream)
  "Deserializes a message object of type '<DetectionState>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'heading)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'heading_left)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'heading_right)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'left)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'right)) (cl:read-byte istream))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'heading_range) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'heading_left_range) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'heading_right_range) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'left_range) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'right_range) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<DetectionState>)))
  "Returns string type for a message object of type '<DetectionState>"
  "yoyo_msgs/DetectionState")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'DetectionState)))
  "Returns string type for a message object of type 'DetectionState"
  "yoyo_msgs/DetectionState")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<DetectionState>)))
  "Returns md5sum for a message object of type '<DetectionState>"
  "5e6396829fd0b0f0fb5d54f399343fd9")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'DetectionState)))
  "Returns md5sum for a message object of type 'DetectionState"
  "5e6396829fd0b0f0fb5d54f399343fd9")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<DetectionState>)))
  "Returns full string definition for message of type '<DetectionState>"
  (cl:format cl:nil "# 前方传感器信息~%# 接触到障碍物~%uint8 COLLIDED = 0~%# 靠近障碍物~%uint8 NEAR_OBSTACLE = 1~%uint8 NO_OBSTACLE = 2~%~%# 侧方传感器信息~%uint8 ALONG_WALL = 0~%uint8 AWAY_FROM_WALL = 1~%uint8 NO_WALL = 2~%~%Header header~%uint8 heading~%uint8 heading_left~%uint8 heading_right~%uint8 left~%uint8 right~%~%float32 heading_range~%float32 heading_left_range~%float32 heading_right_range~%float32 left_range~%float32 right_range~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'DetectionState)))
  "Returns full string definition for message of type 'DetectionState"
  (cl:format cl:nil "# 前方传感器信息~%# 接触到障碍物~%uint8 COLLIDED = 0~%# 靠近障碍物~%uint8 NEAR_OBSTACLE = 1~%uint8 NO_OBSTACLE = 2~%~%# 侧方传感器信息~%uint8 ALONG_WALL = 0~%uint8 AWAY_FROM_WALL = 1~%uint8 NO_WALL = 2~%~%Header header~%uint8 heading~%uint8 heading_left~%uint8 heading_right~%uint8 left~%uint8 right~%~%float32 heading_range~%float32 heading_left_range~%float32 heading_right_range~%float32 left_range~%float32 right_range~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <DetectionState>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     1
     1
     1
     1
     1
     4
     4
     4
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <DetectionState>))
  "Converts a ROS message object to a list"
  (cl:list 'DetectionState
    (cl:cons ':header (header msg))
    (cl:cons ':heading (heading msg))
    (cl:cons ':heading_left (heading_left msg))
    (cl:cons ':heading_right (heading_right msg))
    (cl:cons ':left (left msg))
    (cl:cons ':right (right msg))
    (cl:cons ':heading_range (heading_range msg))
    (cl:cons ':heading_left_range (heading_left_range msg))
    (cl:cons ':heading_right_range (heading_right_range msg))
    (cl:cons ':left_range (left_range msg))
    (cl:cons ':right_range (right_range msg))
))
