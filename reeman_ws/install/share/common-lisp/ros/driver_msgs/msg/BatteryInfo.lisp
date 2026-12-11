; Auto-generated. Do not edit!


(cl:in-package driver_msgs-msg)


;//! \htmlinclude BatteryInfo.msg.html

(cl:defclass <BatteryInfo> (roslisp-msg-protocol:ros-message)
  ((manufacturer
    :reader manufacturer
    :initarg :manufacturer
    :type cl:string
    :initform "")
   (nominal_voltage
    :reader nominal_voltage
    :initarg :nominal_voltage
    :type cl:fixnum
    :initform 0)
   (temperature
    :reader temperature
    :initarg :temperature
    :type cl:fixnum
    :initform 0)
   (cycle_times
    :reader cycle_times
    :initarg :cycle_times
    :type cl:fixnum
    :initform 0)
   (rated_capacity
    :reader rated_capacity
    :initarg :rated_capacity
    :type cl:fixnum
    :initform 0)
   (full_capacity
    :reader full_capacity
    :initarg :full_capacity
    :type cl:fixnum
    :initform 0)
   (capacity
    :reader capacity
    :initarg :capacity
    :type cl:fixnum
    :initform 0)
   (battery_health
    :reader battery_health
    :initarg :battery_health
    :type cl:fixnum
    :initform 0))
)

(cl:defclass BatteryInfo (<BatteryInfo>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <BatteryInfo>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'BatteryInfo)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name driver_msgs-msg:<BatteryInfo> is deprecated: use driver_msgs-msg:BatteryInfo instead.")))

(cl:ensure-generic-function 'manufacturer-val :lambda-list '(m))
(cl:defmethod manufacturer-val ((m <BatteryInfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:manufacturer-val is deprecated.  Use driver_msgs-msg:manufacturer instead.")
  (manufacturer m))

(cl:ensure-generic-function 'nominal_voltage-val :lambda-list '(m))
(cl:defmethod nominal_voltage-val ((m <BatteryInfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:nominal_voltage-val is deprecated.  Use driver_msgs-msg:nominal_voltage instead.")
  (nominal_voltage m))

(cl:ensure-generic-function 'temperature-val :lambda-list '(m))
(cl:defmethod temperature-val ((m <BatteryInfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:temperature-val is deprecated.  Use driver_msgs-msg:temperature instead.")
  (temperature m))

(cl:ensure-generic-function 'cycle_times-val :lambda-list '(m))
(cl:defmethod cycle_times-val ((m <BatteryInfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:cycle_times-val is deprecated.  Use driver_msgs-msg:cycle_times instead.")
  (cycle_times m))

(cl:ensure-generic-function 'rated_capacity-val :lambda-list '(m))
(cl:defmethod rated_capacity-val ((m <BatteryInfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:rated_capacity-val is deprecated.  Use driver_msgs-msg:rated_capacity instead.")
  (rated_capacity m))

(cl:ensure-generic-function 'full_capacity-val :lambda-list '(m))
(cl:defmethod full_capacity-val ((m <BatteryInfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:full_capacity-val is deprecated.  Use driver_msgs-msg:full_capacity instead.")
  (full_capacity m))

(cl:ensure-generic-function 'capacity-val :lambda-list '(m))
(cl:defmethod capacity-val ((m <BatteryInfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:capacity-val is deprecated.  Use driver_msgs-msg:capacity instead.")
  (capacity m))

(cl:ensure-generic-function 'battery_health-val :lambda-list '(m))
(cl:defmethod battery_health-val ((m <BatteryInfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:battery_health-val is deprecated.  Use driver_msgs-msg:battery_health instead.")
  (battery_health m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <BatteryInfo>) ostream)
  "Serializes a message object of type '<BatteryInfo>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'manufacturer))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'manufacturer))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'nominal_voltage)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'nominal_voltage)) ostream)
  (cl:let* ((signed (cl:slot-value msg 'temperature)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 65536) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    )
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'cycle_times)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'cycle_times)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rated_capacity)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rated_capacity)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'full_capacity)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'full_capacity)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'capacity)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'capacity)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'battery_health)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <BatteryInfo>) istream)
  "Deserializes a message object of type '<BatteryInfo>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'manufacturer) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'manufacturer) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'nominal_voltage)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'nominal_voltage)) (cl:read-byte istream))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'temperature) (cl:if (cl:< unsigned 32768) unsigned (cl:- unsigned 65536))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'cycle_times)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'cycle_times)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rated_capacity)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rated_capacity)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'full_capacity)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'full_capacity)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'capacity)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'capacity)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'battery_health)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<BatteryInfo>)))
  "Returns string type for a message object of type '<BatteryInfo>"
  "driver_msgs/BatteryInfo")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'BatteryInfo)))
  "Returns string type for a message object of type 'BatteryInfo"
  "driver_msgs/BatteryInfo")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<BatteryInfo>)))
  "Returns md5sum for a message object of type '<BatteryInfo>"
  "694394c81cb07480f2a1a1db1d6678b5")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'BatteryInfo)))
  "Returns md5sum for a message object of type 'BatteryInfo"
  "694394c81cb07480f2a1a1db1d6678b5")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<BatteryInfo>)))
  "Returns full string definition for message of type '<BatteryInfo>"
  (cl:format cl:nil "string manufacturer~%uint16 nominal_voltage~%int16 temperature~%uint16 cycle_times~%uint16 rated_capacity~%uint16 full_capacity~%uint16 capacity~%uint8 battery_health~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'BatteryInfo)))
  "Returns full string definition for message of type 'BatteryInfo"
  (cl:format cl:nil "string manufacturer~%uint16 nominal_voltage~%int16 temperature~%uint16 cycle_times~%uint16 rated_capacity~%uint16 full_capacity~%uint16 capacity~%uint8 battery_health~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <BatteryInfo>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'manufacturer))
     2
     2
     2
     2
     2
     2
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <BatteryInfo>))
  "Converts a ROS message object to a list"
  (cl:list 'BatteryInfo
    (cl:cons ':manufacturer (manufacturer msg))
    (cl:cons ':nominal_voltage (nominal_voltage msg))
    (cl:cons ':temperature (temperature msg))
    (cl:cons ':cycle_times (cycle_times msg))
    (cl:cons ':rated_capacity (rated_capacity msg))
    (cl:cons ':full_capacity (full_capacity msg))
    (cl:cons ':capacity (capacity msg))
    (cl:cons ':battery_health (battery_health msg))
))
