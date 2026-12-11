; Auto-generated. Do not edit!


(cl:in-package hi_driver-msg)


;//! \htmlinclude laserinfo.msg.html

(cl:defclass <laserinfo> (roslisp-msg-protocol:ros-message)
  ((laserstate
    :reader laserstate
    :initarg :laserstate
    :type cl:integer
    :initform 0)
   (area1
    :reader area1
    :initarg :area1
    :type cl:fixnum
    :initform 0)
   (area2
    :reader area2
    :initarg :area2
    :type cl:fixnum
    :initform 0)
   (area3
    :reader area3
    :initarg :area3
    :type cl:fixnum
    :initform 0)
   (channel
    :reader channel
    :initarg :channel
    :type cl:integer
    :initform 0)
   (devicecode
    :reader devicecode
    :initarg :devicecode
    :type cl:fixnum
    :initform 0)
   (deviceversion
    :reader deviceversion
    :initarg :deviceversion
    :type cl:fixnum
    :initform 0)
   (devicesn
    :reader devicesn
    :initarg :devicesn
    :type cl:fixnum
    :initform 0))
)

(cl:defclass laserinfo (<laserinfo>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <laserinfo>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'laserinfo)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hi_driver-msg:<laserinfo> is deprecated: use hi_driver-msg:laserinfo instead.")))

(cl:ensure-generic-function 'laserstate-val :lambda-list '(m))
(cl:defmethod laserstate-val ((m <laserinfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hi_driver-msg:laserstate-val is deprecated.  Use hi_driver-msg:laserstate instead.")
  (laserstate m))

(cl:ensure-generic-function 'area1-val :lambda-list '(m))
(cl:defmethod area1-val ((m <laserinfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hi_driver-msg:area1-val is deprecated.  Use hi_driver-msg:area1 instead.")
  (area1 m))

(cl:ensure-generic-function 'area2-val :lambda-list '(m))
(cl:defmethod area2-val ((m <laserinfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hi_driver-msg:area2-val is deprecated.  Use hi_driver-msg:area2 instead.")
  (area2 m))

(cl:ensure-generic-function 'area3-val :lambda-list '(m))
(cl:defmethod area3-val ((m <laserinfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hi_driver-msg:area3-val is deprecated.  Use hi_driver-msg:area3 instead.")
  (area3 m))

(cl:ensure-generic-function 'channel-val :lambda-list '(m))
(cl:defmethod channel-val ((m <laserinfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hi_driver-msg:channel-val is deprecated.  Use hi_driver-msg:channel instead.")
  (channel m))

(cl:ensure-generic-function 'devicecode-val :lambda-list '(m))
(cl:defmethod devicecode-val ((m <laserinfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hi_driver-msg:devicecode-val is deprecated.  Use hi_driver-msg:devicecode instead.")
  (devicecode m))

(cl:ensure-generic-function 'deviceversion-val :lambda-list '(m))
(cl:defmethod deviceversion-val ((m <laserinfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hi_driver-msg:deviceversion-val is deprecated.  Use hi_driver-msg:deviceversion instead.")
  (deviceversion m))

(cl:ensure-generic-function 'devicesn-val :lambda-list '(m))
(cl:defmethod devicesn-val ((m <laserinfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hi_driver-msg:devicesn-val is deprecated.  Use hi_driver-msg:devicesn instead.")
  (devicesn m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <laserinfo>) ostream)
  "Serializes a message object of type '<laserinfo>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'laserstate)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'laserstate)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'laserstate)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'laserstate)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'area1)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'area2)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'area3)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'channel)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'channel)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'channel)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'channel)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'devicecode)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'devicecode)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'deviceversion)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'deviceversion)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'devicesn)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'devicesn)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <laserinfo>) istream)
  "Deserializes a message object of type '<laserinfo>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'laserstate)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'laserstate)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'laserstate)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'laserstate)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'area1)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'area2)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'area3)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'channel)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'channel)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'channel)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'channel)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'devicecode)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'devicecode)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'deviceversion)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'deviceversion)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'devicesn)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'devicesn)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<laserinfo>)))
  "Returns string type for a message object of type '<laserinfo>"
  "hi_driver/laserinfo")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'laserinfo)))
  "Returns string type for a message object of type 'laserinfo"
  "hi_driver/laserinfo")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<laserinfo>)))
  "Returns md5sum for a message object of type '<laserinfo>"
  "9cfe7f2776e9b856b424d5a495a1edf7")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'laserinfo)))
  "Returns md5sum for a message object of type 'laserinfo"
  "9cfe7f2776e9b856b424d5a495a1edf7")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<laserinfo>)))
  "Returns full string definition for message of type '<laserinfo>"
  (cl:format cl:nil "uint32 laserstate~%uint8 area1~%uint8 area2~%uint8 area3~%uint32 channel~%uint16 devicecode~%uint16 deviceversion~%uint16 devicesn~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'laserinfo)))
  "Returns full string definition for message of type 'laserinfo"
  (cl:format cl:nil "uint32 laserstate~%uint8 area1~%uint8 area2~%uint8 area3~%uint32 channel~%uint16 devicecode~%uint16 deviceversion~%uint16 devicesn~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <laserinfo>))
  (cl:+ 0
     4
     1
     1
     1
     4
     2
     2
     2
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <laserinfo>))
  "Converts a ROS message object to a list"
  (cl:list 'laserinfo
    (cl:cons ':laserstate (laserstate msg))
    (cl:cons ':area1 (area1 msg))
    (cl:cons ':area2 (area2 msg))
    (cl:cons ':area3 (area3 msg))
    (cl:cons ':channel (channel msg))
    (cl:cons ':devicecode (devicecode msg))
    (cl:cons ':deviceversion (deviceversion msg))
    (cl:cons ':devicesn (devicesn msg))
))
