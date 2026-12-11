// Auto-generated. Do not edit!

// (in-package driver_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class odomImuPose {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.imu_angle = null;
      this.odom_x = null;
      this.odom_y = null;
      this.odom_yaw = null;
    }
    else {
      if (initObj.hasOwnProperty('imu_angle')) {
        this.imu_angle = initObj.imu_angle
      }
      else {
        this.imu_angle = 0;
      }
      if (initObj.hasOwnProperty('odom_x')) {
        this.odom_x = initObj.odom_x
      }
      else {
        this.odom_x = 0;
      }
      if (initObj.hasOwnProperty('odom_y')) {
        this.odom_y = initObj.odom_y
      }
      else {
        this.odom_y = 0;
      }
      if (initObj.hasOwnProperty('odom_yaw')) {
        this.odom_yaw = initObj.odom_yaw
      }
      else {
        this.odom_yaw = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type odomImuPose
    // Serialize message field [imu_angle]
    bufferOffset = _serializer.int16(obj.imu_angle, buffer, bufferOffset);
    // Serialize message field [odom_x]
    bufferOffset = _serializer.int32(obj.odom_x, buffer, bufferOffset);
    // Serialize message field [odom_y]
    bufferOffset = _serializer.int32(obj.odom_y, buffer, bufferOffset);
    // Serialize message field [odom_yaw]
    bufferOffset = _serializer.int16(obj.odom_yaw, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type odomImuPose
    let len;
    let data = new odomImuPose(null);
    // Deserialize message field [imu_angle]
    data.imu_angle = _deserializer.int16(buffer, bufferOffset);
    // Deserialize message field [odom_x]
    data.odom_x = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [odom_y]
    data.odom_y = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [odom_yaw]
    data.odom_yaw = _deserializer.int16(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 12;
  }

  static datatype() {
    // Returns string type for a message object
    return 'driver_msgs/odomImuPose';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '3dae7f3e6f42457b89a64cf086f35f7f';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    int16 imu_angle
    int32 odom_x
    int32 odom_y
    int16 odom_yaw
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new odomImuPose(null);
    if (msg.imu_angle !== undefined) {
      resolved.imu_angle = msg.imu_angle;
    }
    else {
      resolved.imu_angle = 0
    }

    if (msg.odom_x !== undefined) {
      resolved.odom_x = msg.odom_x;
    }
    else {
      resolved.odom_x = 0
    }

    if (msg.odom_y !== undefined) {
      resolved.odom_y = msg.odom_y;
    }
    else {
      resolved.odom_y = 0
    }

    if (msg.odom_yaw !== undefined) {
      resolved.odom_yaw = msg.odom_yaw;
    }
    else {
      resolved.odom_yaw = 0
    }

    return resolved;
    }
};

module.exports = odomImuPose;
