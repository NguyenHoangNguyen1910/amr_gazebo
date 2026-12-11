;; Auto-generated. Do not edit!


(when (boundp 'cartographer_ros_msgs::RobotPose)
  (if (not (find-package "CARTOGRAPHER_ROS_MSGS"))
    (make-package "CARTOGRAPHER_ROS_MSGS"))
  (shadow 'RobotPose (find-package "CARTOGRAPHER_ROS_MSGS")))
(unless (find-package "CARTOGRAPHER_ROS_MSGS::ROBOTPOSE")
  (make-package "CARTOGRAPHER_ROS_MSGS::ROBOTPOSE"))

(in-package "ROS")
;;//! \htmlinclude RobotPose.msg.html
(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))


(defclass cartographer_ros_msgs::RobotPose
  :super ros::object
  :slots (_robot_pose _covariance_score _current_trajectory _last_update_pose _last_update_duration ))

(defmethod cartographer_ros_msgs::RobotPose
  (:init
   (&key
    ((:robot_pose __robot_pose) (instance geometry_msgs::Pose :init))
    ((:covariance_score __covariance_score) 0.0)
    ((:current_trajectory __current_trajectory) "")
    ((:last_update_pose __last_update_pose) (instance geometry_msgs::Pose :init))
    ((:last_update_duration __last_update_duration) 0.0)
    )
   (send-super :init)
   (setq _robot_pose __robot_pose)
   (setq _covariance_score (float __covariance_score))
   (setq _current_trajectory (string __current_trajectory))
   (setq _last_update_pose __last_update_pose)
   (setq _last_update_duration (float __last_update_duration))
   self)
  (:robot_pose
   (&rest __robot_pose)
   (if (keywordp (car __robot_pose))
       (send* _robot_pose __robot_pose)
     (progn
       (if __robot_pose (setq _robot_pose (car __robot_pose)))
       _robot_pose)))
  (:covariance_score
   (&optional __covariance_score)
   (if __covariance_score (setq _covariance_score __covariance_score)) _covariance_score)
  (:current_trajectory
   (&optional __current_trajectory)
   (if __current_trajectory (setq _current_trajectory __current_trajectory)) _current_trajectory)
  (:last_update_pose
   (&rest __last_update_pose)
   (if (keywordp (car __last_update_pose))
       (send* _last_update_pose __last_update_pose)
     (progn
       (if __last_update_pose (setq _last_update_pose (car __last_update_pose)))
       _last_update_pose)))
  (:last_update_duration
   (&optional __last_update_duration)
   (if __last_update_duration (setq _last_update_duration __last_update_duration)) _last_update_duration)
  (:serialization-length
   ()
   (+
    ;; geometry_msgs/Pose _robot_pose
    (send _robot_pose :serialization-length)
    ;; float32 _covariance_score
    4
    ;; string _current_trajectory
    4 (length _current_trajectory)
    ;; geometry_msgs/Pose _last_update_pose
    (send _last_update_pose :serialization-length)
    ;; float32 _last_update_duration
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; geometry_msgs/Pose _robot_pose
       (send _robot_pose :serialize s)
     ;; float32 _covariance_score
       (sys::poke _covariance_score (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; string _current_trajectory
       (write-long (length _current_trajectory) s) (princ _current_trajectory s)
     ;; geometry_msgs/Pose _last_update_pose
       (send _last_update_pose :serialize s)
     ;; float32 _last_update_duration
       (sys::poke _last_update_duration (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; geometry_msgs/Pose _robot_pose
     (send _robot_pose :deserialize buf ptr-) (incf ptr- (send _robot_pose :serialization-length))
   ;; float32 _covariance_score
     (setq _covariance_score (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; string _current_trajectory
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _current_trajectory (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; geometry_msgs/Pose _last_update_pose
     (send _last_update_pose :deserialize buf ptr-) (incf ptr- (send _last_update_pose :serialization-length))
   ;; float32 _last_update_duration
     (setq _last_update_duration (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get cartographer_ros_msgs::RobotPose :md5sum-) "5e58e9d638ee6bdcb67855d4fb8901e9")
(setf (get cartographer_ros_msgs::RobotPose :datatype-) "cartographer_ros_msgs/RobotPose")
(setf (get cartographer_ros_msgs::RobotPose :definition-)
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

geometry_msgs/Pose robot_pose
float32 covariance_score
string current_trajectory
geometry_msgs/Pose last_update_pose
float32 last_update_duration

================================================================================
MSG: geometry_msgs/Pose
# A representation of pose in free space, composed of position and orientation. 
Point position
Quaternion orientation

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

================================================================================
MSG: geometry_msgs/Quaternion
# This represents an orientation in free space in quaternion form.

float64 x
float64 y
float64 z
float64 w

")



(provide :cartographer_ros_msgs/RobotPose "5e58e9d638ee6bdcb67855d4fb8901e9")


