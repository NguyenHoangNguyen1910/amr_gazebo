; Auto-generated. Do not edit!


(cl:in-package cartographer_ros_msgs-srv)


;//! \htmlinclude LoadTrajectory-request.msg.html

(cl:defclass <LoadTrajectory-request> (roslisp-msg-protocol:ros-message)
  ((trajectory_id
    :reader trajectory_id
    :initarg :trajectory_id
    :type cl:string
    :initform "")
   (load_state
    :reader load_state
    :initarg :load_state
    :type cl:fixnum
    :initform 0))
)

(cl:defclass LoadTrajectory-request (<LoadTrajectory-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LoadTrajectory-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LoadTrajectory-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name cartographer_ros_msgs-srv:<LoadTrajectory-request> is deprecated: use cartographer_ros_msgs-srv:LoadTrajectory-request instead.")))

(cl:ensure-generic-function 'trajectory_id-val :lambda-list '(m))
(cl:defmethod trajectory_id-val ((m <LoadTrajectory-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader cartographer_ros_msgs-srv:trajectory_id-val is deprecated.  Use cartographer_ros_msgs-srv:trajectory_id instead.")
  (trajectory_id m))

(cl:ensure-generic-function 'load_state-val :lambda-list '(m))
(cl:defmethod load_state-val ((m <LoadTrajectory-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader cartographer_ros_msgs-srv:load_state-val is deprecated.  Use cartographer_ros_msgs-srv:load_state instead.")
  (load_state m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LoadTrajectory-request>) ostream)
  "Serializes a message object of type '<LoadTrajectory-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'trajectory_id))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'trajectory_id))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'load_state)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LoadTrajectory-request>) istream)
  "Deserializes a message object of type '<LoadTrajectory-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'trajectory_id) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'trajectory_id) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'load_state)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LoadTrajectory-request>)))
  "Returns string type for a service object of type '<LoadTrajectory-request>"
  "cartographer_ros_msgs/LoadTrajectoryRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LoadTrajectory-request)))
  "Returns string type for a service object of type 'LoadTrajectory-request"
  "cartographer_ros_msgs/LoadTrajectoryRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LoadTrajectory-request>)))
  "Returns md5sum for a message object of type '<LoadTrajectory-request>"
  "1f5fa4921f99b87dd7be757fe27a4592")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LoadTrajectory-request)))
  "Returns md5sum for a message object of type 'LoadTrajectory-request"
  "1f5fa4921f99b87dd7be757fe27a4592")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LoadTrajectory-request>)))
  "Returns full string definition for message of type '<LoadTrajectory-request>"
  (cl:format cl:nil "# Copyright 2016 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the \"License\");~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an \"AS IS\" BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%string trajectory_id~%uint8 load_state~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LoadTrajectory-request)))
  "Returns full string definition for message of type 'LoadTrajectory-request"
  (cl:format cl:nil "# Copyright 2016 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the \"License\");~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an \"AS IS\" BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%string trajectory_id~%uint8 load_state~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LoadTrajectory-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'trajectory_id))
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LoadTrajectory-request>))
  "Converts a ROS message object to a list"
  (cl:list 'LoadTrajectory-request
    (cl:cons ':trajectory_id (trajectory_id msg))
    (cl:cons ':load_state (load_state msg))
))
;//! \htmlinclude LoadTrajectory-response.msg.html

(cl:defclass <LoadTrajectory-response> (roslisp-msg-protocol:ros-message)
  ((status
    :reader status
    :initarg :status
    :type cartographer_ros_msgs-msg:StatusResponse
    :initform (cl:make-instance 'cartographer_ros_msgs-msg:StatusResponse))
   (trajectory_id
    :reader trajectory_id
    :initarg :trajectory_id
    :type cl:integer
    :initform 0))
)

(cl:defclass LoadTrajectory-response (<LoadTrajectory-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LoadTrajectory-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LoadTrajectory-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name cartographer_ros_msgs-srv:<LoadTrajectory-response> is deprecated: use cartographer_ros_msgs-srv:LoadTrajectory-response instead.")))

(cl:ensure-generic-function 'status-val :lambda-list '(m))
(cl:defmethod status-val ((m <LoadTrajectory-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader cartographer_ros_msgs-srv:status-val is deprecated.  Use cartographer_ros_msgs-srv:status instead.")
  (status m))

(cl:ensure-generic-function 'trajectory_id-val :lambda-list '(m))
(cl:defmethod trajectory_id-val ((m <LoadTrajectory-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader cartographer_ros_msgs-srv:trajectory_id-val is deprecated.  Use cartographer_ros_msgs-srv:trajectory_id instead.")
  (trajectory_id m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LoadTrajectory-response>) ostream)
  "Serializes a message object of type '<LoadTrajectory-response>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'status) ostream)
  (cl:let* ((signed (cl:slot-value msg 'trajectory_id)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LoadTrajectory-response>) istream)
  "Deserializes a message object of type '<LoadTrajectory-response>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'status) istream)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'trajectory_id) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LoadTrajectory-response>)))
  "Returns string type for a service object of type '<LoadTrajectory-response>"
  "cartographer_ros_msgs/LoadTrajectoryResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LoadTrajectory-response)))
  "Returns string type for a service object of type 'LoadTrajectory-response"
  "cartographer_ros_msgs/LoadTrajectoryResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LoadTrajectory-response>)))
  "Returns md5sum for a message object of type '<LoadTrajectory-response>"
  "1f5fa4921f99b87dd7be757fe27a4592")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LoadTrajectory-response)))
  "Returns md5sum for a message object of type 'LoadTrajectory-response"
  "1f5fa4921f99b87dd7be757fe27a4592")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LoadTrajectory-response>)))
  "Returns full string definition for message of type '<LoadTrajectory-response>"
  (cl:format cl:nil "cartographer_ros_msgs/StatusResponse status~%int32 trajectory_id~%~%~%================================================================================~%MSG: cartographer_ros_msgs/StatusResponse~%# Copyright 2018 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the \"License\");~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an \"AS IS\" BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%# A common message type to indicate the outcome of a service call.~%uint8 code~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LoadTrajectory-response)))
  "Returns full string definition for message of type 'LoadTrajectory-response"
  (cl:format cl:nil "cartographer_ros_msgs/StatusResponse status~%int32 trajectory_id~%~%~%================================================================================~%MSG: cartographer_ros_msgs/StatusResponse~%# Copyright 2018 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the \"License\");~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an \"AS IS\" BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%# A common message type to indicate the outcome of a service call.~%uint8 code~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LoadTrajectory-response>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'status))
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LoadTrajectory-response>))
  "Converts a ROS message object to a list"
  (cl:list 'LoadTrajectory-response
    (cl:cons ':status (status msg))
    (cl:cons ':trajectory_id (trajectory_id msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'LoadTrajectory)))
  'LoadTrajectory-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'LoadTrajectory)))
  'LoadTrajectory-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LoadTrajectory)))
  "Returns string type for a service object of type '<LoadTrajectory>"
  "cartographer_ros_msgs/LoadTrajectory")