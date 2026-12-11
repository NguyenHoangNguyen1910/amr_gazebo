#ifndef pcl_merge_H_
#define pcl_merge_H_

#include <ros/ros.h>
#include <sensor_msgs/PointCloud2.h>
#include <std_msgs/String.h>

#include <mutex>
#include <string>
#include <vector>

#include "reeman_pcl_filter/camera_mask.h"
#include <pcl_conversions/pcl_conversions.h>
#include <pcl/point_cloud.h>
#include <pcl/point_types.h>
//添加引用
#include <pcl/PCLPointCloud2.h>
#include <pcl/filters/passthrough.h>
#include <pcl/filters/voxel_grid.h>
#include <pcl/filters/radius_outlier_removal.h>
#include <pcl/filters/conditional_removal.h>
#include <pcl/io/pcd_io.h>
#include <pcl/common/common.h>
#include <tf/transform_listener.h>
#include <pcl_ros/transforms.h>
#include <pcl/conversions.h>
#include <pcl_ros/impl/transforms.hpp>
#include <pcl/common/transforms.h>

#include <message_filters/subscriber.h>
#include <message_filters/synchronizer.h>
#include <message_filters/sync_policies/approximate_time.h>

class Pcl_Merge {
 public:
   Pcl_Merge();
   ~Pcl_Merge(){};
 private:
   void onInit();
   void cloud_in(const sensor_msgs::PointCloud2ConstPtr& input);
   void cameraMaskCallback(const std_msgs::String::ConstPtr& input);
   void setCameraMask(const std::string& config);
   std::vector<bool> getCameraEnabled();
   void passThroughFilter(const pcl::PointCloud<pcl::PointXYZ>::Ptr pcd_cloud, pcl::PointCloud<pcl::PointXYZ>::Ptr &cloud_cost
   	, pcl::PointCloud<pcl::PointXYZ>::Ptr &cloud_ground);
   void passThroughFilter1(const pcl::PointCloud<pcl::PointXYZ>::Ptr pcd_cloud, pcl::PointCloud<pcl::PointXYZ>::Ptr &cloud_cost);
   void passThroughFilter2(const pcl::PointCloud<pcl::PointXYZ>::Ptr pcd_cloud, pcl::PointCloud<pcl::PointXYZ>::Ptr &cloud_cost);
  
   void voxelGridFilter(const pcl::PointCloud<pcl::PointXYZ>::Ptr pcd_cloud, pcl::PointCloud<pcl::PointXYZ>::Ptr &cloud_after_VoxelGrid);
   void radiusOutlierFilter(const pcl::PointCloud<pcl::PointXYZ>::Ptr& pcd_cloud, pcl::PointCloud<pcl::PointXYZ>::Ptr &cloud_after_Radius);
   void callback(const sensor_msgs::PointCloud2::ConstPtr& down_input, const sensor_msgs::PointCloud2::ConstPtr& up_input);
   ros::NodeHandle n_;
   ros::Publisher pub_;
   ros::Publisher pub1_;
   ros::Publisher pub2_;
   ros::Subscriber camera_mask_sub_;
   tf::TransformListener m_tfListener;  // 转化坐标系
   float height, width, width_down;
   std::mutex camera_mask_mutex_;
   std::vector<bool> camera_enabled_;
   std::string camera_mask_;
};

#endif
