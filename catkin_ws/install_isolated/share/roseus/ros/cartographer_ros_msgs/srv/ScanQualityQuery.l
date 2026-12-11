;; Auto-generated. Do not edit!


(when (boundp 'cartographer_ros_msgs::ScanQualityQuery)
  (if (not (find-package "CARTOGRAPHER_ROS_MSGS"))
    (make-package "CARTOGRAPHER_ROS_MSGS"))
  (shadow 'ScanQualityQuery (find-package "CARTOGRAPHER_ROS_MSGS")))
(unless (find-package "CARTOGRAPHER_ROS_MSGS::SCANQUALITYQUERY")
  (make-package "CARTOGRAPHER_ROS_MSGS::SCANQUALITYQUERY"))
(unless (find-package "CARTOGRAPHER_ROS_MSGS::SCANQUALITYQUERYREQUEST")
  (make-package "CARTOGRAPHER_ROS_MSGS::SCANQUALITYQUERYREQUEST"))
(unless (find-package "CARTOGRAPHER_ROS_MSGS::SCANQUALITYQUERYRESPONSE")
  (make-package "CARTOGRAPHER_ROS_MSGS::SCANQUALITYQUERYRESPONSE"))

(in-package "ROS")





(defclass cartographer_ros_msgs::ScanQualityQueryRequest
  :super ros::object
  :slots ())

(defmethod cartographer_ros_msgs::ScanQualityQueryRequest
  (:init
   (&key
    )
   (send-super :init)
   self)
  (:serialization-length
   ()
   (+
    0
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;;
   self)
  )

(defclass cartographer_ros_msgs::ScanQualityQueryResponse
  :super ros::object
  :slots (_status ))

(defmethod cartographer_ros_msgs::ScanQualityQueryResponse
  (:init
   (&key
    ((:status __status) (instance cartographer_ros_msgs::StatusResponse :init))
    )
   (send-super :init)
   (setq _status __status)
   self)
  (:status
   (&rest __status)
   (if (keywordp (car __status))
       (send* _status __status)
     (progn
       (if __status (setq _status (car __status)))
       _status)))
  (:serialization-length
   ()
   (+
    ;; cartographer_ros_msgs/StatusResponse _status
    (send _status :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; cartographer_ros_msgs/StatusResponse _status
       (send _status :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; cartographer_ros_msgs/StatusResponse _status
     (send _status :deserialize buf ptr-) (incf ptr- (send _status :serialization-length))
   ;;
   self)
  )

(defclass cartographer_ros_msgs::ScanQualityQuery
  :super ros::object
  :slots ())

(setf (get cartographer_ros_msgs::ScanQualityQuery :md5sum-) "4e6ca4e44081fa06b258fa12804ea7cb")
(setf (get cartographer_ros_msgs::ScanQualityQuery :datatype-) "cartographer_ros_msgs/ScanQualityQuery")
(setf (get cartographer_ros_msgs::ScanQualityQuery :request) cartographer_ros_msgs::ScanQualityQueryRequest)
(setf (get cartographer_ros_msgs::ScanQualityQuery :response) cartographer_ros_msgs::ScanQualityQueryResponse)

(defmethod cartographer_ros_msgs::ScanQualityQueryRequest
  (:response () (instance cartographer_ros_msgs::ScanQualityQueryResponse :init)))

(setf (get cartographer_ros_msgs::ScanQualityQueryRequest :md5sum-) "4e6ca4e44081fa06b258fa12804ea7cb")
(setf (get cartographer_ros_msgs::ScanQualityQueryRequest :datatype-) "cartographer_ros_msgs/ScanQualityQueryRequest")
(setf (get cartographer_ros_msgs::ScanQualityQueryRequest :definition-)
      "# Copyright 2016 The Cartographer Authors
#
# Licensed under the Apache License, Version 2.0 (the \"License\");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an \"AS IS\" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.


---
cartographer_ros_msgs/StatusResponse status


================================================================================
MSG: cartographer_ros_msgs/StatusResponse
# Copyright 2018 The Cartographer Authors
#
# Licensed under the Apache License, Version 2.0 (the \"License\");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an \"AS IS\" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# A common message type to indicate the outcome of a service call.
uint8 code
string message
")

(setf (get cartographer_ros_msgs::ScanQualityQueryResponse :md5sum-) "4e6ca4e44081fa06b258fa12804ea7cb")
(setf (get cartographer_ros_msgs::ScanQualityQueryResponse :datatype-) "cartographer_ros_msgs/ScanQualityQueryResponse")
(setf (get cartographer_ros_msgs::ScanQualityQueryResponse :definition-)
      "# Copyright 2016 The Cartographer Authors
#
# Licensed under the Apache License, Version 2.0 (the \"License\");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an \"AS IS\" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.


---
cartographer_ros_msgs/StatusResponse status


================================================================================
MSG: cartographer_ros_msgs/StatusResponse
# Copyright 2018 The Cartographer Authors
#
# Licensed under the Apache License, Version 2.0 (the \"License\");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an \"AS IS\" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# A common message type to indicate the outcome of a service call.
uint8 code
string message
")



(provide :cartographer_ros_msgs/ScanQualityQuery "4e6ca4e44081fa06b258fa12804ea7cb")


