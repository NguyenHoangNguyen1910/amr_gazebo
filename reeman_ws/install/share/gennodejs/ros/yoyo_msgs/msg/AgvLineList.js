// Auto-generated. Do not edit!

// (in-package yoyo_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let AgvLine = require('./AgvLine.js');

//-----------------------------------------------------------

class AgvLineList {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.agvlines = null;
    }
    else {
      if (initObj.hasOwnProperty('agvlines')) {
        this.agvlines = initObj.agvlines
      }
      else {
        this.agvlines = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type AgvLineList
    // Serialize message field [agvlines]
    // Serialize the length for message field [agvlines]
    bufferOffset = _serializer.uint32(obj.agvlines.length, buffer, bufferOffset);
    obj.agvlines.forEach((val) => {
      bufferOffset = AgvLine.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type AgvLineList
    let len;
    let data = new AgvLineList(null);
    // Deserialize message field [agvlines]
    // Deserialize array length for message field [agvlines]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.agvlines = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.agvlines[i] = AgvLine.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    object.agvlines.forEach((val) => {
      length += AgvLine.getMessageSize(val);
    });
    return length + 4;
  }

  static datatype() {
    // Returns string type for a message object
    return 'yoyo_msgs/AgvLineList';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'd5ce0b4e6b8b729fca2ea24ebb9e5ca7';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # tag lines
    
    AgvLine[] agvlines
    ================================================================================
    MSG: yoyo_msgs/AgvLine
    string start
    float32 leftd
    float32 rightd
    string[] left
    string[] right
    string goal
    string name
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new AgvLineList(null);
    if (msg.agvlines !== undefined) {
      resolved.agvlines = new Array(msg.agvlines.length);
      for (let i = 0; i < resolved.agvlines.length; ++i) {
        resolved.agvlines[i] = AgvLine.Resolve(msg.agvlines[i]);
      }
    }
    else {
      resolved.agvlines = []
    }

    return resolved;
    }
};

module.exports = AgvLineList;
