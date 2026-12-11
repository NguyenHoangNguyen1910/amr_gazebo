/**
 * @file /kobuki_driver/include/kobuki_driver/modules/led_array.hpp
 *
 * @brief Definitions for manipulating the led's.
 *
 * License: BSD
 *   https://raw.github.com/yujinrobot/kobuki_core/hydro-devel/kobuki_driver/LICENSE
 **/
/*****************************************************************************
** Ifdefs
*****************************************************************************/

#ifndef KOBUKI_LED_ARRAY_HPP_
#define KOBUKI_LED_ARRAY_HPP_

/*****************************************************************************
** Includes
*****************************************************************************/

/*****************************************************************************
** Namespaces
*****************************************************************************/

namespace kobuki {

/*****************************************************************************
** Enums
*****************************************************************************/

/**
 * The led's count from left to right.
 */
enum LedNumber {
  Led1 = 0,  //!< Led1
  Led2 = 1   //!< Led2
};

enum LedColour {
  Black = 0x01,
  Red = 0x02,
  Green = 0x03,
  Orange = 0xff,
};

} // namespace kobuki

#endif /* LED_ARRAY_HPP_ */
