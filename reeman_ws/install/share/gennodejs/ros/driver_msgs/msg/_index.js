
"use strict";

let MotorPower = require('./MotorPower.js');
let ScanAngle = require('./ScanAngle.js');
let ExternalPower = require('./ExternalPower.js');
let KeyboardInput = require('./KeyboardInput.js');
let DockInfraRed = require('./DockInfraRed.js');
let RobotStateEvent = require('./RobotStateEvent.js');
let VersionInfo = require('./VersionInfo.js');
let CurrentInfo = require('./CurrentInfo.js');
let BatteryInfo = require('./BatteryInfo.js');
let DigitalOutput = require('./DigitalOutput.js');
let ButtonEvent = require('./ButtonEvent.js');
let WheelDropEvent = require('./WheelDropEvent.js');
let QrNav = require('./QrNav.js');
let SensorState = require('./SensorState.js');
let BumperEvent = require('./BumperEvent.js');
let WheelStatus = require('./WheelStatus.js');
let CommandNav = require('./CommandNav.js');
let ControllerInfo = require('./ControllerInfo.js');
let DigitalInputEvent = require('./DigitalInputEvent.js');
let Led = require('./Led.js');
let PowerSystemEvent = require('./PowerSystemEvent.js');
let CliffEvent = require('./CliffEvent.js');
let Sound = require('./Sound.js');
let odomImuPose = require('./odomImuPose.js');
let RangeSensorEvent = require('./RangeSensorEvent.js');
let AutoDockingFeedback = require('./AutoDockingFeedback.js');
let AutoDockingActionFeedback = require('./AutoDockingActionFeedback.js');
let AutoDockingActionResult = require('./AutoDockingActionResult.js');
let AutoDockingAction = require('./AutoDockingAction.js');
let AutoDockingGoal = require('./AutoDockingGoal.js');
let AutoDockingActionGoal = require('./AutoDockingActionGoal.js');
let AutoDockingResult = require('./AutoDockingResult.js');

module.exports = {
  MotorPower: MotorPower,
  ScanAngle: ScanAngle,
  ExternalPower: ExternalPower,
  KeyboardInput: KeyboardInput,
  DockInfraRed: DockInfraRed,
  RobotStateEvent: RobotStateEvent,
  VersionInfo: VersionInfo,
  CurrentInfo: CurrentInfo,
  BatteryInfo: BatteryInfo,
  DigitalOutput: DigitalOutput,
  ButtonEvent: ButtonEvent,
  WheelDropEvent: WheelDropEvent,
  QrNav: QrNav,
  SensorState: SensorState,
  BumperEvent: BumperEvent,
  WheelStatus: WheelStatus,
  CommandNav: CommandNav,
  ControllerInfo: ControllerInfo,
  DigitalInputEvent: DigitalInputEvent,
  Led: Led,
  PowerSystemEvent: PowerSystemEvent,
  CliffEvent: CliffEvent,
  Sound: Sound,
  odomImuPose: odomImuPose,
  RangeSensorEvent: RangeSensorEvent,
  AutoDockingFeedback: AutoDockingFeedback,
  AutoDockingActionFeedback: AutoDockingActionFeedback,
  AutoDockingActionResult: AutoDockingActionResult,
  AutoDockingAction: AutoDockingAction,
  AutoDockingGoal: AutoDockingGoal,
  AutoDockingActionGoal: AutoDockingActionGoal,
  AutoDockingResult: AutoDockingResult,
};
