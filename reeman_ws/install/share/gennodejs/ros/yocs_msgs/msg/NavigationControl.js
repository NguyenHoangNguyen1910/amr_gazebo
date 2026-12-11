// Auto-generated. Do not edit!

// (in-package yocs_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class NavigationControl {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.control = null;
      this.mode = null;
      this.x = null;
      this.y = null;
      this.z = null;
      this.goal_name = null;
      this.set_points = null;
    }
    else {
      if (initObj.hasOwnProperty('control')) {
        this.control = initObj.control
      }
      else {
        this.control = 0;
      }
      if (initObj.hasOwnProperty('mode')) {
        this.mode = initObj.mode
      }
      else {
        this.mode = 0;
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
      if (initObj.hasOwnProperty('z')) {
        this.z = initObj.z
      }
      else {
        this.z = 0.0;
      }
      if (initObj.hasOwnProperty('goal_name')) {
        this.goal_name = initObj.goal_name
      }
      else {
        this.goal_name = '';
      }
      if (initObj.hasOwnProperty('set_points')) {
        this.set_points = initObj.set_points
      }
      else {
        this.set_points = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type NavigationControl
    // Serialize message field [control]
    bufferOffset = _serializer.int8(obj.control, buffer, bufferOffset);
    // Serialize message field [mode]
    bufferOffset = _serializer.int8(obj.mode, buffer, bufferOffset);
    // Serialize message field [x]
    bufferOffset = _serializer.float32(obj.x, buffer, bufferOffset);
    // Serialize message field [y]
    bufferOffset = _serializer.float32(obj.y, buffer, bufferOffset);
    // Serialize message field [z]
    bufferOffset = _serializer.float32(obj.z, buffer, bufferOffset);
    // Serialize message field [goal_name]
    bufferOffset = _serializer.string(obj.goal_name, buffer, bufferOffset);
    // Serialize message field [set_points]
    bufferOffset = _serializer.string(obj.set_points, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type NavigationControl
    let len;
    let data = new NavigationControl(null);
    // Deserialize message field [control]
    data.control = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [mode]
    data.mode = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [x]
    data.x = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [y]
    data.y = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [z]
    data.z = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [goal_name]
    data.goal_name = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [set_points]
    data.set_points = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.goal_name);
    length += _getByteLength(object.set_points);
    return length + 22;
  }

  static datatype() {
    // Returns string type for a message object
    return 'yocs_msgs/NavigationControl';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '17450c291664bb3e23e2d15e672a568a';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # control the way point/trajectory navigation
    int8 control
    int8 mode
    
    float32 x
    float32 y
    float32 z
    
    int8 STOP  = 0
    int8 START = 1
    int8 PAUSE = 2
    int8 RESUME = 3
    
    int8 POINT = 4
    int8 GOAL = 5
    int8 PATH = 6
    int8 PLAN = 7
    int8 LIST = 8
    
    # name of the way point(s) / trajectory to be execute
    # leave empty, when stopping or pausing
    string goal_name
    string set_points
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new NavigationControl(null);
    if (msg.control !== undefined) {
      resolved.control = msg.control;
    }
    else {
      resolved.control = 0
    }

    if (msg.mode !== undefined) {
      resolved.mode = msg.mode;
    }
    else {
      resolved.mode = 0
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

    if (msg.z !== undefined) {
      resolved.z = msg.z;
    }
    else {
      resolved.z = 0.0
    }

    if (msg.goal_name !== undefined) {
      resolved.goal_name = msg.goal_name;
    }
    else {
      resolved.goal_name = ''
    }

    if (msg.set_points !== undefined) {
      resolved.set_points = msg.set_points;
    }
    else {
      resolved.set_points = ''
    }

    return resolved;
    }
};

// Constants for message
NavigationControl.Constants = {
  STOP: 0,
  START: 1,
  PAUSE: 2,
  RESUME: 3,
  POINT: 4,
  GOAL: 5,
  PATH: 6,
  PLAN: 7,
  LIST: 8,
}

module.exports = NavigationControl;
