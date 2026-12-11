; Auto-generated. Do not edit!


(cl:in-package cartographer_ros_msgs-msg)


;//! \htmlinclude LaserScanStates.msg.html

(cl:defclass <LaserScanStates> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass LaserScanStates (<LaserScanStates>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LaserScanStates>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LaserScanStates)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name cartographer_ros_msgs-msg:<LaserScanStates> is deprecated: use cartographer_ros_msgs-msg:LaserScanStates instead.")))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<LaserScanStates>)))
    "Constants for message type '<LaserScanStates>"
  '((:OK . 0)
    (:MISSING . 1))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'LaserScanStates)))
    "Constants for message type 'LaserScanStates"
  '((:OK . 0)
    (:MISSING . 1))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LaserScanStates>) ostream)
  "Serializes a message object of type '<LaserScanStates>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LaserScanStates>) istream)
  "Deserializes a message object of type '<LaserScanStates>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LaserScanStates>)))
  "Returns string type for a message object of type '<LaserScanStates>"
  "cartographer_ros_msgs/LaserScanStates")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LaserScanStates)))
  "Returns string type for a message object of type 'LaserScanStates"
  "cartographer_ros_msgs/LaserScanStates")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LaserScanStates>)))
  "Returns md5sum for a message object of type '<LaserScanStates>"
  "df2f7fa881ee8225da859f51dfd74f8f")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LaserScanStates)))
  "Returns md5sum for a message object of type 'LaserScanStates"
  "df2f7fa881ee8225da859f51dfd74f8f")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LaserScanStates>)))
  "Returns full string definition for message of type '<LaserScanStates>"
  (cl:format cl:nil "# Copyright 2018 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the 'License');~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an 'AS IS' BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%uint8 OK = 0~%uint8 MISSING = 1~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LaserScanStates)))
  "Returns full string definition for message of type 'LaserScanStates"
  (cl:format cl:nil "# Copyright 2018 The Cartographer Authors~%#~%# Licensed under the Apache License, Version 2.0 (the 'License');~%# you may not use this file except in compliance with the License.~%# You may obtain a copy of the License at~%#~%#      http://www.apache.org/licenses/LICENSE-2.0~%#~%# Unless required by applicable law or agreed to in writing, software~%# distributed under the License is distributed on an 'AS IS' BASIS,~%# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.~%# See the License for the specific language governing permissions and~%# limitations under the License.~%~%uint8 OK = 0~%uint8 MISSING = 1~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LaserScanStates>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LaserScanStates>))
  "Converts a ROS message object to a list"
  (cl:list 'LaserScanStates
))
