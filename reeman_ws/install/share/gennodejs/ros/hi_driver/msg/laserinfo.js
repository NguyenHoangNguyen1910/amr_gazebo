// Auto-generated. Do not edit!

// (in-package hi_driver.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class laserinfo {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.laserstate = null;
      this.area1 = null;
      this.area2 = null;
      this.area3 = null;
      this.channel = null;
      this.devicecode = null;
      this.deviceversion = null;
      this.devicesn = null;
    }
    else {
      if (initObj.hasOwnProperty('laserstate')) {
        this.laserstate = initObj.laserstate
      }
      else {
        this.laserstate = 0;
      }
      if (initObj.hasOwnProperty('area1')) {
        this.area1 = initObj.area1
      }
      else {
        this.area1 = 0;
      }
      if (initObj.hasOwnProperty('area2')) {
        this.area2 = initObj.area2
      }
      else {
        this.area2 = 0;
      }
      if (initObj.hasOwnProperty('area3')) {
        this.area3 = initObj.area3
      }
      else {
        this.area3 = 0;
      }
      if (initObj.hasOwnProperty('channel')) {
        this.channel = initObj.channel
      }
      else {
        this.channel = 0;
      }
      if (initObj.hasOwnProperty('devicecode')) {
        this.devicecode = initObj.devicecode
      }
      else {
        this.devicecode = 0;
      }
      if (initObj.hasOwnProperty('deviceversion')) {
        this.deviceversion = initObj.deviceversion
      }
      else {
        this.deviceversion = 0;
      }
      if (initObj.hasOwnProperty('devicesn')) {
        this.devicesn = initObj.devicesn
      }
      else {
        this.devicesn = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type laserinfo
    // Serialize message field [laserstate]
    bufferOffset = _serializer.uint32(obj.laserstate, buffer, bufferOffset);
    // Serialize message field [area1]
    bufferOffset = _serializer.uint8(obj.area1, buffer, bufferOffset);
    // Serialize message field [area2]
    bufferOffset = _serializer.uint8(obj.area2, buffer, bufferOffset);
    // Serialize message field [area3]
    bufferOffset = _serializer.uint8(obj.area3, buffer, bufferOffset);
    // Serialize message field [channel]
    bufferOffset = _serializer.uint32(obj.channel, buffer, bufferOffset);
    // Serialize message field [devicecode]
    bufferOffset = _serializer.uint16(obj.devicecode, buffer, bufferOffset);
    // Serialize message field [deviceversion]
    bufferOffset = _serializer.uint16(obj.deviceversion, buffer, bufferOffset);
    // Serialize message field [devicesn]
    bufferOffset = _serializer.uint16(obj.devicesn, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type laserinfo
    let len;
    let data = new laserinfo(null);
    // Deserialize message field [laserstate]
    data.laserstate = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [area1]
    data.area1 = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [area2]
    data.area2 = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [area3]
    data.area3 = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [channel]
    data.channel = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [devicecode]
    data.devicecode = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [deviceversion]
    data.deviceversion = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [devicesn]
    data.devicesn = _deserializer.uint16(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 17;
  }

  static datatype() {
    // Returns string type for a message object
    return 'hi_driver/laserinfo';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '9cfe7f2776e9b856b424d5a495a1edf7';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    uint32 laserstate
    uint8 area1
    uint8 area2
    uint8 area3
    uint32 channel
    uint16 devicecode
    uint16 deviceversion
    uint16 devicesn
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new laserinfo(null);
    if (msg.laserstate !== undefined) {
      resolved.laserstate = msg.laserstate;
    }
    else {
      resolved.laserstate = 0
    }

    if (msg.area1 !== undefined) {
      resolved.area1 = msg.area1;
    }
    else {
      resolved.area1 = 0
    }

    if (msg.area2 !== undefined) {
      resolved.area2 = msg.area2;
    }
    else {
      resolved.area2 = 0
    }

    if (msg.area3 !== undefined) {
      resolved.area3 = msg.area3;
    }
    else {
      resolved.area3 = 0
    }

    if (msg.channel !== undefined) {
      resolved.channel = msg.channel;
    }
    else {
      resolved.channel = 0
    }

    if (msg.devicecode !== undefined) {
      resolved.devicecode = msg.devicecode;
    }
    else {
      resolved.devicecode = 0
    }

    if (msg.deviceversion !== undefined) {
      resolved.deviceversion = msg.deviceversion;
    }
    else {
      resolved.deviceversion = 0
    }

    if (msg.devicesn !== undefined) {
      resolved.devicesn = msg.devicesn;
    }
    else {
      resolved.devicesn = 0
    }

    return resolved;
    }
};

module.exports = laserinfo;
