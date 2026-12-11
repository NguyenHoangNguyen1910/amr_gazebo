; Auto-generated. Do not edit!


(cl:in-package cartographer_ros_msgs-srv)


;//! \htmlinclude ResetTrajectory-request.msg.html

(cl:defclass <ResetTrajectory-request> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass ResetTrajectory-request (<ResetTrajectory-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ResetTrajectory-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ResetTrajectory-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name cartographer_ros_msgs-srv:<ResetTrajectory-request> is deprecated: use cartographer_ros_msgs-srv:ResetTrajectory-request instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ResetTrajectory-request>) ostream)
  "Serializes a message object of type '<ResetTrajectory-request>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ResetTrajectory-request>) istream)
  "Deserializes a message object of type '<ResetTrajectory-request>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ResetTrajectory-request>)))
  "Returns string type for a service object of type '<ResetTrajectory-request>"
  "cartographer_ros_msgs/ResetTrajectoryRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ResetTrajectory-request)))
  "Returns string type for a service object of type 'ResetTrajectory-request"
  "cartographer_ros_msgs/ResetTrajectoryRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ResetTrajectory-request>)))
  "Returns md5sum for a message object of type '<ResetTrajectory-request>"
  "4e6ca4e44081fa06b258fa12804ea7cb")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ResetTrajectory-request)))
  "Returns md5sum for a message object of type 'ResetTrajectory-request"
  "4e6ca4e44081fa06b258fa12804ea7cb")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ResetTrajectory-request>)))
  "Returns full string definition for message of type '<ResetTrajectory-request>"
  (cl:format cl:nil "# Copyright 2016 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the \"License\");~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an \"AS IS\" BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ResetTrajectory-request)))
  "Returns full string definition for message of type 'ResetTrajectory-request"
  (cl:format cl:nil "# Copyright 2016 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the \"License\");~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an \"AS IS\" BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ResetTrajectory-request>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ResetTrajectory-request>))
  "Converts a ROS message object to a list"
  (cl:list 'ResetTrajectory-request
))
;//! \htmlinclude ResetTrajectory-response.msg.html

(cl:defclass <ResetTrajectory-response> (roslisp-msg-protocol:ros-message)
  ((status
    :reader status
    :initarg :status
    :type cartographer_ros_msgs-msg:StatusResponse
    :initform (cl:make-instance 'cartographer_ros_msgs-msg:StatusResponse)))
)

(cl:defclass ResetTrajectory-response (<ResetTrajectory-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ResetTrajectory-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ResetTrajectory-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name cartographer_ros_msgs-srv:<ResetTrajectory-response> is deprecated: use cartographer_ros_msgs-srv:ResetTrajectory-response instead.")))

(cl:ensure-generic-function 'status-val :lambda-list '(m))
(cl:defmethod status-val ((m <ResetTrajectory-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader cartographer_ros_msgs-srv:status-val is deprecated.  Use cartographer_ros_msgs-srv:status instead.")
  (status m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ResetTrajectory-response>) ostream)
  "Serializes a message object of type '<ResetTrajectory-response>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'status) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ResetTrajectory-response>) istream)
  "Deserializes a message object of type '<ResetTrajectory-response>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'status) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ResetTrajectory-response>)))
  "Returns string type for a service object of type '<ResetTrajectory-response>"
  "cartographer_ros_msgs/ResetTrajectoryResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ResetTrajectory-response)))
  "Returns string type for a service object of type 'ResetTrajectory-response"
  "cartographer_ros_msgs/ResetTrajectoryResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ResetTrajectory-response>)))
  "Returns md5sum for a message object of type '<ResetTrajectory-response>"
  "4e6ca4e44081fa06b258fa12804ea7cb")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ResetTrajectory-response)))
  "Returns md5sum for a message object of type 'ResetTrajectory-response"
  "4e6ca4e44081fa06b258fa12804ea7cb")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ResetTrajectory-response>)))
  "Returns full string definition for message of type '<ResetTrajectory-response>"
  (cl:format cl:nil "cartographer_ros_msgs/StatusResponse status~%~%~%================================================================================~%MSG: cartographer_ros_msgs/StatusResponse~%# Copyright 2018 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the \"License\");~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an \"AS IS\" BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%# A common message type to indicate the outcome of a service call.~%uint8 code~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ResetTrajectory-response)))
  "Returns full string definition for message of type 'ResetTrajectory-response"
  (cl:format cl:nil "cartographer_ros_msgs/StatusResponse status~%~%~%================================================================================~%MSG: cartographer_ros_msgs/StatusResponse~%# Copyright 2018 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the \"License\");~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an \"AS IS\" BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%# A common message type to indicate the outcome of a service call.~%uint8 code~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ResetTrajectory-response>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'status))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ResetTrajectory-response>))
  "Converts a ROS message object to a list"
  (cl:list 'ResetTrajectory-response
    (cl:cons ':status (status msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'ResetTrajectory)))
  'ResetTrajectory-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'ResetTrajectory)))
  'ResetTrajectory-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ResetTrajectory)))
  "Returns string type for a service object of type '<ResetTrajectory>"
  "cartographer_ros_msgs/ResetTrajectory")