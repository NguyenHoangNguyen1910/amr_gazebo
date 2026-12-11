#ifndef KOBUKI_WHEEL_STATUS_HPP__
#define KOBUKI_WHEEL_STATUS_HPP__

/*****************************************************************************
** Include
*****************************************************************************/

#include "../packet_handler/payload_base.hpp"
#include "../packet_handler/payload_headers.hpp"

/*****************************************************************************
** Namespace
*****************************************************************************/

namespace kobuki
{

/*****************************************************************************
** Interface
*****************************************************************************/

class WheelStatus : public packet_handler::payloadBase
{
public:
  WheelStatus() : packet_handler::payloadBase(false, 18) {};
  struct Data {
    uint16_t status;
    uint16_t current_l;
    uint16_t current_r;
    uint16_t temp_l;
    uint16_t temp_r;
    uint16_t drive_temp_l;
    uint16_t drive_temp_r;
    uint16_t error_l;
    uint16_t error_r;
  } data;

  bool serialise(ecl::PushAndPop<unsigned char> & byteStream)
  {
    buildBytes(Header::DockInfraRed, byteStream);
    buildBytes(length, byteStream);
    buildBytes(data.status, byteStream);
    buildBytes(data.current_l, byteStream);
    buildBytes(data.current_r, byteStream);
    buildBytes(data.temp_l, byteStream);
    buildBytes(data.temp_r, byteStream);
    buildBytes(data.drive_temp_l, byteStream);
    buildBytes(data.drive_temp_r, byteStream);
    buildBytes(data.error_l, byteStream);
    buildBytes(data.error_r, byteStream);
    return true;
  }

  bool deserialise(ecl::PushAndPop<unsigned char> & byteStream)
  {
    if (byteStream.size() < length+2)
    {
      //std::cout << "kobuki_node: kobuki_dock_ir: deserialise failed. not enough byte stream." << std::endl;
      return false;
    }
    unsigned char header_id, length_packed;
    buildVariable(header_id, byteStream);
    buildVariable(length_packed, byteStream);
    if( header_id != Header::WheelStatus ) return false;
    if( length_packed != length ) return false;

    buildVariable(data.status, byteStream);
    buildVariable(data.current_l, byteStream);
    buildVariable(data.current_r, byteStream);
    buildVariable(data.temp_l, byteStream);
    buildVariable(data.temp_r, byteStream);
    buildVariable(data.drive_temp_l, byteStream);
    buildVariable(data.drive_temp_r, byteStream);
    buildVariable(data.error_l, byteStream);
    buildVariable(data.error_r, byteStream);

    //showMe();
    return constrain();
  }

  bool constrain()
  {
    return true;
  }

  void showMe()
  {
    //printf("--[%02x || %03d | %03d | %03d]\n", data.bump, docking[2], docking[1], docking[0] );
  }
};

} // namespace kobuki

#endif /* KOBUKI_WHEEL_STATUS_HPP__ */
