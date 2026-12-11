// Auto-generated. Do not edit!

// (in-package ltme_node.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------


//-----------------------------------------------------------

class GetNetworkConfigRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
    }
    else {
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type GetNetworkConfigRequest
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type GetNetworkConfigRequest
    let len;
    let data = new GetNetworkConfigRequest(null);
    return data;
  }

  static getMessageSize(object) {
    return 0;
  }

  static datatype() {
    // Returns string type for a service object
    return 'ltme_node/GetNetworkConfigRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'd41d8cd98f00b204e9800998ecf8427e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new GetNetworkConfigRequest(null);
    return resolved;
    }
};

class GetNetworkConfigResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.ip_address = null;
      this.subnet_mask = null;
    }
    else {
      if (initObj.hasOwnProperty('ip_address')) {
        this.ip_address = initObj.ip_address
      }
      else {
        this.ip_address = '';
      }
      if (initObj.hasOwnProperty('subnet_mask')) {
        this.subnet_mask = initObj.subnet_mask
      }
      else {
        this.subnet_mask = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type GetNetworkConfigResponse
    // Serialize message field [ip_address]
    bufferOffset = _serializer.string(obj.ip_address, buffer, bufferOffset);
    // Serialize message field [subnet_mask]
    bufferOffset = _serializer.string(obj.subnet_mask, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type GetNetworkConfigResponse
    let len;
    let data = new GetNetworkConfigResponse(null);
    // Deserialize message field [ip_address]
    data.ip_address = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [subnet_mask]
    data.subnet_mask = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.ip_address);
    length += _getByteLength(object.subnet_mask);
    return length + 8;
  }

  static datatype() {
    // Returns string type for a service object
    return 'ltme_node/GetNetworkConfigResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '63633eab7b97195a975c0b23c038b3b2';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string ip_address
    string subnet_mask
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new GetNetworkConfigResponse(null);
    if (msg.ip_address !== undefined) {
      resolved.ip_address = msg.ip_address;
    }
    else {
      resolved.ip_address = ''
    }

    if (msg.subnet_mask !== undefined) {
      resolved.subnet_mask = msg.subnet_mask;
    }
    else {
      resolved.subnet_mask = ''
    }

    return resolved;
    }
};

module.exports = {
  Request: GetNetworkConfigRequest,
  Response: GetNetworkConfigResponse,
  md5sum() { return '63633eab7b97195a975c0b23c038b3b2'; },
  datatype() { return 'ltme_node/GetNetworkConfig'; }
};
