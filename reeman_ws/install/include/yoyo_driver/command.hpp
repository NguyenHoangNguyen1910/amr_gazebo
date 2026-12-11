/**
 * @file include/kobuki_driver/command.hpp
 *
 * @brief Command structure.
 *
 * License: BSD
 *   https://raw.github.com/yujinrobot/kobuki_core/hydro-devel/kobuki_driver/LICENSE
 **/
/*****************************************************************************
** Preprocessor
*****************************************************************************/

#ifndef KOBUKI_COMMAND_DATA_HPP__
#define KOBUKI_COMMAND_DATA_HPP__

/*****************************************************************************
** Includes
*****************************************************************************/

#include <ecl/containers.hpp>
#include "packet_handler/payload_base.hpp"
#include "modules/led_array.hpp"
#include "modules.hpp"
#include "macros.hpp"

/*****************************************************************************
** Namespace
*****************************************************************************/


namespace kobuki
{

class kobuki_PUBLIC Command : public packet_handler::payloadBase
{
public:
  typedef ecl::PushAndPop<unsigned char> Buffer;
  typedef ecl::Stencil< Buffer > BufferStencil;

  /**
   * These values are used to detect the type of sub-payload that is ensuing. 2
   */
  enum Name
  {
    BaseControl = 1, RequestExtra = 2, FirmwareUpg = 3, BatteryInfo = 5, 
    CurrentInfo = 6, Docking = 7, NavigationStatus = 8, PowerOff = 9, PassAuth = 10, 
    ForceStop = 11, SetDigitalOut = 12, BaseData = 13, CommandNav = 14, StartNav = 16,
    QrNav = 17, MachinePosition = 0x14, ImuAngle = 0x15, ObsDisArray = 0x22
  };

  /**
   * @brief Data structure containing data for commands.
   *
   * Command factories keep the historical Data reference API, but callers must not
   * mutate one Data instance concurrently. The driver uses a fresh, fully initialised
   * Data object for each command before copying it into the outgoing command.
   */
  struct Data
  {
    Data()
      : command(BaseControl)
      , speed(0)
      , radius(0)
      , request_flags(0)
      , type_flags(0)
      , gp_out(0x00f0) // set all the power pins high, others low.
      , upgrade()
      , sda()
      , froce_stop(0)
      , set_dock(0)
      , up_freq(0)
      , front_min(0)
      , back_min(0)
      , pose_x(0)
      , pose_y(0)
      , goal_x(0)
      , offset_x(0)
      , goal_y(0)
      , offset_y(0)
      , logo(0)
      , imu_angle(0)
      , offset_theta(0)
      , odom_yaw(0)
      , odom_x(0)
      , odom_y(0)
      , randkey()
      , ucVector()
    {
    }

    Name command;

    // BaseControl
    int16_t speed;
    int16_t radius;

    // RequestExtra (version flags)
    uint16_t request_flags;

    unsigned char type_flags;

    // SetDigitalOut 多种输出模式
    // 0x0000 恢复开机默认状态

    // 0x0001 电机使能开启
    // 0x0002 电机使能关闭
    // 0x0003 电机使能重启
    // 0x0004 电机清除错误

    // 0x0005 电机限流
    // 0x0006 电机恢复正常电流

    // 0x0020 底层板重启
    // 0x0021 底层板关机
    // 0x0022 关闭外部电源输出
    // 0x0023 恢复外部电源输出

    // 0x0040 关闭灯效
    // 0x0041-0x004F 为预留 LED 控
    //制接口.共 15 种灯效.具体灯效
    //效果定义由底层给出
    uint16_t gp_out;

    // Upgrade
    std::string upgrade;

    std::vector<unsigned char> sda;

    // ForceStop
    uint8_t froce_stop;

    // SetDocking
    uint8_t set_dock;

    // CurrentInfo
    uint8_t up_freq;

    uint8_t front_min;

    uint8_t back_min;

    // CommandNav
    int32_t pose_x;
    int32_t pose_y;
    int32_t goal_x, offset_x;
    int32_t goal_y, offset_y;
    uint8_t logo;

    uint16_t imu_angle, offset_theta, odom_yaw;
    int32_t odom_x, odom_y;

    // AuthPass
    std::vector<unsigned char> randkey;
    
    // ObsDisArray
    std::vector<unsigned char> ucVector;

  };

  virtual ~Command() {}

  static Command SetLedArray(const enum LedNumber &number, const enum LedColour &colour, Command::Data &current_data);
  static Command SetDigitalOutput(const DigitalOutput &digital_output, Command::Data &current_data);
  static Command SetExternalPower(const uint8_t &power, Command::Data &current_data);
  static Command GetVersionInfo();
  static Command SetVelocityControl(DiffDrive& diff_drive);
  static Command SetVelocityControl(const int16_t &left, const int16_t &right);
  static Command FirmwareUpgrade(const std::string &order, Command::Data &current_data);
  static Command SetForceStop(const enum ForceStop &number, Command::Data &current_data);
  static Command SetDocking(const enum SetDocking &number, Command::Data &current_data);
  static Command GetBatteryInfo(Command::Data &current_data);
  static Command GetCurrentInfo(int type, Command::Data &current_data);
  static Command GetPassAuth(const std::vector<unsigned char> &randkey, Command::Data &current_data);
  static Command SendBaseData(const std::vector<unsigned char> &order, Command::Data &current_data);
  static Command GetUUid(const int type, Command::Data &current_data);
  static Command SendCommandNav(const int logo_i,const int front_min_i, const int back_min_i, 
                            const int x_i, const int y_i, const int theta_i, 
                            const int goal_x_i, const int goal_y_i,const int goal_theta_i,
                            const int offset_x_i, const int offset_y_i,const int offset_theta_i,
                            Command::Data &current_data);
  static Command SendImuAngle(const int imu_angle_i, const int odom_x_i, const int odom_y_i, 
                            const int odom_yaw_i, Command::Data &current_data);
  static Command SendMachinePosition(const int front_min_i, const int back_min_i,  
                            const int x_i, const int y_i, const int theta_i, 
                            Command::Data &current_data);
  static Command SendStartNav(int type, Command::Data &current_data);
  static Command SendQrNav(const int front_min_i, const int back_min_i,  
                            const int x_i, const int y_i, const int theta_i, 
                            const int ori_i, const int con_i, Command::Data &current_data);
  static Command SendObsDisArray(const std::vector<unsigned char> &obsData,
                         Command::Data &current_data);

  Data data;

  void resetBuffer(Buffer &buffer);
  bool serialise(ecl::PushAndPop<unsigned char> & byteStream);
  bool deserialise(ecl::PushAndPop<unsigned char> & byteStream) { return true; } /**< Unused **/

private:
  static const unsigned char header0;
  static const unsigned char header1;

};

} // namespace kobuki

#endif /* KOBUKI_COMMAND_DATA_HPP__ */
