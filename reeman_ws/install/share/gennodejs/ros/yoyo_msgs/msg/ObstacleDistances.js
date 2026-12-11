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

class ObstacleDistances {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.obs = null;
      this.obsDouble = null;
    }
    else {
      if (initObj.hasOwnProperty('obs')) {
        this.obs = initObj.obs
      }
      else {
        this.obs = [];
      }
      if (initObj.hasOwnProperty('obsDouble')) {
        this.obsDouble = initObj.obsDouble
      }
      else {
        this.obsDouble = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type ObstacleDistances
    // Serialize message field [obs]
    bufferOffset = _arraySerializer.uint8(obj.obs, buffer, bufferOffset, null);
    // Serialize message field [obsDouble]
    bufferOffset = _arraySerializer.float64(obj.obsDouble, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type ObstacleDistances
    let len;
    let data = new ObstacleDistances(null);
    // Deserialize message field [obs]
    data.obs = _arrayDeserializer.uint8(buffer, bufferOffset, null)
    // Deserialize message field [obsDouble]
    data.obsDouble = _arrayDeserializer.float64(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += object.obs.length;
    length += 8 * object.obsDouble.length;
    return length + 8;
  }

  static datatype() {
    // Returns string type for a message object
    return 'yoyo_msgs/ObstacleDistances';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '489a600fa70f7218e394297e3ec058d2';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # The nearesr obstacles distance array, in every 10 degree distrit, from -90 to 90 degree
    uint8[] obs
    float64[] obsDouble
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new ObstacleDistances(null);
    if (msg.obs !== undefined) {
      resolved.obs = msg.obs;
    }
    else {
      resolved.obs = []
    }

    if (msg.obsDouble !== undefined) {
      resolved.obsDouble = msg.obsDouble;
    }
    else {
      resolved.obsDouble = []
    }

    return resolved;
    }
};

module.exports = ObstacleDistances;
