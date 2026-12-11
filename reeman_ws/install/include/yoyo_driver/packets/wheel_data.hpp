#ifndef KOBUKI_WHEEL_DATA_HPP__
#define KOBUKI_WHEEL_DATA_HPP__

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

class WheelData : public packet_handler::payloadBase
{
public:
  WheelData() : packet_handler::payloadBase(false, 38) {};
  struct Data {
    Data() : model("null"), version("null"){}
    uint16_t wheel_radius;
    uint16_t encoder_turns;
    uint16_t null_data;
    char model[16];
    char version[16];
  } data;

  bool serialise(ecl::PushAndPop<unsigned char> & byteStream)
  {
    buildBytes(Header::DockInfraRed, byteStream);
    buildBytes(length, byteStream);
    buildBytes(data.encoder_turns, byteStream);
    buildBytes(data.null_data, byteStream);
    buildBytes(data.wheel_radius, byteStream);
    for(int i=0;i<16;++i)
      buildBytes(data.model[i], byteStream);
    for(int j=0;j<16;++j)
      buildBytes(data.version[j], byteStream);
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
    if( header_id != Header::WheelData ) return false;
    if( length_packed != length ) return false;

    buildVariable(data.encoder_turns, byteStream);
    buildVariable(data.null_data, byteStream);
    buildVariable(data.wheel_radius, byteStream);
    for(int i=0;i<16;++i)
      buildVariable(data.model[i], byteStream);
    for(int j=0;j<16;++j)
      buildVariable(data.version[j], byteStream);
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

#endif /* KOBUKI_WHEEL_DATA_HPP__ */
