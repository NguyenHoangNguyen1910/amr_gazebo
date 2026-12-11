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

class WheelStatus {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.status = null;
      this.current_l = null;
      this.current_r = null;
      this.temp_l = null;
      this.temp_r = null;
      this.drive_templ = null;
      this.drive_tempr = null;
      this.error_l = null;
      this.error_r = null;
      this.version = null;
      this.model = null;
    }
    else {
      if (initObj.hasOwnProperty('status')) {
        this.status = initObj.status
      }
      else {
        this.status = 0;
      }
      if (initObj.hasOwnProperty('current_l')) {
        this.current_l = initObj.current_l
      }
      else {
        this.current_l = 0;
      }
      if (initObj.hasOwnProperty('current_r')) {
        this.current_r = initObj.current_r
      }
      else {
        this.current_r = 0;
      }
      if (initObj.hasOwnProperty('temp_l')) {
        this.temp_l = initObj.temp_l
      }
      else {
        this.temp_l = 0;
      }
      if (initObj.hasOwnProperty('temp_r')) {
        this.temp_r = initObj.temp_r
      }
      else {
        this.temp_r = 0;
      }
      if (initObj.hasOwnProperty('drive_templ')) {
        this.drive_templ = initObj.drive_templ
      }
      else {
        this.drive_templ = 0;
      }
      if (initObj.hasOwnProperty('drive_tempr')) {
        this.drive_tempr = initObj.drive_tempr
      }
      else {
        this.drive_tempr = 0;
      }
      if (initObj.hasOwnProperty('error_l')) {
        this.error_l = initObj.error_l
      }
      else {
        this.error_l = 0;
      }
      if (initObj.hasOwnProperty('error_r')) {
        this.error_r = initObj.error_r
      }
      else {
        this.error_r = 0;
      }
      if (initObj.hasOwnProperty('version')) {
        this.version = initObj.version
      }
      else {
        this.version = '';
      }
      if (initObj.hasOwnProperty('model')) {
        this.model = initObj.model
      }
      else {
        this.model = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type WheelStatus
    // Serialize message field [status]
    bufferOffset = _serializer.uint16(obj.status, buffer, bufferOffset);
    // Serialize message field [current_l]
    bufferOffset = _serializer.uint16(obj.current_l, buffer, bufferOffset);
    // Serialize message field [current_r]
    bufferOffset = _serializer.uint16(obj.current_r, buffer, bufferOffset);
    // Serialize message field [temp_l]
    bufferOffset = _serializer.uint16(obj.temp_l, buffer, bufferOffset);
    // Serialize message field [temp_r]
    bufferOffset = _serializer.uint16(obj.temp_r, buffer, bufferOffset);
    // Serialize message field [drive_templ]
    bufferOffset = _serializer.uint16(obj.drive_templ, buffer, bufferOffset);
    // Serialize message field [drive_tempr]
    bufferOffset = _serializer.uint16(obj.drive_tempr, buffer, bufferOffset);
    // Serialize message field [error_l]
    bufferOffset = _serializer.uint16(obj.error_l, buffer, bufferOffset);
    // Serialize message field [error_r]
    bufferOffset = _serializer.uint16(obj.error_r, buffer, bufferOffset);
    // Serialize message field [version]
    bufferOffset = _serializer.string(obj.version, buffer, bufferOffset);
    // Serialize message field [model]
    bufferOffset = _serializer.string(obj.model, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type WheelStatus
    let len;
    let data = new WheelStatus(null);
    // Deserialize message field [status]
    data.status = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [current_l]
    data.current_l = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [current_r]
    data.current_r = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [temp_l]
    data.temp_l = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [temp_r]
    data.temp_r = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [drive_templ]
    data.drive_templ = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [drive_tempr]
    data.drive_tempr = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [error_l]
    data.error_l = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [error_r]
    data.error_r = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [version]
    data.version = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [model]
    data.model = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.version);
    length += _getByteLength(object.model);
    return length + 26;
  }

  static datatype() {
    // Returns string type for a message object
    return 'driver_msgs/WheelStatus';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'b18ae0ebc141414fad58c6a8c82e2c65';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    uint16 status
    uint16 current_l
    uint16 current_r
    uint16 temp_l
    uint16 temp_r
    uint16 drive_templ
    uint16 drive_tempr
    uint16 error_l
    uint16 error_r
    string version
    string model
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new WheelStatus(null);
    if (msg.status !== undefined) {
      resolved.status = msg.status;
    }
    else {
      resolved.status = 0
    }

    if (msg.current_l !== undefined) {
      resolved.current_l = msg.current_l;
    }
    else {
      resolved.current_l = 0
    }

    if (msg.current_r !== undefined) {
      resolved.current_r = msg.current_r;
    }
    else {
      resolved.current_r = 0
    }

    if (msg.temp_l !== undefined) {
      resolved.temp_l = msg.temp_l;
    }
    else {
      resolved.temp_l = 0
    }

    if (msg.temp_r !== undefined) {
      resolved.temp_r = msg.temp_r;
    }
    else {
      resolved.temp_r = 0
    }

    if (msg.drive_templ !== undefined) {
      resolved.drive_templ = msg.drive_templ;
    }
    else {
      resolved.drive_templ = 0
    }

    if (msg.drive_tempr !== undefined) {
      resolved.drive_tempr = msg.drive_tempr;
    }
    else {
      resolved.drive_tempr = 0
    }

    if (msg.error_l !== undefined) {
      resolved.error_l = msg.error_l;
    }
    else {
      resolved.error_l = 0
    }

    if (msg.error_r !== undefined) {
      resolved.error_r = msg.error_r;
    }
    else {
      resolved.error_r = 0
    }

    if (msg.version !== undefined) {
      resolved.version = msg.version;
    }
    else {
      resolved.version = ''
    }

    if (msg.model !== undefined) {
      resolved.model = msg.model;
    }
    else {
      resolved.model = ''
    }

    return resolved;
    }
};

module.exports = WheelStatus;
