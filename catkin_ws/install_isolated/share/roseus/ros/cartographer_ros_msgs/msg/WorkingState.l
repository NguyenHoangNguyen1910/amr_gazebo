;; Auto-generated. Do not edit!


(when (boundp 'cartographer_ros_msgs::WorkingState)
  (if (not (find-package "CARTOGRAPHER_ROS_MSGS"))
    (make-package "CARTOGRAPHER_ROS_MSGS"))
  (shadow 'WorkingState (find-package "CARTOGRAPHER_ROS_MSGS")))
(unless (find-package "CARTOGRAPHER_ROS_MSGS::WORKINGSTATE")
  (make-package "CARTOGRAPHER_ROS_MSGS::WORKINGSTATE"))

(in-package "ROS")
;;//! \htmlinclude WorkingState.msg.html


(defclass cartographer_ros_msgs::WorkingState
  :super ros::object
  :slots (_state ))

(defmethod cartographer_ros_msgs::WorkingState
  (:init
   (&key
    ((:state __state) "")
    )
   (send-super :init)
   (setq _state (string __state))
   self)
  (:state
   (&optional __state)
   (if __state (setq _state __state)) _state)
  (:serialization-length
   ()
   (+
    ;; string _state
    4 (length _state)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _state
       (write-long (length _state) s) (princ _state s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _state
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _state (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get cartographer_ros_msgs::WorkingState :md5sum-) "af6d3a99f0fbeb66d3248fa4b3e675fb")
(setf (get cartographer_ros_msgs::WorkingState :datatype-) "cartographer_ros_msgs/WorkingState")
(setf (get cartographer_ros_msgs::WorkingState :definition-)
      "# Copyright 2018 The Cartographer Authors
#
# Licensed under the Apache License, Version 2.0 (the 'License');
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an 'AS IS' BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

string state

")



(provide :cartographer_ros_msgs/WorkingState "af6d3a99f0fbeb66d3248fa4b3e675fb")


