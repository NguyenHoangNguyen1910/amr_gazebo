
"use strict";

let SetNetworkConfig = require('./SetNetworkConfig.js')
let GetNetworkConfig = require('./GetNetworkConfig.js')
let QuerySerial = require('./QuerySerial.js')
let QueryModel = require('./QueryModel.js')
let QueryHardwareVersion = require('./QueryHardwareVersion.js')
let QueryFirmwareVersion = require('./QueryFirmwareVersion.js')

module.exports = {
  SetNetworkConfig: SetNetworkConfig,
  GetNetworkConfig: GetNetworkConfig,
  QuerySerial: QuerySerial,
  QueryModel: QueryModel,
  QueryHardwareVersion: QueryHardwareVersion,
  QueryFirmwareVersion: QueryFirmwareVersion,
};
