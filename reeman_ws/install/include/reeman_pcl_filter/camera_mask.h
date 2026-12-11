#ifndef REEMAN_PCL_FILTER_CAMERA_MASK_H_
#define REEMAN_PCL_FILTER_CAMERA_MASK_H_

#include <algorithm>
#include <cctype>
#include <cstdlib>
#include <string>
#include <vector>

#include <pcl/point_cloud.h>
#include <pcl/point_types.h>
#include <pcl_conversions/pcl_conversions.h>
#include <ros/ros.h>
#include <sensor_msgs/PointCloud2.h>

namespace reeman_pcl_filter
{

inline std::string trimCopy(std::string s)
{
    s.erase(s.begin(), std::find_if(s.begin(), s.end(), [](int ch) {
        return !std::isspace(ch);
    }));
    s.erase(std::find_if(s.rbegin(), s.rend(), [](int ch) {
        return !std::isspace(ch);
    }).base(), s.end());
    return s;
}

inline bool parseCameraMask(const std::string& config, std::size_t camera_count,
                            std::vector<bool>& enabled,
                            std::string* normalized_mask,
                            std::string* error)
{
    std::string value = trimCopy(config);
    if (value.empty()) {
        if (error) *error = "empty config";
        return false;
    }

    const std::size_t sep = value.find('=');
    if (sep != std::string::npos) {
        value = trimCopy(value.substr(sep + 1));
    }

    value.erase(std::remove_if(value.begin(), value.end(), [](int ch) {
        return std::isspace(ch);
    }), value.end());

    const std::size_t dot = value.find('.');
    std::string mask = value;
    if (dot != std::string::npos) {
        const std::string count_text = value.substr(0, dot);
        if (count_text.empty() ||
            !std::all_of(count_text.begin(), count_text.end(), [](int ch) {
                return std::isdigit(ch);
            })) {
            if (error) *error = "invalid camera count";
            return false;
        }

        const int count = std::atoi(count_text.c_str());
        if (count != static_cast<int>(camera_count)) {
            if (error) *error = "camera count does not match this node";
            return false;
        }
        mask = value.substr(dot + 1);
    }

    if (mask.size() != camera_count) {
        if (error) *error = "mask length does not match camera count";
        return false;
    }

    if (!std::all_of(mask.begin(), mask.end(), [](char ch) {
        return ch == '0' || ch == '1';
    })) {
        if (error) *error = "mask must contain only 0 or 1";
        return false;
    }

    enabled.assign(camera_count, false);
    for (std::size_t i = 0; i < camera_count; ++i) {
        enabled[i] = (mask[i] == '1');
    }

    if (normalized_mask) {
        *normalized_mask = mask;
    }
    return true;
}

inline void publishPointCloud(const ros::Publisher& pub,
                              const pcl::PointCloud<pcl::PointXYZ>::Ptr& cloud,
                              const std::string& frame_id,
                              const ros::Time& stamp)
{
    sensor_msgs::PointCloud2 msg;
    pcl::toROSMsg(*cloud, msg);
    msg.header.frame_id = frame_id;
    msg.header.stamp = stamp;
    pub.publish(msg);
}

inline void publishFilterClouds(const ros::Publisher& cost_pub,
                                const ros::Publisher& ground_pub,
                                const ros::Publisher& merge_pub,
                                const pcl::PointCloud<pcl::PointXYZ>::Ptr& cost_cloud,
                                const pcl::PointCloud<pcl::PointXYZ>::Ptr& ground_cloud,
                                const pcl::PointCloud<pcl::PointXYZ>::Ptr& merge_cloud,
                                const std::string& frame_id)
{
    const ros::Time stamp = ros::Time::now();
    publishPointCloud(merge_pub, merge_cloud, frame_id, stamp);
    publishPointCloud(ground_pub, ground_cloud, frame_id, stamp);
    publishPointCloud(cost_pub, cost_cloud, frame_id, stamp);
}

}  // namespace reeman_pcl_filter

#endif
