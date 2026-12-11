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

class FootPrint {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.length = null;
      this.width = null;
      this.x = null;
      this.y = null;
      this.d_x = null;
      this.d_y = null;
      this.inflation_radius = null;
    }
    else {
      if (initObj.hasOwnProperty('length')) {
        this.length = initObj.length
      }
      else {
        this.length = 0.0;
      }
      if (initObj.hasOwnProperty('width')) {
        this.width = initObj.width
      }
      else {
        this.width = 0.0;
      }
      if (initObj.hasOwnProperty('x')) {
        this.x = initObj.x
      }
      else {
        this.x = 0.0;
      }
      if (initObj.hasOwnProperty('y')) {
        this.y = initObj.y
      }
      else {
        this.y = 0.0;
      }
      if (initObj.hasOwnProperty('d_x')) {
        this.d_x = initObj.d_x
      }
      else {
        this.d_x = 0.0;
      }
      if (initObj.hasOwnProperty('d_y')) {
        this.d_y = initObj.d_y
      }
      else {
        this.d_y = 0.0;
      }
      if (initObj.hasOwnProperty('inflation_radius')) {
        this.inflation_radius = initObj.inflation_radius
      }
      else {
        this.inflation_radius = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type FootPrint
    // Serialize message field [length]
    bufferOffset = _serializer.float32(obj.length, buffer, bufferOffset);
    // Serialize message field [width]
    bufferOffset = _serializer.float32(obj.width, buffer, bufferOffset);
    // Serialize message field [x]
    bufferOffset = _serializer.float32(obj.x, buffer, bufferOffset);
    // Serialize message field [y]
    bufferOffset = _serializer.float32(obj.y, buffer, bufferOffset);
    // Serialize message field [d_x]
    bufferOffset = _serializer.float32(obj.d_x, buffer, bufferOffset);
    // Serialize message field [d_y]
    bufferOffset = _serializer.float32(obj.d_y, buffer, bufferOffset);
    // Serialize message field [inflation_radius]
    bufferOffset = _serializer.float32(obj.inflation_radius, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type FootPrint
    let len;
    let data = new FootPrint(null);
    // Deserialize message field [length]
    data.length = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [width]
    data.width = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [x]
    data.x = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [y]
    data.y = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [d_x]
    data.d_x = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [d_y]
    data.d_y = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [inflation_radius]
    data.inflation_radius = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 28;
  }

  static datatype() {
    // Returns string type for a message object
    return 'yoyo_msgs/FootPrint';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '36227096ed4e7876ed28904c6d6cefcb';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float32 length
    float32 width
    float32 x
    float32 y
    float32 d_x
    float32 d_y
    float32 inflation_radius
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new FootPrint(null);
    if (msg.length !== undefined) {
      resolved.length = msg.length;
    }
    else {
      resolved.length = 0.0
    }

    if (msg.width !== undefined) {
      resolved.width = msg.width;
    }
    else {
      resolved.width = 0.0
    }

    if (msg.x !== undefined) {
      resolved.x = msg.x;
    }
    else {
      resolved.x = 0.0
    }

    if (msg.y !== undefined) {
      resolved.y = msg.y;
    }
    else {
      resolved.y = 0.0
    }

    if (msg.d_x !== undefined) {
      resolved.d_x = msg.d_x;
    }
    else {
      resolved.d_x = 0.0
    }

    if (msg.d_y !== undefined) {
      resolved.d_y = msg.d_y;
    }
    else {
      resolved.d_y = 0.0
    }

    if (msg.inflation_radius !== undefined) {
      resolved.inflation_radius = msg.inflation_radius;
    }
    else {
      resolved.inflation_radius = 0.0
    }

    return resolved;
    }
};

module.exports = FootPrint;
