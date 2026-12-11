// Auto-generated. Do not edit!

// (in-package driver_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class CommandNav {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.logo = null;
      this.front_min = null;
      this.back_min = null;
      this.goal_x = null;
      this.goal_y = null;
      this.goal_theta = null;
      this.x = null;
      this.y = null;
      this.theta = null;
      this.offset_x = null;
      this.offset_y = null;
      this.offset_theta = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('logo')) {
        this.logo = initObj.logo
      }
      else {
        this.logo = 0;
      }
      if (initObj.hasOwnProperty('front_min')) {
        this.front_min = initObj.front_min
      }
      else {
        this.front_min = 0;
      }
      if (initObj.hasOwnProperty('back_min')) {
        this.back_min = initObj.back_min
      }
      else {
        this.back_min = 0;
      }
      if (initObj.hasOwnProperty('goal_x')) {
        this.goal_x = initObj.goal_x
      }
      else {
        this.goal_x = 0;
      }
      if (initObj.hasOwnProperty('goal_y')) {
        this.goal_y = initObj.goal_y
      }
      else {
        this.goal_y = 0;
      }
      if (initObj.hasOwnProperty('goal_theta')) {
        this.goal_theta = initObj.goal_theta
      }
      else {
        this.goal_theta = 0;
      }
      if (initObj.hasOwnProperty('x')) {
        this.x = initObj.x
      }
      else {
        this.x = 0;
      }
      if (initObj.hasOwnProperty('y')) {
        this.y = initObj.y
      }
      else {
        this.y = 0;
      }
      if (initObj.hasOwnProperty('theta')) {
        this.theta = initObj.theta
      }
      else {
        this.theta = 0;
      }
      if (initObj.hasOwnProperty('offset_x')) {
        this.offset_x = initObj.offset_x
      }
      else {
        this.offset_x = 0;
      }
      if (initObj.hasOwnProperty('offset_y')) {
        this.offset_y = initObj.offset_y
      }
      else {
        this.offset_y = 0;
      }
      if (initObj.hasOwnProperty('offset_theta')) {
        this.offset_theta = initObj.offset_theta
      }
      else {
        this.offset_theta = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type CommandNav
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [logo]
    bufferOffset = _serializer.uint8(obj.logo, buffer, bufferOffset);
    // Serialize message field [front_min]
    bufferOffset = _serializer.int16(obj.front_min, buffer, bufferOffset);
    // Serialize message field [back_min]
    bufferOffset = _serializer.int16(obj.back_min, buffer, bufferOffset);
    // Serialize message field [goal_x]
    bufferOffset = _serializer.int32(obj.goal_x, buffer, bufferOffset);
    // Serialize message field [goal_y]
    bufferOffset = _serializer.int32(obj.goal_y, buffer, bufferOffset);
    // Serialize message field [goal_theta]
    bufferOffset = _serializer.int16(obj.goal_theta, buffer, bufferOffset);
    // Serialize message field [x]
    bufferOffset = _serializer.int32(obj.x, buffer, bufferOffset);
    // Serialize message field [y]
    bufferOffset = _serializer.int32(obj.y, buffer, bufferOffset);
    // Serialize message field [theta]
    bufferOffset = _serializer.int16(obj.theta, buffer, bufferOffset);
    // Serialize message field [offset_x]
    bufferOffset = _serializer.int32(obj.offset_x, buffer, bufferOffset);
    // Serialize message field [offset_y]
    bufferOffset = _serializer.int32(obj.offset_y, buffer, bufferOffset);
    // Serialize message field [offset_theta]
    bufferOffset = _serializer.int16(obj.offset_theta, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type CommandNav
    let len;
    let data = new CommandNav(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [logo]
    data.logo = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [front_min]
    data.front_min = _deserializer.int16(buffer, bufferOffset);
    // Deserialize message field [back_min]
    data.back_min = _deserializer.int16(buffer, bufferOffset);
    // Deserialize message field [goal_x]
    data.goal_x = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [goal_y]
    data.goal_y = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [goal_theta]
    data.goal_theta = _deserializer.int16(buffer, bufferOffset);
    // Deserialize message field [x]
    data.x = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [y]
    data.y = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [theta]
    data.theta = _deserializer.int16(buffer, bufferOffset);
    // Deserialize message field [offset_x]
    data.offset_x = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [offset_y]
    data.offset_y = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [offset_theta]
    data.offset_theta = _deserializer.int16(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    return length + 35;
  }

  static datatype() {
    // Returns string type for a message object
    return 'driver_msgs/CommandNav';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'a09594f8f0ea37c85b53b9fbbe78ff8e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    Header header
    uint8 logo
    int16 front_min
    int16 back_min
    int32 goal_x
    int32 goal_y
    int16 goal_theta
    int32 x
    int32 y
    int16 theta
    int32 offset_x
    int32 offset_y
    int16 offset_theta
    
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
    const resolved = new CommandNav(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.logo !== undefined) {
      resolved.logo = msg.logo;
    }
    else {
      resolved.logo = 0
    }

    if (msg.front_min !== undefined) {
      resolved.front_min = msg.front_min;
    }
    else {
      resolved.front_min = 0
    }

    if (msg.back_min !== undefined) {
      resolved.back_min = msg.back_min;
    }
    else {
      resolved.back_min = 0
    }

    if (msg.goal_x !== undefined) {
      resolved.goal_x = msg.goal_x;
    }
    else {
      resolved.goal_x = 0
    }

    if (msg.goal_y !== undefined) {
      resolved.goal_y = msg.goal_y;
    }
    else {
      resolved.goal_y = 0
    }

    if (msg.goal_theta !== undefined) {
      resolved.goal_theta = msg.goal_theta;
    }
    else {
      resolved.goal_theta = 0
    }

    if (msg.x !== undefined) {
      resolved.x = msg.x;
    }
    else {
      resolved.x = 0
    }

    if (msg.y !== undefined) {
      resolved.y = msg.y;
    }
    else {
      resolved.y = 0
    }

    if (msg.theta !== undefined) {
      resolved.theta = msg.theta;
    }
    else {
      resolved.theta = 0
    }

    if (msg.offset_x !== undefined) {
      resolved.offset_x = msg.offset_x;
    }
    else {
      resolved.offset_x = 0
    }

    if (msg.offset_y !== undefined) {
      resolved.offset_y = msg.offset_y;
    }
    else {
      resolved.offset_y = 0
    }

    if (msg.offset_theta !== undefined) {
      resolved.offset_theta = msg.offset_theta;
    }
    else {
      resolved.offset_theta = 0
    }

    return resolved;
    }
};

module.exports = CommandNav;
