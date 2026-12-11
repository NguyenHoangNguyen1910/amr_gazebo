/**
 * @file include/kobuki_driver/event_manager.hpp
 *
 * @brief The event manager - sigslot interface.
 *
 * License: BSD
 *   https://raw.github.com/yujinrobot/kobuki_core/hydro-devel/kobuki_driver/LICENSE
 **/
/*****************************************************************************
** Ifdefs
*****************************************************************************/

#ifndef KOBUKI_BUTTON_EVENT_HPP_
#define KOBUKI_BUTTON_EVENT_HPP_

/*****************************************************************************
** Includes
*****************************************************************************/

#include <stdint.h>
#include <vector>
#include <ecl/sigslots.hpp>

#include "packets/core_sensors.hpp"
#include "packets/power_off.hpp"
#include "packets/follow.hpp"
#include "packets/laser_command.hpp"
#include "packets/get_pose.hpp"
#include "packets/battery_info.hpp"
#include "packets/current.hpp"
#include "packets/wheel_status.hpp"
#include "packets/wheel_data.hpp"
#include "packets/range_sensor.hpp"
#include "macros.hpp"

/*****************************************************************************
** Namespaces
*****************************************************************************/

namespace kobuki {

/*****************************************************************************
** Event Structures
*****************************************************************************/

struct ButtonEvent {
  enum State {
    Released,
    Pressed
  } state;
  enum Button {
    Button0,
    Button1,
    Button2
  } button;
};

struct BumperEvent {
  enum State {
    Released,
    Pressed
  } state;
  enum Bumper {
    Left,
    Center,
    Right,
    Back,
    None
  } bumper;
};

struct CliffEvent {
  enum State {
    Floor,
    Cliff
  } state;
  enum Sensor {
    PointCloud,
  } sensor;
  uint16_t bottom;
};

struct BatteryInfoEvent {
  std::string manufacturer; // 制造商
  int nominal_voltage; // 标称电压
  int temperature; // 当前温度
  int cycle_times; // 循环次数
  int rated_capacity; // 额定容量
  int full_capacity; // 充满时的容量
  int capacity; // 当前容量
  int battery_health; // 电池健康程度
};

struct PowerEvent {
  int event;
  int battery_percent;
};

struct InputEvent {
  bool values[4]; /**< Digital on or off for pins 0-3 respectively. **/
};

struct RobotEvent {
  enum State {
    Offline,
    Online,
    Unknown  // at startup
  } state;
};

struct UpgradeEvent {
  std::string result;
};

struct PowerOffEvent {
  int power;
};

struct FollowEvent {
  int value;
};

struct LaserCommandEvent {
  int power;
};

struct GetPoseEvent {
  int power;
};

struct RangeSensorEvent {
  int ultrasound1;
  int ultrasound2;
  int ultrasound3;
};

struct CurrentInfoEvent {
  int voltage; // 当前电压
  int current; // 当前电池电流
  int adapter_current; // 适配器电流
  int warning; // 电池警告状态
  int online; // 0 在线、1 离线
};

struct WheelStatusEvent {
  int status;
  int current_l;
  int current_r;
  int temp_l;
  int temp_r;
  int drive_temp_l;
  int drive_temp_r;
  int error_l;
  int error_r;
  std::string model;
  std::string version;
};

/*****************************************************************************
** Interfaces
*****************************************************************************/

class kobuki_PUBLIC EventManager {
public:
  EventManager() {
    last_state.buttons    = -1;
    last_state.bumper     = -1;
    last_state.cliff      = -1;
    last_state.wheel_drop = -1;
    last_state.charger    = -1;
    last_state.battery    = -1;
    last_digital_input    = -1;
    last_robot_state      = RobotEvent::Unknown;
  }

  void init(const std::string &sigslots_namespace);
  void update(const CoreSensors::Data &new_state);
  void update(const uint16_t &digital_input);
  void update(bool is_plugged, bool is_alive);
  void update(const PowerOff::Data &new_data);
  void update(const Follow::Data &new_data);
  void update(const LaserCommand::Data &new_data);
  void update(const GetPose::Data &new_data);
  void update(const BatteryInfo::Data &new_data);
  void update(const Current::Data &new_data);
  void update(const RangeSensor::Data &new_data);
  void update(const WheelStatus::Data &new_data, const WheelData::Data &wheel);

private:
  CoreSensors::Data last_state;
  uint16_t          last_digital_input;
  RobotEvent::State last_robot_state;

  ecl::Signal<const ButtonEvent&> sig_button_event;
  ecl::Signal<const BumperEvent&> sig_bumper_event;
  ecl::Signal<const CliffEvent&>  sig_cliff_event;
  ecl::Signal<const PowerEvent&>  sig_power_event;
  ecl::Signal<const PowerEvent&>  sig_battery_event;
  ecl::Signal<const InputEvent&>  sig_input_event;
  ecl::Signal<const RobotEvent&>  sig_robot_event;

  ecl::Signal<const PowerOffEvent&> sig_power_off_event;
  ecl::Signal<const FollowEvent&> sig_follow_event;
  ecl::Signal<const LaserCommandEvent&> sig_laser_command_event;
  ecl::Signal<const GetPoseEvent&> sig_get_pose_event;
  ecl::Signal<const RangeSensorEvent&> sig_range_sensor_event;
  ecl::Signal<const BatteryInfoEvent&> sig_battery_info_event;
  ecl::Signal<const CurrentInfoEvent&> sig_current_info_event;
  ecl::Signal<const WheelStatusEvent&> sig_wheel_status_event;
};


} // namespace kobuki

#endif /* KOBUKI_BUTTON_EVENT_HPP_ */
