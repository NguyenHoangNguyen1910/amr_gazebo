/**
 * @file include/kobuki_driver/packets/core_sensors.hpp
 *
 * @brief Core sensor packet payloads.
 *
 * License: BSD
 *   https://raw.github.com/yujinrobot/kobuki_core/hydro-devel/kobuki_driver/LICENSE
 */
/*****************************************************************************
** Preprocessor
*****************************************************************************/

#ifndef KOBUKI_CORE_SENSORS_HPP__
#define KOBUKI_CORE_SENSORS_HPP__

/*****************************************************************************
** Include
*****************************************************************************/

#include "../packet_handler/payload_base.hpp"
#include "../macros.hpp"
#include <stdint.h>

/*****************************************************************************
** Namespaces
*****************************************************************************/

namespace kobuki
{

/*****************************************************************************
** Interface
*****************************************************************************/

class kobuki_PUBLIC CoreSensors : public packet_handler::payloadBase
{
public:
  CoreSensors() : packet_handler::payloadBase(false, 17) {};

  struct Data {
    uint32_t time_stamp;
    uint8_t bumper;
    uint8_t wheel_drop;
    uint8_t cliff;
    uint32_t left_encoder;
    uint32_t right_encoder;
    char left_pwm;
    char right_pwm;
    uint8_t buttons;
    uint8_t charger;
    uint8_t battery;
    uint8_t over_current;
  } data;

  struct Flags {
    // buttons
    static const uint8_t Button0 = 0x01;
    static const uint8_t Button1 = 0x02;
    static const uint8_t Button2 = 0x04;

    // bumper
    static const uint8_t NoneBumper  = 0x00;
    static const uint8_t LeftBumper   = 0x04;
    static const uint8_t CenterBumper = 0x0C;
    static const uint8_t BackBumper   = 0x02;
    static const uint8_t RightBumper  = 0x08;

    // cliff sensor
    static const uint8_t LeftCliff    = 0x04;
    static const uint8_t CenterCliff  = 0x02;
    static const uint8_t RightCliff   = 0x01;

    // wheel drop sensor
    static const uint8_t LeftWheel    = 0x02;
    static const uint8_t RightWheel   = 0x01;

    // Charging source
    static const uint8_t Discharging       = 0x01; // 充电中
    static const uint8_t DockCharging      = 0x02; // 座充电中
    static const uint8_t AdapterCharging   = 0x03; // 适配器充电中
    static const uint8_t Docking           = 0x08; // 对接中
    static const uint8_t DockingE1         = 0x09; // 对接充电未找到充电桩
    static const uint8_t DockingE2         = 0x0B; // 对接充电第一阶段超时未收到红外码
    static const uint8_t DockingE3         = 0x0C; // 对接充电第二阶段超时未收到红外码
    static const uint8_t DockingE4         = 0x0D; // 对接充电第三阶段超时未收到红外码

    // wheel drop sensor
    static const uint8_t LeftWheel_OC    = 0x01;
    static const uint8_t RightWheel_OC   = 0x02;

  };

  bool serialise(ecl::PushAndPop<unsigned char> & byteStream);
  bool deserialise(ecl::PushAndPop<unsigned char> & byteStream);
};

} // namespace kobuki

#endif /* KOBUKI_CORE_SENSORS_HPP__ */
