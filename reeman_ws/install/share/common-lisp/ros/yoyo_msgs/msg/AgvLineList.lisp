; Auto-generated. Do not edit!


(cl:in-package yoyo_msgs-msg)


;//! \htmlinclude AgvLineList.msg.html

(cl:defclass <AgvLineList> (roslisp-msg-protocol:ros-message)
  ((agvlines
    :reader agvlines
    :initarg :agvlines
    :type (cl:vector yoyo_msgs-msg:AgvLine)
   :initform (cl:make-array 0 :element-type 'yoyo_msgs-msg:AgvLine :initial-element (cl:make-instance 'yoyo_msgs-msg:AgvLine))))
)

(cl:defclass AgvLineList (<AgvLineList>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <AgvLineList>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'AgvLineList)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name yoyo_msgs-msg:<AgvLineList> is deprecated: use yoyo_msgs-msg:AgvLineList instead.")))

(cl:ensure-generic-function 'agvlines-val :lambda-list '(m))
(cl:defmethod agvlines-val ((m <AgvLineList>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader yoyo_msgs-msg:agvlines-val is deprecated.  Use yoyo_msgs-msg:agvlines instead.")
  (agvlines m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <AgvLineList>) ostream)
  "Serializes a message object of type '<AgvLineList>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'agvlines))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'agvlines))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <AgvLineList>) istream)
  "Deserializes a message object of type '<AgvLineList>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'agvlines) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'agvlines)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'yoyo_msgs-msg:AgvLine))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<AgvLineList>)))
  "Returns string type for a message object of type '<AgvLineList>"
  "yoyo_msgs/AgvLineList")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'AgvLineList)))
  "Returns string type for a message object of type 'AgvLineList"
  "yoyo_msgs/AgvLineList")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<AgvLineList>)))
  "Returns md5sum for a message object of type '<AgvLineList>"
  "d5ce0b4e6b8b729fca2ea24ebb9e5ca7")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'AgvLineList)))
  "Returns md5sum for a message object of type 'AgvLineList"
  "d5ce0b4e6b8b729fca2ea24ebb9e5ca7")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<AgvLineList>)))
  "Returns full string definition for message of type '<AgvLineList>"
  (cl:format cl:nil "# tag lines~%~%AgvLine[] agvlines~%================================================================================~%MSG: yoyo_msgs/AgvLine~%string start~%float32 leftd~%float32 rightd~%string[] left~%string[] right~%string goal~%string name~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'AgvLineList)))
  "Returns full string definition for message of type 'AgvLineList"
  (cl:format cl:nil "# tag lines~%~%AgvLine[] agvlines~%================================================================================~%MSG: yoyo_msgs/AgvLine~%string start~%float32 leftd~%float32 rightd~%string[] left~%string[] right~%string goal~%string name~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <AgvLineList>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'agvlines) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <AgvLineList>))
  "Converts a ROS message object to a list"
  (cl:list 'AgvLineList
    (cl:cons ':agvlines (agvlines msg))
))
