#ifndef KOBUKI_LASER_COMMAND_HPP__
#define KOBUKI_LASER_COMMAND_HPP__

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

class LaserCommand : public packet_handler::payloadBase
{
public:
  LaserCommand() : packet_handler::payloadBase(false, 1) {};
  struct Data {
    uint8_t power;
  } data;

  bool serialise(ecl::PushAndPop<unsigned char> & byteStream)
  {
    buildBytes(Header::LaserCommand, byteStream);
    buildBytes(length, byteStream);
    buildBytes(data.power, byteStream);
    return true;
  }

  bool deserialise(ecl::PushAndPop<unsigned char> & byteStream)
  {
    if (byteStream.size() < length+2)
    {
      //std::cout << "kobuki_node: kobuki_eeprom: deserialise failed. not enough byte stream." << std::endl;
      return false;
    }

    unsigned char header_id, length_packed;
    buildVariable(header_id, byteStream);
    buildVariable(length_packed, byteStream);
    if( header_id != Header::LaserCommand ) return false;
    if( length_packed != length ) return false;

    buildVariable(data.power, byteStream);

    //showMe();
    return constrain();
  }

  bool constrain()
  {
    return true;
  }

  void showMe()
  {
  }
};

} // namespace kobuki

#endif /* KOBUKI_LASER_COMMAND_HPP__ */

