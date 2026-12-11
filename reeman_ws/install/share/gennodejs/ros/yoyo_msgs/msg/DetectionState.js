// Auto-generated. Do not edit!

// (in-package yoyo_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class DetectionState {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.heading = null;
      this.heading_left = null;
      this.heading_right = null;
      this.left = null;
      this.right = null;
      this.heading_range = null;
      this.heading_left_range = null;
      this.heading_right_range = null;
      this.left_range = null;
      this.right_range = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('heading')) {
        this.heading = initObj.heading
      }
      else {
        this.heading = 0;
      }
      if (initObj.hasOwnProperty('heading_left')) {
        this.heading_left = initObj.heading_left
      }
      else {
        this.heading_left = 0;
      }
      if (initObj.hasOwnProperty('heading_right')) {
        this.heading_right = initObj.heading_right
      }
      else {
        this.heading_right = 0;
      }
      if (initObj.hasOwnProperty('left')) {
        this.left = initObj.left
      }
      else {
        this.left = 0;
      }
      if (initObj.hasOwnProperty('right')) {
        this.right = initObj.right
      }
      else {
        this.right = 0;
      }
      if (initObj.hasOwnProperty('heading_range')) {
        this.heading_range = initObj.heading_range
      }
      else {
        this.heading_range = 0.0;
      }
      if (initObj.hasOwnProperty('heading_left_range')) {
        this.heading_left_range = initObj.heading_left_range
      }
      else {
        this.heading_left_range = 0.0;
      }
      if (initObj.hasOwnProperty('heading_right_range')) {
        this.heading_right_range = initObj.heading_right_range
      }
      else {
        this.heading_right_range = 0.0;
      }
      if (initObj.hasOwnProperty('left_range')) {
        this.left_range = initObj.left_range
      }
      else {
        this.left_range = 0.0;
      }
      if (initObj.hasOwnProperty('right_range')) {
        this.right_range = initObj.right_range
      }
      else {
        this.right_range = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type DetectionState
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [heading]
    bufferOffset = _serializer.uint8(obj.heading, buffer, bufferOffset);
    // Serialize message field [heading_left]
    bufferOffset = _serializer.uint8(obj.heading_left, buffer, bufferOffset);
    // Serialize message field [heading_right]
    bufferOffset = _serializer.uint8(obj.heading_right, buffer, bufferOffset);
    // Serialize message field [left]
    bufferOffset = _serializer.uint8(obj.left, buffer, bufferOffset);
    // Serialize message field [right]
    bufferOffset = _serializer.uint8(obj.right, buffer, bufferOffset);
    // Serialize message field [heading_range]
    bufferOffset = _serializer.float32(obj.heading_range, buffer, bufferOffset);
    // Serialize message field [heading_left_range]
    bufferOffset = _serializer.float32(obj.heading_left_range, buffer, bufferOffset);
    // Serialize message field [heading_right_range]
    bufferOffset = _serializer.float32(obj.heading_right_range, buffer, bufferOffset);
    // Serialize message field [left_range]
    bufferOffset = _serializer.float32(obj.left_range, buffer, bufferOffset);
    // Serialize message field [right_range]
    bufferOffset = _serializer.float32(obj.right_range, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type DetectionState
    let len;
    let data = new DetectionState(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [heading]
    data.heading = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [heading_left]
    data.heading_left = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [heading_right]
    data.heading_right = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [left]
    data.left = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [right]
    data.right = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [heading_range]
    data.heading_range = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [heading_left_range]
    data.heading_left_range = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [heading_right_range]
    data.heading_right_range = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [left_range]
    data.left_range = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [right_range]
    data.right_range = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    return length + 25;
  }

  static datatype() {
    // Returns string type for a message object
    return 'yoyo_msgs/DetectionState';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '5e6396829fd0b0f0fb5d54f399343fd9';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # 前方传感器信息
    # 接触到障碍物
    uint8 COLLIDED = 0
    # 靠近障碍物
    uint8 NEAR_OBSTACLE = 1
    uint8 NO_OBSTACLE = 2
    
    # 侧方传感器信息
    uint8 ALONG_WALL = 0
    uint8 AWAY_FROM_WALL = 1
    uint8 NO_WALL = 2
    
    Header header
    uint8 heading
    uint8 heading_left
    uint8 heading_right
    uint8 left
    uint8 right
    
    float32 heading_range
    float32 heading_left_range
    float32 heading_right_range
    float32 left_range
    float32 right_range
    ================================================================================
    MSG: std_msgs/Header
    # Standard metadata for higher-level stamped data types.
    # This is generally used to communicate timestamped data 
    # in a particular coordinate frame.
    # 
    # sequence ID: consecutively increasing ID 
    uint32 seq
    #Two-integer timestamp that is expressed as:
    # * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')
    # * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')
    # time-handling sugar is provided by the client library
    time stamp
    #Frame this data is associated with
    string frame_id
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new DetectionState(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.heading !== undefined) {
      resolved.heading = msg.heading;
    }
    else {
      resolved.heading = 0
    }

    if (msg.heading_left !== undefined) {
      resolved.heading_left = msg.heading_left;
    }
    else {
      resolved.heading_left = 0
    }

    if (msg.heading_right !== undefined) {
      resolved.heading_right = msg.heading_right;
    }
    else {
      resolved.heading_right = 0
    }

    if (msg.left !== undefined) {
      resolved.left = msg.left;
    }
    else {
      resolved.left = 0
    }

    if (msg.right !== undefined) {
      resolved.right = msg.right;
    }
    else {
      resolved.right = 0
    }

    if (msg.heading_range !== undefined) {
      resolved.heading_range = msg.heading_range;
    }
    else {
      resolved.heading_range = 0.0
    }

    if (msg.heading_left_range !== undefined) {
      resolved.heading_left_range = msg.heading_left_range;
    }
    else {
      resolved.heading_left_range = 0.0
    }

    if (msg.heading_right_range !== undefined) {
      resolved.heading_right_range = msg.heading_right_range;
    }
    else {
      resolved.heading_right_range = 0.0
    }

    if (msg.left_range !== undefined) {
      resolved.left_range = msg.left_range;
    }
    else {
      resolved.left_range = 0.0
    }

    if (msg.right_range !== undefined) {
      resolved.right_range = msg.right_range;
    }
    else {
      resolved.right_range = 0.0
    }

    return resolved;
    }
};

// Constants for message
DetectionState.Constants = {
  COLLIDED: 0,
  NEAR_OBSTACLE: 1,
  NO_OBSTACLE: 2,
  ALONG_WALL: 0,
  AWAY_FROM_WALL: 1,
  NO_WALL: 2,
}

module.exports = DetectionState;
