#ifndef KOBUKI_Upgrade_STATUS_DATA_HPP__
#define KOBUKI_Upgrade_STATUS_DATA_HPP__

/*****************************************************************************
** Include
*****************************************************************************/

#include <vector>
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

class UpgradeStatus : public packet_handler::payloadBase
{
public:
  UpgradeStatus() : packet_handler::payloadBase(false, 3) {};

  struct Data {
    uint8_t data1;
    uint16_t data2;
  } data;

  bool serialise(ecl::PushAndPop<unsigned char> & byteStream)
  {
    buildBytes((unsigned char)Header::Upgrade, byteStream);
    buildBytes(length, byteStream);
    buildBytes(data.data1, byteStream);
    buildBytes(data.data2, byteStream);
    return true;
  }

  bool deserialise(ecl::PushAndPop<unsigned char> & byteStream)
  {
    if (byteStream.size() < length+2)
    {
      // std::cout << "kobuki_node: kobuki_cliff: deserialise failed. not enough byte stream." << std::endl;
      return false;
    }

    unsigned char header_id, length_packed;
    buildVariable(header_id, byteStream);
    buildVariable(length_packed, byteStream);
    if( header_id != Header::Upgrade ) return false;
    if( length_packed != length ) return false;

    buildVariable(data.data1, byteStream);
    buildVariable(data.data2, byteStream);

    //showMe();
    return constrain();
  }

  bool constrain()
  {
    return true;
  }

  void showMe()
  {
    //printf("--[%02x || %03d | %03d | %03d]\n", data.bump, bottom[2], bottom[1], bottom[0] );
  }
};

} // namespace kobuki

#endif /* KOBUKI_Upgrade_STATUS_DATA_HPP__ */
