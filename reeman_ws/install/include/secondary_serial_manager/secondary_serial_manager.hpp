#ifndef SECONDARY_SERIAL_MANAGER_HPP
#define SECONDARY_SERIAL_MANAGER_HPP

#include <ecl/math.hpp>
#include <ecl/geometry/angle.hpp>
#include <ecl/time/sleep.hpp>
#include <ecl/converters.hpp>
#include <ecl/sigslots.hpp>
#include <ecl/time/timestamp.hpp>
#include <ecl/config.hpp>
#include <ecl/threads.hpp>
#include <ecl/devices.hpp>
#include <ecl/threads/mutex.hpp>
#include <ecl/exceptions/standard_exception.hpp>
#include <ecl/geometry/legacy_pose2d.hpp>
#include <thread>
#include <atomic>
#include <mutex>
#include <sstream>
#include <iostream>
#include <string>
#include <iomanip>
#include <ros/ros.h>
#include <ctime>
#include <fstream>
#include <filesystem> 
#include <algorithm>
#include <cctype>

class SecondarySerialManager {
public:
    SecondarySerialManager();
    ~SecondarySerialManager();

    bool init(const std::string &port_name, int baudrate = 115200);
    void shutdown();
    void startListening();
    void stopListening();

private:
    void listenLoop();
    void handleReceivedData(const unsigned char* data, int length);
    void initLogFile();

private:
    ecl::Serial serial_;
    std::string port_;
    int baudrate_;
    std::atomic<bool> running_;
    std::thread listener_thread_;
    std::mutex serial_mutex_;
    std::string receive_buffer_;
    std::ofstream log_file_;
};

#endif // SECONDARY_SERIAL_MANAGER_HPP
