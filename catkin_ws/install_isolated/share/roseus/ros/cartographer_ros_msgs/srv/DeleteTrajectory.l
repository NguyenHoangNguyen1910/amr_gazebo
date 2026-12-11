;; Auto-generated. Do not edit!


(when (boundp 'cartographer_ros_msgs::DeleteTrajectory)
  (if (not (find-package "CARTOGRAPHER_ROS_MSGS"))
    (make-package "CARTOGRAPHER_ROS_MSGS"))
  (shadow 'DeleteTrajectory (find-package "CARTOGRAPHER_ROS_MSGS")))
(unless (find-package "CARTOGRAPHER_ROS_MSGS::DELETETRAJECTORY")
  (make-package "CARTOGRAPHER_ROS_MSGS::DELETETRAJECTORY"))
(unless (find-package "CARTOGRAPHER_ROS_MSGS::DELETETRAJECTORYREQUEST")
  (make-package "CARTOGRAPHER_ROS_MSGS::DELETETRAJECTORYREQUEST"))
(unless (find-package "CARTOGRAPHER_ROS_MSGS::DELETETRAJECTORYRESPONSE")
  (make-package "CARTOGRAPHER_ROS_MSGS::DELETETRAJECTORYRESPONSE"))

(in-package "ROS")





(defclass cartographer_ros_msgs::DeleteTrajectoryRequest
  :super ros::object
  :slots (_trajectory_id ))

(defmethod cartographer_ros_msgs::DeleteTrajectoryRequest
  (:init
   (&key
    ((:trajectory_id __trajectory_id) "")
    )
   (send-super :init)
   (setq _trajectory_id (string __trajectory_id))
   self)
  (:trajectory_id
   (&optional __trajectory_id)
   (if __trajectory_id (setq _trajectory_id __trajectory_id)) _trajectory_id)
  (:serialization-length
   ()
   (+
    ;; string _trajectory_id
    4 (length _trajectory_id)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _trajectory_id
       (write-long (length _trajectory_id) s) (princ _trajectory_id s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _trajectory_id
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _trajectory_id (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass cartographer_ros_msgs::DeleteTrajectoryResponse
  :super ros::object
  :slots (_status _trajectory_id ))

(defmethod cartographer_ros_msgs::DeleteTrajectoryResponse
  (:init
   (&key
    ((:status __status) (instance cartographer_ros_msgs::StatusResponse :init))
    ((:trajectory_id __trajectory_id) 0)
    )
   (send-super :init)
   (setq _status __status)
   (setq _trajectory_id (round __trajectory_id))
   self)
  (:status
   (&rest __status)
   (if (keywordp (car __status))
       (send* _status __status)
     (progn
       (if __status (setq _status (car __status)))
       _status)))
  (:trajectory_id
   (&optional __trajectory_id)
   (if __trajectory_id (setq _trajectory_id __trajectory_id)) _trajectory_id)
  (:serialization-length
   ()
   (+
    ;; cartographer_ros_msgs/StatusResponse _status
    (send _status :serialization-length)
    ;; int32 _trajectory_id
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; cartographer_ros_msgs/StatusResponse _status
       (send _status :serialize s)
     ;; int32 _trajectory_id
       (write-long _trajectory_id s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; cartographer_ros_msgs/StatusResponse _status
     (send _status :deserialize buf ptr-) (incf ptr- (send _status :serialization-length))
   ;; int32 _trajectory_id
     (setq _trajectory_id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass cartographer_ros_msgs::DeleteTrajectory
  :super ros::object
  :slots ())

(setf (get cartographer_ros_msgs::DeleteTrajectory :md5sum-) "f150ad03645f950a4385ef95b53685be")
(setf (get cartographer_ros_msgs::DeleteTrajectory :datatype-) "cartographer_ros_msgs/DeleteTrajectory")
(setf (get cartographer_ros_msgs::DeleteTrajectory :request) cartographer_ros_msgs::DeleteTrajectoryRequest)
(setf (get cartographer_ros_msgs::DeleteTrajectory :response) cartographer_ros_msgs::DeleteTrajectoryResponse)

(defmethod cartographer_ros_msgs::DeleteTrajectoryRequest
  (:response () (instance cartographer_ros_msgs::DeleteTrajectoryResponse :init)))

(setf (get cartographer_ros_msgs::DeleteTrajectoryRequest :md5sum-) "f150ad03645f950a4385ef95b53685be")
(setf (get cartographer_ros_msgs::DeleteTrajectoryRequest :datatype-) "cartographer_ros_msgs/DeleteTrajectoryRequest")
(setf (get cartographer_ros_msgs::DeleteTrajectoryRequest :definition-)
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

string trajectory_id
---
cartographer_ros_msgs/StatusResponse status
int32 trajectory_id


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

(setf (get cartographer_ros_msgs::DeleteTrajectoryResponse :md5sum-) "f150ad03645f950a4385ef95b53685be")
(setf (get cartographer_ros_msgs::DeleteTrajectoryResponse :datatype-) "cartographer_ros_msgs/DeleteTrajectoryResponse")
(setf (get cartographer_ros_msgs::DeleteTrajectoryResponse :definition-)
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

string trajectory_id
---
cartographer_ros_msgs/StatusResponse status
int32 trajectory_id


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



(provide :cartographer_ros_msgs/DeleteTrajectory "f150ad03645f950a4385ef95b53685be")


