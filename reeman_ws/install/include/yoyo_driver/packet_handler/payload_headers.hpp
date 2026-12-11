/**
 * @file include/kobuki_driver/packet_handler/payload_headers.hpp
 *
 * @brief Byte id's for the individual payload headers.
 *
 * Each part of a kobuki packet carries one or more payload chunks. Each chunk
 * is id'd by one of the values here.
 *
 * License: BSD
 *   https://raw.github.com/yujinrobot/kobuki_core/hydro-devel/kobuki_driver/LICENSE
 **/
/*****************************************************************************
** Ifdefs
*****************************************************************************/

#ifndef KOBUKI_PAYLOAD_HEADERS_HPP_
#define KOBUKI_PAYLOAD_HEADERS_HPP_

/*****************************************************************************
** Includes
*****************************************************************************/

/*****************************************************************************
** Namespaces
*****************************************************************************/

namespace kobuki {

class Header {
public:
  enum PayloadType {
  // Streamed payloads
  CoreSensors = 1, UniqueDeviceID = 2, Hardware = 3, WheelData = 4, BatteryInfo = 5, 
  Current = 6, PowerOffStatus = 9, AuthStatus = 10, WheelStatus = 12, RangeSensor = 13, 
  BaseData = 0xd0, Upgrade = 0xe1, LoaderS = 0xe2, LaserCommand = 17, GetPose = 0x14,
  // Service Payloads
  DockInfraRed = 14, Cliff = 15, GpInput = 16, Follow = 0x15
  };
};

} // namespace kobuki

#endif /* KOBUKI_PAYLOAD_HEADERS_HPP_ */
