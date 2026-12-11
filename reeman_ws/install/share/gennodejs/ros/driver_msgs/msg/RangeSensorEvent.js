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

class RangeSensorEvent {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.ultrasound1 = null;
      this.ultrasound2 = null;
      this.ultrasound3 = null;
    }
    else {
      if (initObj.hasOwnProperty('ultrasound1')) {
        this.ultrasound1 = initObj.ultrasound1
      }
      else {
        this.ultrasound1 = 0;
      }
      if (initObj.hasOwnProperty('ultrasound2')) {
        this.ultrasound2 = initObj.ultrasound2
      }
      else {
        this.ultrasound2 = 0;
      }
      if (initObj.hasOwnProperty('ultrasound3')) {
        this.ultrasound3 = initObj.ultrasound3
      }
      else {
        this.ultrasound3 = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type RangeSensorEvent
    // Serialize message field [ultrasound1]
    bufferOffset = _serializer.uint8(obj.ultrasound1, buffer, bufferOffset);
    // Serialize message field [ultrasound2]
    bufferOffset = _serializer.uint8(obj.ultrasound2, buffer, bufferOffset);
    // Serialize message field [ultrasound3]
    bufferOffset = _serializer.uint8(obj.ultrasound3, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type RangeSensorEvent
    let len;
    let data = new RangeSensorEvent(null);
    // Deserialize message field [ultrasound1]
    data.ultrasound1 = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [ultrasound2]
    data.ultrasound2 = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [ultrasound3]
    data.ultrasound3 = _deserializer.uint8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 3;
  }

  static datatype() {
    // Returns string type for a message object
    return 'driver_msgs/RangeSensorEvent';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'b1757666c4dbd70f12392c740c1501cc';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    uint8 ultrasound1
    uint8 ultrasound2
    uint8 ultrasound3
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new RangeSensorEvent(null);
    if (msg.ultrasound1 !== undefined) {
      resolved.ultrasound1 = msg.ultrasound1;
    }
    else {
      resolved.ultrasound1 = 0
    }

    if (msg.ultrasound2 !== undefined) {
      resolved.ultrasound2 = msg.ultrasound2;
    }
    else {
      resolved.ultrasound2 = 0
    }

    if (msg.ultrasound3 !== undefined) {
      resolved.ultrasound3 = msg.ultrasound3;
    }
    else {
      resolved.ultrasound3 = 0
    }

    return resolved;
    }
};

module.exports = RangeSensorEvent;
