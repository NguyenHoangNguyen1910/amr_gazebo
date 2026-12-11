;; Auto-generated. Do not edit!


(when (boundp 'cartographer_ros_msgs::LaserScanStates)
  (if (not (find-package "CARTOGRAPHER_ROS_MSGS"))
    (make-package "CARTOGRAPHER_ROS_MSGS"))
  (shadow 'LaserScanStates (find-package "CARTOGRAPHER_ROS_MSGS")))
(unless (find-package "CARTOGRAPHER_ROS_MSGS::LASERSCANSTATES")
  (make-package "CARTOGRAPHER_ROS_MSGS::LASERSCANSTATES"))

(in-package "ROS")
;;//! \htmlinclude LaserScanStates.msg.html


(intern "*OK*" (find-package "CARTOGRAPHER_ROS_MSGS::LASERSCANSTATES"))
(shadow '*OK* (find-package "CARTOGRAPHER_ROS_MSGS::LASERSCANSTATES"))
(defconstant cartographer_ros_msgs::LaserScanStates::*OK* 0)
(intern "*MISSING*" (find-package "CARTOGRAPHER_ROS_MSGS::LASERSCANSTATES"))
(shadow '*MISSING* (find-package "CARTOGRAPHER_ROS_MSGS::LASERSCANSTATES"))
(defconstant cartographer_ros_msgs::LaserScanStates::*MISSING* 1)

(defun cartographer_ros_msgs::LaserScanStates-to-symbol (const)
  (cond
        ((= const 0) 'cartographer_ros_msgs::LaserScanStates::*OK*)
        ((= const 1) 'cartographer_ros_msgs::LaserScanStates::*MISSING*)
        (t nil)))

(defclass cartographer_ros_msgs::LaserScanStates
  :super ros::object
  :slots ())

(defmethod cartographer_ros_msgs::LaserScanStates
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

(setf (get cartographer_ros_msgs::LaserScanStates :md5sum-) "df2f7fa881ee8225da859f51dfd74f8f")
(setf (get cartographer_ros_msgs::LaserScanStates :datatype-) "cartographer_ros_msgs/LaserScanStates")
(setf (get cartographer_ros_msgs::LaserScanStates :definition-)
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

uint8 OK = 0
uint8 MISSING = 1


")



(provide :cartographer_ros_msgs/LaserScanStates "df2f7fa881ee8225da859f51dfd74f8f")


