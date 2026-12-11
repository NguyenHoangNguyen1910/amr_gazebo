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

class BatteryInfo {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.manufacturer = null;
      this.nominal_voltage = null;
      this.temperature = null;
      this.cycle_times = null;
      this.rated_capacity = null;
      this.full_capacity = null;
      this.capacity = null;
      this.battery_health = null;
    }
    else {
      if (initObj.hasOwnProperty('manufacturer')) {
        this.manufacturer = initObj.manufacturer
      }
      else {
        this.manufacturer = '';
      }
      if (initObj.hasOwnProperty('nominal_voltage')) {
        this.nominal_voltage = initObj.nominal_voltage
      }
      else {
        this.nominal_voltage = 0;
      }
      if (initObj.hasOwnProperty('temperature')) {
        this.temperature = initObj.temperature
      }
      else {
        this.temperature = 0;
      }
      if (initObj.hasOwnProperty('cycle_times')) {
        this.cycle_times = initObj.cycle_times
      }
      else {
        this.cycle_times = 0;
      }
      if (initObj.hasOwnProperty('rated_capacity')) {
        this.rated_capacity = initObj.rated_capacity
      }
      else {
        this.rated_capacity = 0;
      }
      if (initObj.hasOwnProperty('full_capacity')) {
        this.full_capacity = initObj.full_capacity
      }
      else {
        this.full_capacity = 0;
      }
      if (initObj.hasOwnProperty('capacity')) {
        this.capacity = initObj.capacity
      }
      else {
        this.capacity = 0;
      }
      if (initObj.hasOwnProperty('battery_health')) {
        this.battery_health = initObj.battery_health
      }
      else {
        this.battery_health = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type BatteryInfo
    // Serialize message field [manufacturer]
    bufferOffset = _serializer.string(obj.manufacturer, buffer, bufferOffset);
    // Serialize message field [nominal_voltage]
    bufferOffset = _serializer.uint16(obj.nominal_voltage, buffer, bufferOffset);
    // Serialize message field [temperature]
    bufferOffset = _serializer.int16(obj.temperature, buffer, bufferOffset);
    // Serialize message field [cycle_times]
    bufferOffset = _serializer.uint16(obj.cycle_times, buffer, bufferOffset);
    // Serialize message field [rated_capacity]
    bufferOffset = _serializer.uint16(obj.rated_capacity, buffer, bufferOffset);
    // Serialize message field [full_capacity]
    bufferOffset = _serializer.uint16(obj.full_capacity, buffer, bufferOffset);
    // Serialize message field [capacity]
    bufferOffset = _serializer.uint16(obj.capacity, buffer, bufferOffset);
    // Serialize message field [battery_health]
    bufferOffset = _serializer.uint8(obj.battery_health, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type BatteryInfo
    let len;
    let data = new BatteryInfo(null);
    // Deserialize message field [manufacturer]
    data.manufacturer = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [nominal_voltage]
    data.nominal_voltage = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [temperature]
    data.temperature = _deserializer.int16(buffer, bufferOffset);
    // Deserialize message field [cycle_times]
    data.cycle_times = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [rated_capacity]
    data.rated_capacity = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [full_capacity]
    data.full_capacity = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [capacity]
    data.capacity = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [battery_health]
    data.battery_health = _deserializer.uint8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.manufacturer);
    return length + 17;
  }

  static datatype() {
    // Returns string type for a message object
    return 'driver_msgs/BatteryInfo';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '694394c81cb07480f2a1a1db1d6678b5';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string manufacturer
    uint16 nominal_voltage
    int16 temperature
    uint16 cycle_times
    uint16 rated_capacity
    uint16 full_capacity
    uint16 capacity
    uint8 battery_health
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new BatteryInfo(null);
    if (msg.manufacturer !== undefined) {
      resolved.manufacturer = msg.manufacturer;
    }
    else {
      resolved.manufacturer = ''
    }

    if (msg.nominal_voltage !== undefined) {
      resolved.nominal_voltage = msg.nominal_voltage;
    }
    else {
      resolved.nominal_voltage = 0
    }

    if (msg.temperature !== undefined) {
      resolved.temperature = msg.temperature;
    }
    else {
      resolved.temperature = 0
    }

    if (msg.cycle_times !== undefined) {
      resolved.cycle_times = msg.cycle_times;
    }
    else {
      resolved.cycle_times = 0
    }

    if (msg.rated_capacity !== undefined) {
      resolved.rated_capacity = msg.rated_capacity;
    }
    else {
      resolved.rated_capacity = 0
    }

    if (msg.full_capacity !== undefined) {
      resolved.full_capacity = msg.full_capacity;
    }
    else {
      resolved.full_capacity = 0
    }

    if (msg.capacity !== undefined) {
      resolved.capacity = msg.capacity;
    }
    else {
      resolved.capacity = 0
    }

    if (msg.battery_health !== undefined) {
      resolved.battery_health = msg.battery_health;
    }
    else {
      resolved.battery_health = 0
    }

    return resolved;
    }
};

module.exports = BatteryInfo;
