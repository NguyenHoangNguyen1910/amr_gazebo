; Auto-generated. Do not edit!


(cl:in-package cartographer_ros_msgs-srv)


;//! \htmlinclude SetTrajectoryStates-request.msg.html

(cl:defclass <SetTrajectoryStates-request> (roslisp-msg-protocol:ros-message)
  ((trajectory_states
    :reader trajectory_states
    :initarg :trajectory_states
    :type cartographer_ros_msgs-msg:TrajectoryStates
    :initform (cl:make-instance 'cartographer_ros_msgs-msg:TrajectoryStates)))
)

(cl:defclass SetTrajectoryStates-request (<SetTrajectoryStates-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SetTrajectoryStates-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SetTrajectoryStates-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name cartographer_ros_msgs-srv:<SetTrajectoryStates-request> is deprecated: use cartographer_ros_msgs-srv:SetTrajectoryStates-request instead.")))

(cl:ensure-generic-function 'trajectory_states-val :lambda-list '(m))
(cl:defmethod trajectory_states-val ((m <SetTrajectoryStates-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader cartographer_ros_msgs-srv:trajectory_states-val is deprecated.  Use cartographer_ros_msgs-srv:trajectory_states instead.")
  (trajectory_states m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SetTrajectoryStates-request>) ostream)
  "Serializes a message object of type '<SetTrajectoryStates-request>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'trajectory_states) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SetTrajectoryStates-request>) istream)
  "Deserializes a message object of type '<SetTrajectoryStates-request>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'trajectory_states) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SetTrajectoryStates-request>)))
  "Returns string type for a service object of type '<SetTrajectoryStates-request>"
  "cartographer_ros_msgs/SetTrajectoryStatesRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetTrajectoryStates-request)))
  "Returns string type for a service object of type 'SetTrajectoryStates-request"
  "cartographer_ros_msgs/SetTrajectoryStatesRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SetTrajectoryStates-request>)))
  "Returns md5sum for a message object of type '<SetTrajectoryStates-request>"
  "603f1d758a63147a460462047c346b66")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SetTrajectoryStates-request)))
  "Returns md5sum for a message object of type 'SetTrajectoryStates-request"
  "603f1d758a63147a460462047c346b66")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SetTrajectoryStates-request>)))
  "Returns full string definition for message of type '<SetTrajectoryStates-request>"
  (cl:format cl:nil "# Copyright 2018 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the \"License\");~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an \"AS IS\" BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%~%cartographer_ros_msgs/TrajectoryStates trajectory_states~%~%================================================================================~%MSG: cartographer_ros_msgs/TrajectoryStates~%# Copyright 2018 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the 'License');~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an 'AS IS' BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%uint8 ACTIVE = 0~%uint8 FINISHED = 1~%uint8 FROZEN = 2~%uint8 DELETED = 3~%uint8 IDLE = 4~%~%std_msgs/Header header~%int32[] trajectory_id~%uint8[] trajectory_state~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SetTrajectoryStates-request)))
  "Returns full string definition for message of type 'SetTrajectoryStates-request"
  (cl:format cl:nil "# Copyright 2018 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the \"License\");~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an \"AS IS\" BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%~%cartographer_ros_msgs/TrajectoryStates trajectory_states~%~%================================================================================~%MSG: cartographer_ros_msgs/TrajectoryStates~%# Copyright 2018 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the 'License');~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an 'AS IS' BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%uint8 ACTIVE = 0~%uint8 FINISHED = 1~%uint8 FROZEN = 2~%uint8 DELETED = 3~%uint8 IDLE = 4~%~%std_msgs/Header header~%int32[] trajectory_id~%uint8[] trajectory_state~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SetTrajectoryStates-request>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'trajectory_states))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SetTrajectoryStates-request>))
  "Converts a ROS message object to a list"
  (cl:list 'SetTrajectoryStates-request
    (cl:cons ':trajectory_states (trajectory_states msg))
))
;//! \htmlinclude SetTrajectoryStates-response.msg.html

(cl:defclass <SetTrajectoryStates-response> (roslisp-msg-protocol:ros-message)
  ((status
    :reader status
    :initarg :status
    :type cartographer_ros_msgs-msg:StatusResponse
    :initform (cl:make-instance 'cartographer_ros_msgs-msg:StatusResponse)))
)

(cl:defclass SetTrajectoryStates-response (<SetTrajectoryStates-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SetTrajectoryStates-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SetTrajectoryStates-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name cartographer_ros_msgs-srv:<SetTrajectoryStates-response> is deprecated: use cartographer_ros_msgs-srv:SetTrajectoryStates-response instead.")))

(cl:ensure-generic-function 'status-val :lambda-list '(m))
(cl:defmethod status-val ((m <SetTrajectoryStates-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader cartographer_ros_msgs-srv:status-val is deprecated.  Use cartographer_ros_msgs-srv:status instead.")
  (status m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SetTrajectoryStates-response>) ostream)
  "Serializes a message object of type '<SetTrajectoryStates-response>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'status) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SetTrajectoryStates-response>) istream)
  "Deserializes a message object of type '<SetTrajectoryStates-response>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'status) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SetTrajectoryStates-response>)))
  "Returns string type for a service object of type '<SetTrajectoryStates-response>"
  "cartographer_ros_msgs/SetTrajectoryStatesResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetTrajectoryStates-response)))
  "Returns string type for a service object of type 'SetTrajectoryStates-response"
  "cartographer_ros_msgs/SetTrajectoryStatesResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SetTrajectoryStates-response>)))
  "Returns md5sum for a message object of type '<SetTrajectoryStates-response>"
  "603f1d758a63147a460462047c346b66")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SetTrajectoryStates-response)))
  "Returns md5sum for a message object of type 'SetTrajectoryStates-response"
  "603f1d758a63147a460462047c346b66")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SetTrajectoryStates-response>)))
  "Returns full string definition for message of type '<SetTrajectoryStates-response>"
  (cl:format cl:nil "cartographer_ros_msgs/StatusResponse status~%~%~%================================================================================~%MSG: cartographer_ros_msgs/StatusResponse~%# Copyright 2018 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the \"License\");~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an \"AS IS\" BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%# A common message type to indicate the outcome of a service call.~%uint8 code~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SetTrajectoryStates-response)))
  "Returns full string definition for message of type 'SetTrajectoryStates-response"
  (cl:format cl:nil "cartographer_ros_msgs/StatusResponse status~%~%~%================================================================================~%MSG: cartographer_ros_msgs/StatusResponse~%# Copyright 2018 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the \"License\");~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an \"AS IS\" BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%# A common message type to indicate the outcome of a service call.~%uint8 code~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SetTrajectoryStates-response>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'status))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SetTrajectoryStates-response>))
  "Converts a ROS message object to a list"
  (cl:list 'SetTrajectoryStates-response
    (cl:cons ':status (status msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'SetTrajectoryStates)))
  'SetTrajectoryStates-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'SetTrajectoryStates)))
  'SetTrajectoryStates-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetTrajectoryStates)))
  "Returns string type for a service object of type '<SetTrajectoryStates>"
  "cartographer_ros_msgs/SetTrajectoryStates")