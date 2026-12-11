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

class AgvLine {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.start = null;
      this.leftd = null;
      this.rightd = null;
      this.left = null;
      this.right = null;
      this.goal = null;
      this.name = null;
    }
    else {
      if (initObj.hasOwnProperty('start')) {
        this.start = initObj.start
      }
      else {
        this.start = '';
      }
      if (initObj.hasOwnProperty('leftd')) {
        this.leftd = initObj.leftd
      }
      else {
        this.leftd = 0.0;
      }
      if (initObj.hasOwnProperty('rightd')) {
        this.rightd = initObj.rightd
      }
      else {
        this.rightd = 0.0;
      }
      if (initObj.hasOwnProperty('left')) {
        this.left = initObj.left
      }
      else {
        this.left = [];
      }
      if (initObj.hasOwnProperty('right')) {
        this.right = initObj.right
      }
      else {
        this.right = [];
      }
      if (initObj.hasOwnProperty('goal')) {
        this.goal = initObj.goal
      }
      else {
        this.goal = '';
      }
      if (initObj.hasOwnProperty('name')) {
        this.name = initObj.name
      }
      else {
        this.name = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type AgvLine
    // Serialize message field [start]
    bufferOffset = _serializer.string(obj.start, buffer, bufferOffset);
    // Serialize message field [leftd]
    bufferOffset = _serializer.float32(obj.leftd, buffer, bufferOffset);
    // Serialize message field [rightd]
    bufferOffset = _serializer.float32(obj.rightd, buffer, bufferOffset);
    // Serialize message field [left]
    bufferOffset = _arraySerializer.string(obj.left, buffer, bufferOffset, null);
    // Serialize message field [right]
    bufferOffset = _arraySerializer.string(obj.right, buffer, bufferOffset, null);
    // Serialize message field [goal]
    bufferOffset = _serializer.string(obj.goal, buffer, bufferOffset);
    // Serialize message field [name]
    bufferOffset = _serializer.string(obj.name, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type AgvLine
    let len;
    let data = new AgvLine(null);
    // Deserialize message field [start]
    data.start = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [leftd]
    data.leftd = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [rightd]
    data.rightd = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [left]
    data.left = _arrayDeserializer.string(buffer, bufferOffset, null)
    // Deserialize message field [right]
    data.right = _arrayDeserializer.string(buffer, bufferOffset, null)
    // Deserialize message field [goal]
    data.goal = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [name]
    data.name = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.start);
    object.left.forEach((val) => {
      length += 4 + _getByteLength(val);
    });
    object.right.forEach((val) => {
      length += 4 + _getByteLength(val);
    });
    length += _getByteLength(object.goal);
    length += _getByteLength(object.name);
    return length + 28;
  }

  static datatype() {
    // Returns string type for a message object
    return 'yoyo_msgs/AgvLine';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '469b6b81814deb3c0656bd618be737d6';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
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
    const resolved = new AgvLine(null);
    if (msg.start !== undefined) {
      resolved.start = msg.start;
    }
    else {
      resolved.start = ''
    }

    if (msg.leftd !== undefined) {
      resolved.leftd = msg.leftd;
    }
    else {
      resolved.leftd = 0.0
    }

    if (msg.rightd !== undefined) {
      resolved.rightd = msg.rightd;
    }
    else {
      resolved.rightd = 0.0
    }

    if (msg.left !== undefined) {
      resolved.left = msg.left;
    }
    else {
      resolved.left = []
    }

    if (msg.right !== undefined) {
      resolved.right = msg.right;
    }
    else {
      resolved.right = []
    }

    if (msg.goal !== undefined) {
      resolved.goal = msg.goal;
    }
    else {
      resolved.goal = ''
    }

    if (msg.name !== undefined) {
      resolved.name = msg.name;
    }
    else {
      resolved.name = ''
    }

    return resolved;
    }
};

module.exports = AgvLine;
