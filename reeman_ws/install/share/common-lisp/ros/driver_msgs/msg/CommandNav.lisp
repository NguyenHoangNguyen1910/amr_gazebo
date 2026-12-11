; Auto-generated. Do not edit!


(cl:in-package driver_msgs-msg)


;//! \htmlinclude CommandNav.msg.html

(cl:defclass <CommandNav> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (logo
    :reader logo
    :initarg :logo
    :type cl:fixnum
    :initform 0)
   (front_min
    :reader front_min
    :initarg :front_min
    :type cl:fixnum
    :initform 0)
   (back_min
    :reader back_min
    :initarg :back_min
    :type cl:fixnum
    :initform 0)
   (goal_x
    :reader goal_x
    :initarg :goal_x
    :type cl:integer
    :initform 0)
   (goal_y
    :reader goal_y
    :initarg :goal_y
    :type cl:integer
    :initform 0)
   (goal_theta
    :reader goal_theta
    :initarg :goal_theta
    :type cl:fixnum
    :initform 0)
   (x
    :reader x
    :initarg :x
    :type cl:integer
    :initform 0)
   (y
    :reader y
    :initarg :y
    :type cl:integer
    :initform 0)
   (theta
    :reader theta
    :initarg :theta
    :type cl:fixnum
    :initform 0)
   (offset_x
    :reader offset_x
    :initarg :offset_x
    :type cl:integer
    :initform 0)
   (offset_y
    :reader offset_y
    :initarg :offset_y
    :type cl:integer
    :initform 0)
   (offset_theta
    :reader offset_theta
    :initarg :offset_theta
    :type cl:fixnum
    :initform 0))
)

(cl:defclass CommandNav (<CommandNav>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <CommandNav>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'CommandNav)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name driver_msgs-msg:<CommandNav> is deprecated: use driver_msgs-msg:CommandNav instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <CommandNav>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:header-val is deprecated.  Use driver_msgs-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'logo-val :lambda-list '(m))
(cl:defmethod logo-val ((m <CommandNav>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:logo-val is deprecated.  Use driver_msgs-msg:logo instead.")
  (logo m))

(cl:ensure-generic-function 'front_min-val :lambda-list '(m))
(cl:defmethod front_min-val ((m <CommandNav>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:front_min-val is deprecated.  Use driver_msgs-msg:front_min instead.")
  (front_min m))

(cl:ensure-generic-function 'back_min-val :lambda-list '(m))
(cl:defmethod back_min-val ((m <CommandNav>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:back_min-val is deprecated.  Use driver_msgs-msg:back_min instead.")
  (back_min m))

(cl:ensure-generic-function 'goal_x-val :lambda-list '(m))
(cl:defmethod goal_x-val ((m <CommandNav>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:goal_x-val is deprecated.  Use driver_msgs-msg:goal_x instead.")
  (goal_x m))

(cl:ensure-generic-function 'goal_y-val :lambda-list '(m))
(cl:defmethod goal_y-val ((m <CommandNav>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:goal_y-val is deprecated.  Use driver_msgs-msg:goal_y instead.")
  (goal_y m))

(cl:ensure-generic-function 'goal_theta-val :lambda-list '(m))
(cl:defmethod goal_theta-val ((m <CommandNav>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:goal_theta-val is deprecated.  Use driver_msgs-msg:goal_theta instead.")
  (goal_theta m))

(cl:ensure-generic-function 'x-val :lambda-list '(m))
(cl:defmethod x-val ((m <CommandNav>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:x-val is deprecated.  Use driver_msgs-msg:x instead.")
  (x m))

(cl:ensure-generic-function 'y-val :lambda-list '(m))
(cl:defmethod y-val ((m <CommandNav>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:y-val is deprecated.  Use driver_msgs-msg:y instead.")
  (y m))

(cl:ensure-generic-function 'theta-val :lambda-list '(m))
(cl:defmethod theta-val ((m <CommandNav>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:theta-val is deprecated.  Use driver_msgs-msg:theta instead.")
  (theta m))

(cl:ensure-generic-function 'offset_x-val :lambda-list '(m))
(cl:defmethod offset_x-val ((m <CommandNav>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:offset_x-val is deprecated.  Use driver_msgs-msg:offset_x instead.")
  (offset_x m))

(cl:ensure-generic-function 'offset_y-val :lambda-list '(m))
(cl:defmethod offset_y-val ((m <CommandNav>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:offset_y-val is deprecated.  Use driver_msgs-msg:offset_y instead.")
  (offset_y m))

(cl:ensure-generic-function 'offset_theta-val :lambda-list '(m))
(cl:defmethod offset_theta-val ((m <CommandNav>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:offset_theta-val is deprecated.  Use driver_msgs-msg:offset_theta instead.")
  (offset_theta m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <CommandNav>) ostream)
  "Serializes a message object of type '<CommandNav>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'logo)) ostream)
  (cl:let* ((signed (cl:slot-value msg 'front_min)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 65536) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'back_min)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 65536) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'goal_x)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'goal_y)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'goal_theta)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 65536) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'x)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'y)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'theta)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 65536) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'offset_x)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'offset_y)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'offset_theta)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 65536) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <CommandNav>) istream)
  "Deserializes a message object of type '<CommandNav>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'logo)) (cl:read-byte istream))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'front_min) (cl:if (cl:< unsigned 32768) unsigned (cl:- unsigned 65536))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'back_min) (cl:if (cl:< unsigned 32768) unsigned (cl:- unsigned 65536))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'goal_x) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'goal_y) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'goal_theta) (cl:if (cl:< unsigned 32768) unsigned (cl:- unsigned 65536))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'x) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'y) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'theta) (cl:if (cl:< unsigned 32768) unsigned (cl:- unsigned 65536))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'offset_x) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'offset_y) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'offset_theta) (cl:if (cl:< unsigned 32768) unsigned (cl:- unsigned 65536))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<CommandNav>)))
  "Returns string type for a message object of type '<CommandNav>"
  "driver_msgs/CommandNav")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'CommandNav)))
  "Returns string type for a message object of type 'CommandNav"
  "driver_msgs/CommandNav")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<CommandNav>)))
  "Returns md5sum for a message object of type '<CommandNav>"
  "a09594f8f0ea37c85b53b9fbbe78ff8e")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'CommandNav)))
  "Returns md5sum for a message object of type 'CommandNav"
  "a09594f8f0ea37c85b53b9fbbe78ff8e")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<CommandNav>)))
  "Returns full string definition for message of type '<CommandNav>"
  (cl:format cl:nil "Header header~%uint8 logo~%int16 front_min~%int16 back_min~%int32 goal_x~%int32 goal_y~%int16 goal_theta~%int32 x~%int32 y~%int16 theta~%int32 offset_x~%int32 offset_y~%int16 offset_theta~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'CommandNav)))
  "Returns full string definition for message of type 'CommandNav"
  (cl:format cl:nil "Header header~%uint8 logo~%int16 front_min~%int16 back_min~%int32 goal_x~%int32 goal_y~%int16 goal_theta~%int32 x~%int32 y~%int16 theta~%int32 offset_x~%int32 offset_y~%int16 offset_theta~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <CommandNav>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     1
     2
     2
     4
     4
     2
     4
     4
     2
     4
     4
     2
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <CommandNav>))
  "Converts a ROS message object to a list"
  (cl:list 'CommandNav
    (cl:cons ':header (header msg))
    (cl:cons ':logo (logo msg))
    (cl:cons ':front_min (front_min msg))
    (cl:cons ':back_min (back_min msg))
    (cl:cons ':goal_x (goal_x msg))
    (cl:cons ':goal_y (goal_y msg))
    (cl:cons ':goal_theta (goal_theta msg))
    (cl:cons ':x (x msg))
    (cl:cons ':y (y msg))
    (cl:cons ':theta (theta msg))
    (cl:cons ':offset_x (offset_x msg))
    (cl:cons ':offset_y (offset_y msg))
    (cl:cons ':offset_theta (offset_theta msg))
))
