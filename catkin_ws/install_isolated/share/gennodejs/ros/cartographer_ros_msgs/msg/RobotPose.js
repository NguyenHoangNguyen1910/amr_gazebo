// Auto-generated. Do not edit!

// (in-package cartographer_ros_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let geometry_msgs = _finder('geometry_msgs');

//-----------------------------------------------------------

class RobotPose {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.robot_pose = null;
      this.covariance_score = null;
      this.current_trajectory = null;
      this.last_update_pose = null;
      this.last_update_duration = null;
    }
    else {
      if (initObj.hasOwnProperty('robot_pose')) {
        this.robot_pose = initObj.robot_pose
      }
      else {
        this.robot_pose = new geometry_msgs.msg.Pose();
      }
      if (initObj.hasOwnProperty('covariance_score')) {
        this.covariance_score = initObj.covariance_score
      }
      else {
        this.covariance_score = 0.0;
      }
      if (initObj.hasOwnProperty('current_trajectory')) {
        this.current_trajectory = initObj.current_trajectory
      }
      else {
        this.current_trajectory = '';
      }
      if (initObj.hasOwnProperty('last_update_pose')) {
        this.last_update_pose = initObj.last_update_pose
      }
      else {
        this.last_update_pose = new geometry_msgs.msg.Pose();
      }
      if (initObj.hasOwnProperty('last_update_duration')) {
        this.last_update_duration = initObj.last_update_duration
      }
      else {
        this.last_update_duration = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type RobotPose
    // Serialize message field [robot_pose]
    bufferOffset = geometry_msgs.msg.Pose.serialize(obj.robot_pose, buffer, bufferOffset);
    // Serialize message field [covariance_score]
    bufferOffset = _serializer.float32(obj.covariance_score, buffer, bufferOffset);
    // Serialize message field [current_trajectory]
    bufferOffset = _serializer.string(obj.current_trajectory, buffer, bufferOffset);
    // Serialize message field [last_update_pose]
    bufferOffset = geometry_msgs.msg.Pose.serialize(obj.last_update_pose, buffer, bufferOffset);
    // Serialize message field [last_update_duration]
    bufferOffset = _serializer.float32(obj.last_update_duration, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type RobotPose
    let len;
    let data = new RobotPose(null);
    // Deserialize message field [robot_pose]
    data.robot_pose = geometry_msgs.msg.Pose.deserialize(buffer, bufferOffset);
    // Deserialize message field [covariance_score]
    data.covariance_score = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [current_trajectory]
    data.current_trajectory = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [last_update_pose]
    data.last_update_pose = geometry_msgs.msg.Pose.deserialize(buffer, bufferOffset);
    // Deserialize message field [last_update_duration]
    data.last_update_duration = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.current_trajectory);
    return length + 124;
  }

  static datatype() {
    // Returns string type for a message object
    return 'cartographer_ros_msgs/RobotPose';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '5e58e9d638ee6bdcb67855d4fb8901e9';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Copyright 2018 The Cartographer Authors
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
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new RobotPose(null);
    if (msg.robot_pose !== undefined) {
      resolved.robot_pose = geometry_msgs.msg.Pose.Resolve(msg.robot_pose)
    }
    else {
      resolved.robot_pose = new geometry_msgs.msg.Pose()
    }

    if (msg.covariance_score !== undefined) {
      resolved.covariance_score = msg.covariance_score;
    }
    else {
      resolved.covariance_score = 0.0
    }

    if (msg.current_trajectory !== undefined) {
      resolved.current_trajectory = msg.current_trajectory;
    }
    else {
      resolved.current_trajectory = ''
    }

    if (msg.last_update_pose !== undefined) {
      resolved.last_update_pose = geometry_msgs.msg.Pose.Resolve(msg.last_update_pose)
    }
    else {
      resolved.last_update_pose = new geometry_msgs.msg.Pose()
    }

    if (msg.last_update_duration !== undefined) {
      resolved.last_update_duration = msg.last_update_duration;
    }
    else {
      resolved.last_update_duration = 0.0
    }

    return resolved;
    }
};

module.exports = RobotPose;
