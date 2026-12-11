/**
 * @file /include/kobuki_driver/packets/range_sensor.hpp
 *
 * @brief Cliff sensor packet payloads.
 *
 * License: BSD
 *   
 */
/*****************************************************************************
** Preprocessor
*****************************************************************************/

#ifndef KOBUKI_RANGE_SENSOR_HPP__
#define KOBUKI_RANGE_SENSOR_HPP__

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

class RangeSensor : public packet_handler::payloadBase
{
public:
  RangeSensor() : packet_handler::payloadBase(false, 3) {};

  struct Data {
    uint8_t ultrasound1;
    uint8_t ultrasound2;
    uint8_t ultrasound3;
  } data;

  bool serialise(ecl::PushAndPop<unsigned char> & byteStream)
  {
    buildBytes((unsigned char)Header::RangeSensor, byteStream);
    buildBytes(length, byteStream);
    buildBytes(data.ultrasound1, byteStream);
    buildBytes(data.ultrasound2, byteStream);
    buildBytes(data.ultrasound3, byteStream);
    return true;
  }

  bool deserialise(ecl::PushAndPop<unsigned char> & byteStream)
  {
    if (byteStream.size() < length+2)
    {
      //std::cout << "kobuki_node: kobuki_cliff: deserialise failed. not enough byte stream." << std::endl;
      return false;
    }

    unsigned char header_id, length_packed;
    buildVariable(header_id, byteStream);
    buildVariable(length_packed, byteStream);
    if( header_id != Header::RangeSensor ) return false;
    if( length_packed != length ) return false;

    buildVariable(data.ultrasound1, byteStream);
    buildVariable(data.ultrasound2, byteStream);
    buildVariable(data.ultrasound3, byteStream);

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

#endif /* KOBUKI_RANGE_SENSOR_HPP__ */
