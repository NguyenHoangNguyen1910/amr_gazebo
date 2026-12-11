// Auto-generated. Do not edit!

// (in-package yoyo_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class MoveRobot {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.dis_x = null;
      this.dis_angle = null;
      this.vel_x = null;
      this.vel_angle = null;
    }
    else {
      if (initObj.hasOwnProperty('dis_x')) {
        this.dis_x = initObj.dis_x
      }
      else {
        this.dis_x = 0.0;
      }
      if (initObj.hasOwnProperty('dis_angle')) {
        this.dis_angle = initObj.dis_angle
      }
      else {
        this.dis_angle = 0.0;
      }
      if (initObj.hasOwnProperty('vel_x')) {
        this.vel_x = initObj.vel_x
      }
      else {
        this.vel_x = 0.0;
      }
      if (initObj.hasOwnProperty('vel_angle')) {
        this.vel_angle = initObj.vel_angle
      }
      else {
        this.vel_angle = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type MoveRobot
    // Serialize message field [dis_x]
    bufferOffset = _serializer.float64(obj.dis_x, buffer, bufferOffset);
    // Serialize message field [dis_angle]
    bufferOffset = _serializer.float64(obj.dis_angle, buffer, bufferOffset);
    // Serialize message field [vel_x]
    bufferOffset = _serializer.float64(obj.vel_x, buffer, bufferOffset);
    // Serialize message field [vel_angle]
    bufferOffset = _serializer.float64(obj.vel_angle, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MoveRobot
    let len;
    let data = new MoveRobot(null);
    // Deserialize message field [dis_x]
    data.dis_x = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [dis_angle]
    data.dis_angle = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [vel_x]
    data.vel_x = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [vel_angle]
    data.vel_angle = _deserializer.float64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 32;
  }

  static datatype() {
    // Returns string type for a message object
    return 'yoyo_msgs/MoveRobot';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '309e1a5a5dd972ff018cd4c506e27ce0';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float64 dis_x
    float64 dis_angle
    float64 vel_x
    float64 vel_angle
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new MoveRobot(null);
    if (msg.dis_x !== undefined) {
      resolved.dis_x = msg.dis_x;
    }
    else {
      resolved.dis_x = 0.0
    }

    if (msg.dis_angle !== undefined) {
      resolved.dis_angle = msg.dis_angle;
    }
    else {
      resolved.dis_angle = 0.0
    }

    if (msg.vel_x !== undefined) {
      resolved.vel_x = msg.vel_x;
    }
    else {
      resolved.vel_x = 0.0
    }

    if (msg.vel_angle !== undefined) {
      resolved.vel_angle = msg.vel_angle;
    }
    else {
      resolved.vel_angle = 0.0
    }

    return resolved;
    }
};

module.exports = MoveRobot;
