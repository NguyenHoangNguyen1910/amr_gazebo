
"use strict";

let GetString = require('./GetString.js')
let GetDouble = require('./GetDouble.js')
let GetInt32 = require('./GetInt32.js')
let GetDeviceInfo = require('./GetDeviceInfo.js')
let GetBool = require('./GetBool.js')
let GetCameraInfo = require('./GetCameraInfo.js')
let SetString = require('./SetString.js')
let SetInt32 = require('./SetInt32.js')
let GetCameraParams = require('./GetCameraParams.js')

module.exports = {
  GetString: GetString,
  GetDouble: GetDouble,
  GetInt32: GetInt32,
  GetDeviceInfo: GetDeviceInfo,
  GetBool: GetBool,
  GetCameraInfo: GetCameraInfo,
  SetString: SetString,
  SetInt32: SetInt32,
  GetCameraParams: GetCameraParams,
};
