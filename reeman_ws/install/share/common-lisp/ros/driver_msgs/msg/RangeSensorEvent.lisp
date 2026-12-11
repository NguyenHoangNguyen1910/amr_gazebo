; Auto-generated. Do not edit!


(cl:in-package driver_msgs-msg)


;//! \htmlinclude RangeSensorEvent.msg.html

(cl:defclass <RangeSensorEvent> (roslisp-msg-protocol:ros-message)
  ((ultrasound1
    :reader ultrasound1
    :initarg :ultrasound1
    :type cl:fixnum
    :initform 0)
   (ultrasound2
    :reader ultrasound2
    :initarg :ultrasound2
    :type cl:fixnum
    :initform 0)
   (ultrasound3
    :reader ultrasound3
    :initarg :ultrasound3
    :type cl:fixnum
    :initform 0))
)

(cl:defclass RangeSensorEvent (<RangeSensorEvent>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <RangeSensorEvent>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'RangeSensorEvent)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name driver_msgs-msg:<RangeSensorEvent> is deprecated: use driver_msgs-msg:RangeSensorEvent instead.")))

(cl:ensure-generic-function 'ultrasound1-val :lambda-list '(m))
(cl:defmethod ultrasound1-val ((m <RangeSensorEvent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:ultrasound1-val is deprecated.  Use driver_msgs-msg:ultrasound1 instead.")
  (ultrasound1 m))

(cl:ensure-generic-function 'ultrasound2-val :lambda-list '(m))
(cl:defmethod ultrasound2-val ((m <RangeSensorEvent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:ultrasound2-val is deprecated.  Use driver_msgs-msg:ultrasound2 instead.")
  (ultrasound2 m))

(cl:ensure-generic-function 'ultrasound3-val :lambda-list '(m))
(cl:defmethod ultrasound3-val ((m <RangeSensorEvent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader driver_msgs-msg:ultrasound3-val is deprecated.  Use driver_msgs-msg:ultrasound3 instead.")
  (ultrasound3 m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <RangeSensorEvent>) ostream)
  "Serializes a message object of type '<RangeSensorEvent>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'ultrasound1)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'ultrasound2)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'ultrasound3)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <RangeSensorEvent>) istream)
  "Deserializes a message object of type '<RangeSensorEvent>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'ultrasound1)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'ultrasound2)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'ultrasound3)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<RangeSensorEvent>)))
  "Returns string type for a message object of type '<RangeSensorEvent>"
  "driver_msgs/RangeSensorEvent")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'RangeSensorEvent)))
  "Returns string type for a message object of type 'RangeSensorEvent"
  "driver_msgs/RangeSensorEvent")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<RangeSensorEvent>)))
  "Returns md5sum for a message object of type '<RangeSensorEvent>"
  "b1757666c4dbd70f12392c740c1501cc")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'RangeSensorEvent)))
  "Returns md5sum for a message object of type 'RangeSensorEvent"
  "b1757666c4dbd70f12392c740c1501cc")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<RangeSensorEvent>)))
  "Returns full string definition for message of type '<RangeSensorEvent>"
  (cl:format cl:nil "uint8 ultrasound1~%uint8 ultrasound2~%uint8 ultrasound3~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'RangeSensorEvent)))
  "Returns full string definition for message of type 'RangeSensorEvent"
  (cl:format cl:nil "uint8 ultrasound1~%uint8 ultrasound2~%uint8 ultrasound3~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <RangeSensorEvent>))
  (cl:+ 0
     1
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <RangeSensorEvent>))
  "Converts a ROS message object to a list"
  (cl:list 'RangeSensorEvent
    (cl:cons ':ultrasound1 (ultrasound1 msg))
    (cl:cons ':ultrasound2 (ultrasound2 msg))
    (cl:cons ':ultrasound3 (ultrasound3 msg))
))
