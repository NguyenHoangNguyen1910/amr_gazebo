#ifndef KOBUKI_BATTERY_INFO_DATA_HPP__
#define KOBUKI_BATTERY_INFO_DATA_HPP__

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

class BatteryInfo : public packet_handler::payloadBase
{
public:
  BatteryInfo() : packet_handler::payloadBase(false, 21) {};

  struct Data {
    Data() : manufacturer("null"){}
    char manufacturer[8]; // 制造商
    uint16_t nominal_voltage; // 标称电压
    int16_t temperature; // 当前温度
    uint16_t cycle_times; // 循环次数
    uint16_t rated_capacity; // 额定容量
    uint16_t full_capacity; // 充满时的容量
    uint16_t capacity; // 当前容量
    uint8_t battery_health; // 电池健康程度
  } data;

  bool serialise(ecl::PushAndPop<unsigned char> & byteStream)
  {
    buildBytes((unsigned char)Header::BatteryInfo, byteStream);
    buildBytes(length, byteStream);
    buildBytes(data.manufacturer[0], byteStream);
    buildBytes(data.manufacturer[1], byteStream);
    buildBytes(data.manufacturer[2], byteStream);
    buildBytes(data.manufacturer[3], byteStream);
    buildBytes(data.manufacturer[4], byteStream);
    buildBytes(data.manufacturer[5], byteStream);
    buildBytes(data.manufacturer[6], byteStream);
    buildBytes(data.manufacturer[7], byteStream);
    buildBytes(data.nominal_voltage, byteStream);
    buildBytes(data.temperature, byteStream);
    buildBytes(data.cycle_times, byteStream);
    buildBytes(data.rated_capacity, byteStream);
    buildBytes(data.full_capacity, byteStream);
    buildBytes(data.capacity, byteStream);
    buildBytes(data.battery_health, byteStream);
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
    if( header_id != Header::BatteryInfo ) return false;
    if( length_packed != length ) return false;

    buildVariable(data.manufacturer[0], byteStream);
    buildVariable(data.manufacturer[1], byteStream);
    buildVariable(data.manufacturer[2], byteStream);
    buildVariable(data.manufacturer[3], byteStream);
    buildVariable(data.manufacturer[4], byteStream);
    buildVariable(data.manufacturer[5], byteStream);
    buildVariable(data.manufacturer[6], byteStream);
    buildVariable(data.manufacturer[7], byteStream);
    buildVariable(data.nominal_voltage, byteStream);
    buildVariable(data.temperature, byteStream);
    buildVariable(data.cycle_times, byteStream);
    buildVariable(data.rated_capacity, byteStream);
    buildVariable(data.full_capacity, byteStream);
    buildVariable(data.capacity, byteStream);
    buildVariable(data.battery_health, byteStream);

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

#endif /* KOBUKI_BATTERY_INFO_DATA_HPP__ */
