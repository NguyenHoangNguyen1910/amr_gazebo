/**
 * @file include/kobuki_driver/packets/auth_status.hpp
 *
 * @brief Firmware version request packet payloads.
 *
 * License: BSD
 *   https://raw.github.com/yujinrobot/kobuki_core/hydro-devel/kobuki_driver/LICENSE
 */
/*****************************************************************************
** Preprocessor
*****************************************************************************/

#ifndef KOBUKI_AUTH_DATA_HPP__
#define KOBUKI_AUTH_DATA_HPP__

/*****************************************************************************
** Include
*****************************************************************************/

#include <vector>

#include "../packet_handler/payload_base.hpp"
#include "../packet_handler/payload_headers.hpp"
#include "../authorization/des.h"
#include "../authorization/tables.h"

/*****************************************************************************
** Namespace
*****************************************************************************/

namespace kobuki
{

/*****************************************************************************
** Interface
*****************************************************************************/

class AuthStatus : public packet_handler::payloadBase
{

private:
  unsigned char reeman_table_ciphertext[128] = {
    39, 44, 68, 7, 120, 14, 98, 29, 125, 112,
    94, 32, 78, 38, 43, 116, 67, 35, 127, 100,
    32, 119, 122, 37, 63, 118, 72, 111, 97, 1,
    33, 124, 12, 85, 73, 59, 125, 45, 48, 88,
    7, 90, 18, 10, 64, 61, 42, 8, 101, 39,
    0,39, 93, 57, 53, 105, 95, 19, 106, 70,
    26,41, 21, 87, 4, 117, 56, 114, 108, 31,
    21,123, 40, 86, 24, 76, 28, 58, 107, 33,
    110, 115, 20, 65, 22, 109, 52, 24, 121, 4,
    23, 34, 77, 36, 72, 64, 60, 25, 16, 50,
    83, 11, 102, 15, 48, 96, 104, 5, 13, 9,
    17, 91, 69, 47, 88, 3, 103, 51, 30, 35,
    26, 113, 89, 75, 58, 38, 66, 80
  };

  unsigned char reeman_table_jcan[128] = {
    89, 61, 77, 22, 88, 49, 66, 14, 125, 59,
    16, 97, 42, 8, 37, 25, 82, 59, 27, 95,
    48, 83, 39, 28, 81, 52, 87, 41, 51, 115,
    113, 111, 8, 33, 4, 36, 124, 89, 127, 64, 
    80, 46, 113, 98, 38, 13, 2, 54, 116, 117,
    83, 94, 3, 68, 1, 110, 122, 31, 127, 82,
    62, 86, 14, 86, 20, 106, 96, 49, 46, 111, 
    105, 68, 87, 70, 59, 85, 23, 97, 13, 12, 
    116, 91, 64, 101, 116, 65, 114, 55, 76, 74, 
    60, 83, 15, 43, 41, 85, 81, 19, 37, 125, 
    86, 87, 57, 50, 57, 114, 11, 39, 46, 19, 
    20, 74, 101, 71, 99, 53, 76, 40, 39, 14, 
    64, 126, 93, 82, 120, 28, 84, 123
  };

  unsigned char reeman_table_encryption[128] = {
    79, 44, 68, 6, 120, 14, 98, 29, 125, 112,
    94, 32, 78, 37, 43, 116, 67, 85, 127, 100,
    92, 119, 122, 31, 63, 118, 72, 111, 97, 1,
    33, 124, 12, 82, 73, 59, 126, 45, 48, 88,
    7, 90, 18, 10, 62, 61, 42, 8, 101, 99,
    0,39, 93, 57, 55, 105, 95, 19, 106, 70,
    46,41, 21, 87, 2, 117, 56, 114, 108, 71,
    81,123, 40, 86, 22, 76, 28, 58, 107, 53,
    110, 115, 20, 65, 27, 109, 52, 24, 121, 4,
    23, 34, 77, 36, 74, 64, 60, 25, 16, 50,
    83, 11, 102, 15, 49, 96, 104, 5, 13, 9,
    17, 91, 69, 47, 84, 3, 103, 51, 30, 35,
    26, 113, 89, 75, 54, 38, 66, 80
  };

public:
  
  AuthStatus() : packet_handler::payloadBase(false, 24) {};

  struct Data {
    Data(): paswd(8) {}
    std::vector<unsigned char> paswd;
    unsigned char rand[8];
    unsigned char key[16];
  } data;

  // methods
  bool serialise(ecl::PushAndPop<unsigned char> & byteStream)
  {
    unsigned char length = 24;
    buildBytes(Header::AuthStatus, byteStream);
    buildBytes(length, byteStream);

    for(int i=0; i<8; i++){
      buildBytes(data.rand[i], byteStream);
    }

    for(int j=0; j<16; j++){
      buildBytes(data.key[j], byteStream);
    }
    return true;
  }

  bool deserialise(ecl::PushAndPop<unsigned char> & byteStream)
  {
    if (byteStream.size() < length+2)
    {
      //std::cout << "kobuki_node: kobuki_fw: deserialise failed. not enough byte stream." << std::endl;
      return false;
    }

    unsigned char header_id, length_packed;
    buildVariable(header_id, byteStream);
    buildVariable(length_packed, byteStream);
    if( header_id != Header::AuthStatus ) return false;
    if( length_packed != length) return false;

    for(int i=0; i<8; i++){
      buildVariable(data.rand[i], byteStream);
    }

    for(int j=0; j<16; j++){
      buildVariable(data.key[j], byteStream);
    }
    return constrain();
  }

  void savePaswd(std::vector<unsigned char> pwd)
  {
    data.paswd = pwd;
    // std::cout<<"--------savepaswd-----------";
    // for(int i=0;i<8;i++){
    //   std::cout<<int(data.paswd[i])<<" ";
    // }
    // std::cout<<std::endl;
  }

  bool checkAuth()
  {
    // std::cout<<"--------savepaswd111-----------";
    // for(int i1=0;i1<8;i1++){
    //   std::cout<<int(reeman_table_ciphertext[data.paswd[i1]])<<" ";
    // }
    // std::cout<<std::endl;

    unsigned char output[8] = {0};
    decReeman(output, data.key, data.rand);

    // std::cout<<"--------output-----------";
    // for(int i2=0;i2<8;i2++){
    //   std::cout<<int(output[i2])<<" ";
    // }
    // std::cout<<std::endl;

    for (int i = 0; i < 8; i++) {
      if (reeman_table_encryption[data.paswd[i]] != output[i]) return false;
    }
    return true;
  }

  bool constrain()
  {
    return true;
  }

  void showMe(){}
};

} // namespace kobuki

#endif /* KOBUKI_FW_DATA_HPP__ */

