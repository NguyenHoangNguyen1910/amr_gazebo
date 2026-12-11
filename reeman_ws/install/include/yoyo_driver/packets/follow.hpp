#ifndef KOBUKI_FOLLOW_HPP__
#define KOBUKI_FOLLOW_HPP__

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

class Follow : public packet_handler::payloadBase
{
public:
  Follow() : packet_handler::payloadBase(false, 1) {};

  struct Data {
    uint8_t value;
  } data;

  bool serialise(ecl::PushAndPop<unsigned char> & byteStream)
  {
    buildBytes(Header::Follow, byteStream);
    buildBytes(length, byteStream);
    buildBytes(data.value, byteStream);
    return true;
  }

  bool deserialise(ecl::PushAndPop<unsigned char> & byteStream)
  {
    if (byteStream.size() < length + 2)
    {
      return false;
    }

    unsigned char header_id, length_packed;
    buildVariable(header_id, byteStream);
    buildVariable(length_packed, byteStream);
    if (header_id != Header::Follow) return false;
    if (length_packed != length) return false;

    buildVariable(data.value, byteStream);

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

#endif /* KOBUKI_FOLLOW_HPP__ */