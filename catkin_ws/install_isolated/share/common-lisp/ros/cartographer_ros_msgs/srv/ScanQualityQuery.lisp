; Auto-generated. Do not edit!


(cl:in-package cartographer_ros_msgs-srv)


;//! \htmlinclude ScanQualityQuery-request.msg.html

(cl:defclass <ScanQualityQuery-request> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass ScanQualityQuery-request (<ScanQualityQuery-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ScanQualityQuery-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ScanQualityQuery-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name cartographer_ros_msgs-srv:<ScanQualityQuery-request> is deprecated: use cartographer_ros_msgs-srv:ScanQualityQuery-request instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ScanQualityQuery-request>) ostream)
  "Serializes a message object of type '<ScanQualityQuery-request>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ScanQualityQuery-request>) istream)
  "Deserializes a message object of type '<ScanQualityQuery-request>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ScanQualityQuery-request>)))
  "Returns string type for a service object of type '<ScanQualityQuery-request>"
  "cartographer_ros_msgs/ScanQualityQueryRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ScanQualityQuery-request)))
  "Returns string type for a service object of type 'ScanQualityQuery-request"
  "cartographer_ros_msgs/ScanQualityQueryRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ScanQualityQuery-request>)))
  "Returns md5sum for a message object of type '<ScanQualityQuery-request>"
  "4e6ca4e44081fa06b258fa12804ea7cb")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ScanQualityQuery-request)))
  "Returns md5sum for a message object of type 'ScanQualityQuery-request"
  "4e6ca4e44081fa06b258fa12804ea7cb")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ScanQualityQuery-request>)))
  "Returns full string definition for message of type '<ScanQualityQuery-request>"
  (cl:format cl:nil "# Copyright 2016 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the \"License\");~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an \"AS IS\" BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ScanQualityQuery-request)))
  "Returns full string definition for message of type 'ScanQualityQuery-request"
  (cl:format cl:nil "# Copyright 2016 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the \"License\");~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an \"AS IS\" BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ScanQualityQuery-request>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ScanQualityQuery-request>))
  "Converts a ROS message object to a list"
  (cl:list 'ScanQualityQuery-request
))
;//! \htmlinclude ScanQualityQuery-response.msg.html

(cl:defclass <ScanQualityQuery-response> (roslisp-msg-protocol:ros-message)
  ((status
    :reader status
    :initarg :status
    :type cartographer_ros_msgs-msg:StatusResponse
    :initform (cl:make-instance 'cartographer_ros_msgs-msg:StatusResponse)))
)

(cl:defclass ScanQualityQuery-response (<ScanQualityQuery-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ScanQualityQuery-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ScanQualityQuery-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name cartographer_ros_msgs-srv:<ScanQualityQuery-response> is deprecated: use cartographer_ros_msgs-srv:ScanQualityQuery-response instead.")))

(cl:ensure-generic-function 'status-val :lambda-list '(m))
(cl:defmethod status-val ((m <ScanQualityQuery-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader cartographer_ros_msgs-srv:status-val is deprecated.  Use cartographer_ros_msgs-srv:status instead.")
  (status m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ScanQualityQuery-response>) ostream)
  "Serializes a message object of type '<ScanQualityQuery-response>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'status) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ScanQualityQuery-response>) istream)
  "Deserializes a message object of type '<ScanQualityQuery-response>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'status) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ScanQualityQuery-response>)))
  "Returns string type for a service object of type '<ScanQualityQuery-response>"
  "cartographer_ros_msgs/ScanQualityQueryResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ScanQualityQuery-response)))
  "Returns string type for a service object of type 'ScanQualityQuery-response"
  "cartographer_ros_msgs/ScanQualityQueryResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ScanQualityQuery-response>)))
  "Returns md5sum for a message object of type '<ScanQualityQuery-response>"
  "4e6ca4e44081fa06b258fa12804ea7cb")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ScanQualityQuery-response)))
  "Returns md5sum for a message object of type 'ScanQualityQuery-response"
  "4e6ca4e44081fa06b258fa12804ea7cb")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ScanQualityQuery-response>)))
  "Returns full string definition for message of type '<ScanQualityQuery-response>"
  (cl:format cl:nil "cartographer_ros_msgs/StatusResponse status~%~%~%================================================================================~%MSG: cartographer_ros_msgs/StatusResponse~%# Copyright 2018 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the \"License\");~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an \"AS IS\" BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%# A common message type to indicate the outcome of a service call.~%uint8 code~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ScanQualityQuery-response)))
  "Returns full string definition for message of type 'ScanQualityQuery-response"
  (cl:format cl:nil "cartographer_ros_msgs/StatusResponse status~%~%~%================================================================================~%MSG: cartographer_ros_msgs/StatusResponse~%# Copyright 2018 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the \"License\");~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an \"AS IS\" BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%# A common message type to indicate the outcome of a service call.~%uint8 code~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ScanQualityQuery-response>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'status))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ScanQualityQuery-response>))
  "Converts a ROS message object to a list"
  (cl:list 'ScanQualityQuery-response
    (cl:cons ':status (status msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'ScanQualityQuery)))
  'ScanQualityQuery-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'ScanQualityQuery)))
  'ScanQualityQuery-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ScanQualityQuery)))
  "Returns string type for a service object of type '<ScanQualityQuery>"
  "cartographer_ros_msgs/ScanQualityQuery")