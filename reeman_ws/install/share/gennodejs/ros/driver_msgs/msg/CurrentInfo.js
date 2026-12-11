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

class CurrentInfo {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.voltage = null;
      this.current = null;
      this.adapter_current = null;
      this.warning = null;
      this.online = null;
    }
    else {
      if (initObj.hasOwnProperty('voltage')) {
        this.voltage = initObj.voltage
      }
      else {
        this.voltage = 0;
      }
      if (initObj.hasOwnProperty('current')) {
        this.current = initObj.current
      }
      else {
        this.current = 0;
      }
      if (initObj.hasOwnProperty('adapter_current')) {
        this.adapter_current = initObj.adapter_current
      }
      else {
        this.adapter_current = 0;
      }
      if (initObj.hasOwnProperty('warning')) {
        this.warning = initObj.warning
      }
      else {
        this.warning = 0;
      }
      if (initObj.hasOwnProperty('online')) {
        this.online = initObj.online
      }
      else {
        this.online = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type CurrentInfo
    // Serialize message field [voltage]
    bufferOffset = _serializer.uint16(obj.voltage, buffer, bufferOffset);
    // Serialize message field [current]
    bufferOffset = _serializer.int16(obj.current, buffer, bufferOffset);
    // Serialize message field [adapter_current]
    bufferOffset = _serializer.uint16(obj.adapter_current, buffer, bufferOffset);
    // Serialize message field [warning]
    bufferOffset = _serializer.uint16(obj.warning, buffer, bufferOffset);
    // Serialize message field [online]
    bufferOffset = _serializer.uint8(obj.online, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type CurrentInfo
    let len;
    let data = new CurrentInfo(null);
    // Deserialize message field [voltage]
    data.voltage = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [current]
    data.current = _deserializer.int16(buffer, bufferOffset);
    // Deserialize message field [adapter_current]
    data.adapter_current = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [warning]
    data.warning = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [online]
    data.online = _deserializer.uint8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 9;
  }

  static datatype() {
    // Returns string type for a message object
    return 'driver_msgs/CurrentInfo';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '51d839130b9d0ae6fedc078df065e247';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    uint16 voltage
    int16 current
    uint16 adapter_current
    uint16 warning
    uint8 online
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new CurrentInfo(null);
    if (msg.voltage !== undefined) {
      resolved.voltage = msg.voltage;
    }
    else {
      resolved.voltage = 0
    }

    if (msg.current !== undefined) {
      resolved.current = msg.current;
    }
    else {
      resolved.current = 0
    }

    if (msg.adapter_current !== undefined) {
      resolved.adapter_current = msg.adapter_current;
    }
    else {
      resolved.adapter_current = 0
    }

    if (msg.warning !== undefined) {
      resolved.warning = msg.warning;
    }
    else {
      resolved.warning = 0
    }

    if (msg.online !== undefined) {
      resolved.online = msg.online;
    }
    else {
      resolved.online = 0
    }

    return resolved;
    }
};

module.exports = CurrentInfo;
