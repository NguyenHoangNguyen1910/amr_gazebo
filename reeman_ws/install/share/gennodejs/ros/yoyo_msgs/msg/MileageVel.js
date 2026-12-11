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

class MileageVel {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.dis_x = null;
      this.dis_z = null;
      this.vel_x = null;
      this.vel_z = null;
    }
    else {
      if (initObj.hasOwnProperty('dis_x')) {
        this.dis_x = initObj.dis_x
      }
      else {
        this.dis_x = 0.0;
      }
      if (initObj.hasOwnProperty('dis_z')) {
        this.dis_z = initObj.dis_z
      }
      else {
        this.dis_z = 0.0;
      }
      if (initObj.hasOwnProperty('vel_x')) {
        this.vel_x = initObj.vel_x
      }
      else {
        this.vel_x = 0.0;
      }
      if (initObj.hasOwnProperty('vel_z')) {
        this.vel_z = initObj.vel_z
      }
      else {
        this.vel_z = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type MileageVel
    // Serialize message field [dis_x]
    bufferOffset = _serializer.float32(obj.dis_x, buffer, bufferOffset);
    // Serialize message field [dis_z]
    bufferOffset = _serializer.float32(obj.dis_z, buffer, bufferOffset);
    // Serialize message field [vel_x]
    bufferOffset = _serializer.float32(obj.vel_x, buffer, bufferOffset);
    // Serialize message field [vel_z]
    bufferOffset = _serializer.float32(obj.vel_z, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MileageVel
    let len;
    let data = new MileageVel(null);
    // Deserialize message field [dis_x]
    data.dis_x = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [dis_z]
    data.dis_z = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [vel_x]
    data.vel_x = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [vel_z]
    data.vel_z = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 16;
  }

  static datatype() {
    // Returns string type for a message object
    return 'yoyo_msgs/MileageVel';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '749f24de01355bb031cf2562469d0de0';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float32 dis_x
    float32 dis_z
    float32 vel_x
    float32 vel_z
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new MileageVel(null);
    if (msg.dis_x !== undefined) {
      resolved.dis_x = msg.dis_x;
    }
    else {
      resolved.dis_x = 0.0
    }

    if (msg.dis_z !== undefined) {
      resolved.dis_z = msg.dis_z;
    }
    else {
      resolved.dis_z = 0.0
    }

    if (msg.vel_x !== undefined) {
      resolved.vel_x = msg.vel_x;
    }
    else {
      resolved.vel_x = 0.0
    }

    if (msg.vel_z !== undefined) {
      resolved.vel_z = msg.vel_z;
    }
    else {
      resolved.vel_z = 0.0
    }

    return resolved;
    }
};

module.exports = MileageVel;
