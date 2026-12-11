/**
 * @file include/kobuki_driver/kobuki.hpp
 *
 * @brief Device driver core interface.
 *
 * License: BSD
 *   https://raw.github.com/yujinrobot/kobuki_core/hydro-devel/kobuki_driver/LICENSE
 **/
/*****************************************************************************
 ** Ifdefs
 *****************************************************************************/

#ifndef KOBUKI_HPP_
#define KOBUKI_HPP_

/*****************************************************************************
 ** Includes
 *****************************************************************************/

#include <string>
#include <iomanip>
#include <atomic>
#include <mutex>
#include <ecl/config.hpp>
#include <ecl/threads.hpp>
#include <ecl/devices.hpp>
#include <ecl/threads/mutex.hpp>
#include <ecl/exceptions/standard_exception.hpp>
#include <ecl/geometry/legacy_pose2d.hpp>
#include "version_info.hpp"
#include "parameters.hpp"
#include "event_manager.hpp"
#include "command.hpp"
#include "modules.hpp"
#include "packets.hpp"
#include "packet_handler/packet_finder.hpp"
#include "macros.hpp"

#include <fstream>
// MD5
#include <openssl/md5.h>
#include <iomanip>
#include <sstream>
#include <boost/iostreams/device/mapped_file.hpp>

/*****************************************************************************
** Extern Templates
*****************************************************************************/

#ifdef ECL_IS_WIN32
  /* Help windows create common instances of sigslots across kobuki dll
   * and end user program (otherwise it creates two separate variables!) */
  EXP_TEMPLATE template class kobuki_PUBLIC ecl::SigSlotsManager<>;
  EXP_TEMPLATE template class kobuki_PUBLIC ecl::SigSlotsManager<const kobuki::VersionInfo&>;
  EXP_TEMPLATE template class kobuki_PUBLIC ecl::SigSlotsManager<const std::string&>;
  EXP_TEMPLATE template class kobuki_PUBLIC ecl::SigSlotsManager<kobuki::Command::Buffer&>;
  EXP_TEMPLATE template class kobuki_PUBLIC ecl::SigSlotsManager<kobuki::PacketFinderBase::BufferType&>;
#endif

/*****************************************************************************
 ** Namespaces
 *****************************************************************************/

namespace kobuki
{

/*****************************************************************************
 ** Definitions
 *****************************************************************************/

union union_sint16
{
  short word;
  unsigned char byte[2];
};

/*****************************************************************************
** Parent Interface
*****************************************************************************/

class PacketFinder : public PacketFinderBase
{
public:
  virtual ~PacketFinder() {}
  bool checkSum();
};

/*****************************************************************************
 ** Interface [Kobuki]
 *****************************************************************************/
/**
 * @brief  The core kobuki driver class.
 *
 * This connects to the outside world via sigslots and get accessors.
 **/
class kobuki_PUBLIC Kobuki
{
public:
  Kobuki();
  ~Kobuki();

  /*********************
   ** Configuration
   **********************/
  void init(Parameters &parameters);
  bool isAlive() const { return is_alive.load(); } /**< Whether the connection to the robot is alive and currently streaming. **/
  bool isShutdown() const { return shutdown_requested.load(); } /**< Whether the worker thread is alive or not. **/
  bool isEnabled() const { return is_enabled.load(); } /**< Whether the motor power is enabled or disabled. **/
  bool enable(); /**< Enable power to the motors. **/
  bool disable(); /**< Disable power to the motors. **/
  bool isAuthorized();
  void shutdown() { shutdown_requested.store(true); } /**< Gently terminate the worker thread. **/

  /*****************
  * iap processing
  * **************/
  std::fstream read_f;
  int SINGLE_PKG = 128;
  std::atomic<bool> is_iap_flag;
  std::string bin_path = "/home/reeman/data/data/base_upgrade.bin";
  bool is_iap() const { return is_iap_flag.load(); }
  void disable_iap();
  void request_iap(std::string bin_p);
  void cancel_iap();
  void send_file_size();
  void start_iap();
  void send_park_file(unsigned int index);
  void check_bin_md5();
  std::string md5FromFile(const std::string& path);

  /******************************************
  ** Packet Processing
  *******************************************/
  void spin();
  void fixPayload(ecl::PushAndPop<unsigned char> & byteStream);

  /******************************************
  ** Getters - Data Protection
  *******************************************/
  void lockDataAccess();
  void unlockDataAccess();

  VersionInfo versionInfo() const { return VersionInfo(hardware.data.fw_version, hardware.data.hw_version,
   hardware.data.ld_version, unique_device_id.data.udid01, 
   unique_device_id.data.udid02, unique_device_id.data.udid03); }

  /******************************************
  ** Getters - Raw Data Api
  *******************************************/
  /* Be sure to lock/unlock the data access (lockDataAccess and unlockDataAccess)
   * around any getXXX calls - see the doxygen notes for lockDataAccess. */
  CoreSensors::Data getCoreSensorData() const { return core_sensors.data; }
  BatteryInfo::Data getBatteryInfoData() const { return battery_info.data; }
  DockIR::Data getDockIRData() const { return dock_ir.data; }
  Current::Data getCurrentInfoData() const { return current.data; }
  PowerOff::Data getPowerOffData() const { return power_off.data; }
  Follow::Data getFollowData() const { return follow.data; }
  LaserCommand::Data getLaserCommandData() const { return laser_command.data; }
  GetPose::Data getPoseData() const { return get_pose.data; }

  /*********************
  ** Feedback
  **********************/
  void getWheelJointStates(double &wheel_left_angle, double &wheel_left_angle_rate,
                           double &wheel_right_angle, double &wheel_right_angle_rate);
  void updateOdometry(double ros_time, ecl::LegacyPose2D<double> &pose_update,
                      ecl::linear_algebra::Vector3d &pose_update_rates);

  /*********************
  ** Soft Commands
  **********************/
  void resetOdometry();

  /*********************
  ** Hard Commands
  **********************/
  void setBaseControl(const double &linear_velocity, const double &angular_velocity);
  void setLed(const enum LedNumber &number, const enum LedColour &colour);
  void setDigitalOutput(const DigitalOutput &digital_output);
  void setExternalPower(const uint8_t &power);
  bool setControllerGain(const unsigned char &type, const unsigned int &p_gain,
                         const unsigned int &i_gain, const unsigned int &d_gain);
  void forceStop(const enum ForceStop &number);
  void setDocking(const enum SetDocking &number);
  void getBatteryInfo();
  void getCurrentInfo(const int current);
  void sendPassAuth();
  void sendToBase(std::vector<unsigned char> seri_cmd);
  void getUUid();
  void sendCommandNav(const int logo_i,const int front_min_i, const int back_min_i, 
                  const int x_i, const int y_i, const int theta_i, 
                  const int goal_x_i, const int goal_y_i,const int goal_theta_i,
                  const int offset_x_i, const int offset_y_i,const int offset_theta_i);
  void sendImuAngle(const int imu_angle_i, const int odom_x_i, const int odom_y_i, const int odom_yaw_i);
  void sendMachinePosition(const int front_min_i, const int back_min_i,  
                  const int x_i, const int y_i, const int theta_i);
  void sendQrNav(const int front_min_i, const int back_min_i,  
                  const int x_i, const int y_i, const int theta_i, 
                  const int ori_i, const int con_i);
  void sendObsDisArray(const std::vector<unsigned char> ucVector);
  void sendStartNav(const int type);

  /*********************
  ** Debugging
  **********************/
  void printSigSlotConnections() const;

private:
  /*********************
  ** Thread
  **********************/
  ecl::Thread thread;
  std::atomic<bool> shutdown_requested; // helper to shutdown the worker thread.

  /*********************
  ** Odometry
  **********************/
  DiffDrive diff_drive;
  std::atomic<bool> is_enabled;

  /*********************
  ** Driver Paramters
  **********************/
  Parameters parameters;
  std::atomic<bool> is_connected;

  /*********************
  ** Acceleration Limiter
  **********************/
  AccelerationLimiter acceleration_limiter;

  /*********************
  ** Packet Handling
  **********************/
  CoreSensors core_sensors;
  BatteryInfo battery_info;
  DockIR dock_ir;
  Current current;
  Hardware hardware; // requestable
  AuthStatus authstatus; // requestable
  UniqueDeviceID unique_device_id; // requestable
  UpgradeStatus upgrade;
  LoaderStatus loader;
  WheelData wheel_data;
  PowerOff power_off;
  Follow follow;
  LaserCommand laser_command;
  GetPose get_pose;
  WheelStatus wheel_status;
  BaseData base_data;
  RangeSensor range_sensor;

  ecl::Serial serial;
  PacketFinder packet_finder;
  PacketFinder::BufferType data_buffer;
  std::atomic<bool> is_alive; // used as a flag set by the data stream watchdog

  std::atomic<bool> authorized;
  int version_info_reminder;

  /*********************
  ** Commands
  **********************/
  void sendBaseControlCommand();
  void sendCommand(Command command);
  std::mutex command_mutex; // protection against the user calling the command functions from multiple threads
  std::recursive_mutex base_control_mutex; // protects velocity limiting and command generation as one operation
  // data_mutex is protection against reading and writing data structures simultaneously as well as
  // ensuring multiple get*** calls are synchronised to the same data update
  // refer to https://github.com/yujinrobot/kobuki/issues/240
  ecl::Mutex data_mutex;
  Command::Buffer command_buffer;

  /*********************
  ** Events
  **********************/
  EventManager event_manager;

  /*********************
  ** Logging
  **********************/
  std::vector<std::string> log(std::string msg) { return log("", "", msg); }
  std::vector<std::string> log(std::string level, std::string msg) { return log(level, "", msg); }
  std::vector<std::string> log(std::string level, std::string name, std::string msg) {
    std::vector<std::string> ret;
    if( level != "" ) ret.push_back(level);
    if( name != "" ) ret.push_back(name);
    if( msg != "" ) ret.push_back(msg);
    return ret;
  }

  /*********************
  ** Signals
  **********************/
  ecl::Signal<> sig_stream_data;
  ecl::Signal<const VersionInfo&> sig_version_info;
  ecl::Signal<const std::string&> sig_debug, sig_info, sig_warn, sig_error;
  ecl::Signal<const std::vector<std::string>&> sig_named;
  ecl::Signal<Command::Buffer&> sig_raw_data_command; // should be const, but pushnpop is not fully realised yet for const args in the formatters.
  ecl::Signal<PacketFinder::BufferType&> sig_raw_data_stream; // should be const, but pushnpop is not fully realised yet for const args in the formatters.
  ecl::Signal<PacketFinder::BufferType&> sig_send_app_stream;
  ecl::Signal<const std::vector<short>&> sig_raw_control_command;
  ecl::Signal<const UpgradeEvent&> sig_upgrade_result;
  
};

} // namespace kobuki

#endif /* KOBUKI_HPP_ */
