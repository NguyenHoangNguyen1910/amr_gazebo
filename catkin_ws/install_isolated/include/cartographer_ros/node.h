/*
 * Copyright 2016 The Cartographer Authors
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

#ifndef CARTOGRAPHER_ROS_CARTOGRAPHER_ROS_NODE_H
#define CARTOGRAPHER_ROS_CARTOGRAPHER_ROS_NODE_H

#include <map>
#include <memory>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>

#include "absl/synchronization/mutex.h"
#include "cartographer/common/fixed_ratio_sampler.h"
#include "cartographer/mapping/map_builder_interface.h"
#include "cartographer/mapping/pose_extrapolator.h"
#include "cartographer_ros/map_builder_bridge.h"
#include "cartographer_ros/metrics/family_factory.h"
#include "cartographer_ros/node_constants.h"
#include "cartographer_ros/node_options.h"
#include "cartographer_ros/trajectory_options.h"
#include "cartographer_ros_msgs/FinishTrajectory.h"
#include "cartographer_ros_msgs/GetTrajectoryStates.h"
#include "cartographer_ros_msgs/ReadMetrics.h"
#include "cartographer_ros_msgs/StartTrajectory.h"
#include "cartographer_ros_msgs/StatusResponse.h"
#include "cartographer_ros_msgs/SubmapEntry.h"
#include "cartographer_ros_msgs/SubmapList.h"
#include "cartographer_ros_msgs/SubmapQuery.h"
#include "cartographer_ros_msgs/WriteState.h"
#include "geometry_msgs/PoseWithCovarianceStamped.h"
#include "nav_msgs/Odometry.h"
#include "ros/ros.h"
#include "sensor_msgs/Imu.h"
#include "sensor_msgs/LaserScan.h"
#include "sensor_msgs/MultiEchoLaserScan.h"
#include "sensor_msgs/NavSatFix.h"
#include "sensor_msgs/PointCloud2.h"
#include "tf2_ros/transform_broadcaster.h"

#include <dirent.h>
#include <thread>
#include "cartographer_ros_msgs/DeleteTrajectory.h"
#include "cartographer_ros_msgs/LoadTrajectory.h"
#include "cartographer_ros_msgs/LocalizeTrajectory.h"
#include "cartographer_ros_msgs/SetTrajectoryStates.h"
#include "cartographer_ros_msgs/LaserScanStates.h"
#include "cartographer_ros_msgs/WorkingState.h"
#include "cartographer_ros_msgs/ResetTrajectory.h"
#include "cartographer_ros_msgs/ResetRobotPose.h"

namespace cartographer_ros {

// Wires up ROS topics to SLAM.
class Node {
 public:
  Node(const NodeOptions& node_options,
       std::shared_ptr<cartographer::mapping::MapBuilderInterface>
           map_builder,
       tf2_ros::Buffer* tf_buffer, bool collect_metrics);
  ~Node();

  Node(const Node&) = delete;
  Node& operator=(const Node&) = delete;

  // Finishes all yet active trajectories.
  void FinishAllTrajectories();
  // Finishes a single given trajectory. Returns false if the trajectory did not
  // exist or was already finished.
  bool FinishTrajectory(int trajectory_id);

  // Runs final optimization. All trajectories have to be finished when calling.
  void RunFinalOptimization();

  // Starts the first trajectory with the default topics.
  void StartTrajectoryWithDefaultTopics(const TrajectoryOptions& options);

  // jcan
  void StartTrajectoryWithNavigation(const std::string& configuration_directory, 
    const std::string& configuration_basename);

  // Returns unique SensorIds for multiple input bag files based on
  // their TrajectoryOptions.
  // 'SensorId::id' is the expected ROS topic name.
  std::vector<
      std::set<::cartographer::mapping::TrajectoryBuilderInterface::SensorId>>
  ComputeDefaultSensorIdsForMultipleBags(
      const std::vector<TrajectoryOptions>& bags_options) const;

  // Adds a trajectory for offline processing, i.e. not listening to topics.
  int AddOfflineTrajectory(
      const std::set<
          cartographer::mapping::TrajectoryBuilderInterface::SensorId>&
          expected_sensor_ids,
      const TrajectoryOptions& options);

  // The following functions handle adding sensor data to a trajectory.
  void HandleOdometryMessage(int trajectory_id, const std::string& sensor_id,
                             const nav_msgs::Odometry::ConstPtr& msg);
  void HandleNavSatFixMessage(int trajectory_id, const std::string& sensor_id,
                              const sensor_msgs::NavSatFix::ConstPtr& msg);
  void HandleLandmarkMessage(
      int trajectory_id, const std::string& sensor_id,
      const cartographer_ros_msgs::LandmarkList::ConstPtr& msg);
  void HandleImuMessage(int trajectory_id, const std::string& sensor_id,
                        const sensor_msgs::Imu::ConstPtr& msg);
  void HandleLaserScanMessage(int trajectory_id, const std::string& sensor_id,
                              const sensor_msgs::LaserScan::ConstPtr& msg);
  void HandleMultiEchoLaserScanMessage(
      int trajectory_id, const std::string& sensor_id,
      const sensor_msgs::MultiEchoLaserScan::ConstPtr& msg);
  void HandlePointCloud2Message(int trajectory_id, const std::string& sensor_id,
                                const sensor_msgs::PointCloud2::ConstPtr& msg);

  void HandleInitialPoseMessage(
      const geometry_msgs::PoseWithCovarianceStamped::ConstPtr& msg);

  // Serializes the complete Node state.
  void SerializeState(const std::string& filename,
                      const bool include_unfinished_submaps);

  // Loads a serialized SLAM state from a .pbstream file.
  void LoadState(const std::string& state_filename, bool load_frozen_state);

  ::ros::NodeHandle* node_handle();

 private:
  struct Subscriber {
    ::ros::Subscriber subscriber;

    // ::ros::Subscriber::getTopic() does not necessarily return the same
    // std::string
    // it was given in its constructor. Since we rely on the topic name as the
    // unique identifier of a subscriber, we remember it ourselves.
    std::string topic;
  };

  bool HandleSubmapQuery(
      cartographer_ros_msgs::SubmapQuery::Request& request,
      cartographer_ros_msgs::SubmapQuery::Response& response);
  bool HandleTrajectoryQuery(
      ::cartographer_ros_msgs::TrajectoryQuery::Request& request,
      ::cartographer_ros_msgs::TrajectoryQuery::Response& response);
  bool HandleStartTrajectory(
      cartographer_ros_msgs::StartTrajectory::Request& request,
      cartographer_ros_msgs::StartTrajectory::Response& response);
  bool StartTrajectoryDetail(
      cartographer_ros_msgs::StartTrajectory::Request& request,
      cartographer_ros_msgs::StartTrajectory::Response& response);
  bool HandleFinishTrajectory(
      cartographer_ros_msgs::FinishTrajectory::Request& request,
      cartographer_ros_msgs::FinishTrajectory::Response& response);
  bool FinishTrajectoryDetail(
      cartographer_ros_msgs::FinishTrajectory::Request& request,
      cartographer_ros_msgs::FinishTrajectory::Response& response);
  bool HandleWriteState(cartographer_ros_msgs::WriteState::Request& request,
                        cartographer_ros_msgs::WriteState::Response& response);
  bool WriteStateDetail(cartographer_ros_msgs::WriteState::Request& request,
                        cartographer_ros_msgs::WriteState::Response& response);
  bool HandleUpdateState(cartographer_ros_msgs::WriteState::Request& request,
                         cartographer_ros_msgs::WriteState::Response& response);
  bool UpdateStateDetail(
      cartographer_ros_msgs::WriteState::Request& request,
      cartographer_ros_msgs::WriteState::Response& response);
  bool HandleGetTrajectoryStates(
      ::cartographer_ros_msgs::GetTrajectoryStates::Request& request,
      ::cartographer_ros_msgs::GetTrajectoryStates::Response& response);
  bool HandleReadMetrics(
      cartographer_ros_msgs::ReadMetrics::Request& request,
      cartographer_ros_msgs::ReadMetrics::Response& response);
  bool HandleUpdatePatchState(cartographer_ros_msgs::WriteState::Request& request,
      cartographer_ros_msgs::WriteState::Response& response);
  bool HandleLoadTrajectory(
      cartographer_ros_msgs::LoadTrajectory::Request& request,
      cartographer_ros_msgs::LoadTrajectory::Response& response);
  bool LoadTrajectoryDetail(
      cartographer_ros_msgs::LoadTrajectory::Request& request,
      cartographer_ros_msgs::LoadTrajectory::Response& response);
  bool HandleDeleteTrajectory(
      cartographer_ros_msgs::DeleteTrajectory::Request& request,
      cartographer_ros_msgs::DeleteTrajectory::Response& response);
  bool DeleteTrajectoryDetail(
      cartographer_ros_msgs::DeleteTrajectory::Request& request,
      cartographer_ros_msgs::DeleteTrajectory::Response& response);
  bool HandleLocalizeTrajectory(
      cartographer_ros_msgs::LocalizeTrajectory::Request& request,
      cartographer_ros_msgs::LocalizeTrajectory::Response& response);
  bool LocalizeTrajectoryDetail(
      cartographer_ros_msgs::LocalizeTrajectory::Request& request,
      cartographer_ros_msgs::LocalizeTrajectory::Response& response);
  bool HandleResetTrajectory(
      cartographer_ros_msgs::ResetTrajectory::Request& request,
      cartographer_ros_msgs::ResetTrajectory::Response& response);
  bool HandleResetRobotPose(
      cartographer_ros_msgs::ResetRobotPose::Request& request,
      cartographer_ros_msgs::ResetRobotPose::Response& response);
  bool HandleUpdateTrajectory(
      cartographer_ros_msgs::LocalizeTrajectory::Request& request,
      cartographer_ros_msgs::LocalizeTrajectory::Response& response);
  bool HandleSetTrajectoryStates(
      ::cartographer_ros_msgs::SetTrajectoryStates::Request& request,
      ::cartographer_ros_msgs::SetTrajectoryStates::Response& response);
  bool FinishAndDeleteTrajectory(std::string currentTrajectoryId);
  bool FinishAndSaveTrajectory(std::string currentTrajectoryId);
  bool LoadTrajectory(std::string mapTrajectoryId);
  bool StartNavigation(std::string configuration_directory, 
    std::string configuration_basename, std::string trajectory_id, bool use_initial_pose,
    const geometry_msgs::Pose initial_pose);
  bool ResetRobotPose(std::string configuration_directory, 
    std::string configuration_basename, std::string trajectory_id, bool use_initial_pose,
    const geometry_msgs::Pose initial_pose);
  bool StartUpdateMap(std::string configuration_directory,
    std::string configuration_basename, std::string trajectory_id_name, bool use_initial_pose,
    const geometry_msgs::Pose initial_pose);
  bool FinishNavigation(std::string trajectory_id);
  bool UpdateAndSaveTrajectory(std::string trajectory_id);
  bool UpdatePatchTrajectory(std::string trajectory_id);


  // Returns the set of SensorIds expected for a trajectory.
  // 'SensorId::id' is the expected ROS topic name.
  std::set<::cartographer::mapping::TrajectoryBuilderInterface::SensorId>
  ComputeExpectedSensorIds(const TrajectoryOptions& options) const;
  int AddTrajectory(const TrajectoryOptions& options);
  void LaunchSubscribers(const TrajectoryOptions& options, int trajectory_id);
  void PublishSubmapList(const ::ros::WallTimerEvent& timer_event);
  void AddExtrapolator(int trajectory_id, const TrajectoryOptions& options);
  void AddSensorSamplers(int trajectory_id, const TrajectoryOptions& options);
  void PublishLocalTrajectoryData(const ::ros::TimerEvent& timer_event);
  void PublishTrajectoryNodeList(const ::ros::WallTimerEvent& timer_event);
  void PublishLandmarkPosesList(const ::ros::WallTimerEvent& timer_event);
  void PublishConstraintList(const ::ros::WallTimerEvent& timer_event);
  bool ValidateTrajectoryOptions(const TrajectoryOptions& options);
  bool ValidateTopicNames(const TrajectoryOptions& options);
  cartographer_ros_msgs::StatusResponse FinishTrajectoryUnderLock(
      int trajectory_id) EXCLUSIVE_LOCKS_REQUIRED(mutex_);
  void MaybeWarnAboutTopicMismatch(const ::ros::WallTimerEvent&);

  int AddTrajectoryWithId(const int trajectory_id,
                          const TrajectoryOptions& options);
  cartographer_ros_msgs::StatusResponse LoadTrajectoryUnderLock(
      int trajectory_id, std::string state_filename, uint8_t state)
      EXCLUSIVE_LOCKS_REQUIRED(mutex_);
  cartographer_ros_msgs::StatusResponse DeleteTrajectoryUnderLock(
      int trajectory_id) EXCLUSIVE_LOCKS_REQUIRED(mutex_);
  cartographer_ros_msgs::StatusResponse LocalizeTrajectoryUnderLock(
      int trajectory_id, bool use_initial_pose,
      const geometry_msgs::Pose initial_pose) EXCLUSIVE_LOCKS_REQUIRED(mutex_);
  void SetTrajectoryTypeWithId(std::string type, int trajectory_id);
  void RegisterClientIdForTrajectory(int trajectory_id, std::string trajectory_name);
  void StartRelocalizeRobot();

  /*---------------------------------------------------------------------/
  /       UPDATE TIMER                                                   /                    
  /---------------------------------------------------------------------*/
  void UpdateAndSaveMapTimer();

  // Helper function for service handlers that need to check trajectory states.
  cartographer_ros_msgs::StatusResponse TrajectoryStateToStatus(
      int trajectory_id,
      const std::set<
          cartographer::mapping::PoseGraphInterface::TrajectoryState>&
          valid_states);

  const NodeOptions node_options_;

  tf2_ros::TransformBroadcaster tf_broadcaster_;

  absl::Mutex mutex_;
  std::unique_ptr<cartographer_ros::metrics::FamilyFactory> metrics_registry_;
  MapBuilderBridge map_builder_bridge_ GUARDED_BY(mutex_);

  ::ros::NodeHandle node_handle_;
  ::ros::Publisher submap_list_publisher_;
  ::ros::Publisher trajectory_node_list_publisher_;
  ::ros::Publisher landmark_poses_list_publisher_;
  ::ros::Publisher constraint_list_publisher_;
  ::ros::Publisher tracked_pose_publisher_;
  // These ros::ServiceServers need to live for the lifetime of the node.
  std::vector<::ros::ServiceServer> service_servers_;
  ::ros::Publisher scan_matched_point_cloud_publisher_;
  ::ros::Publisher landmark_poses_text_list_publisher_;
  ::ros::Publisher working_state_publisher_;
  ::ros::Subscriber initial_pose_subscriber_;

  absl::Mutex imu_mutex_;
  absl::Mutex odom_mutex_;
  absl::Mutex relocalization_mutex_;

  struct TrajectorySensorSamplers {
    TrajectorySensorSamplers(const double rangefinder_sampling_ratio,
                             const double odometry_sampling_ratio,
                             const double fixed_frame_pose_sampling_ratio,
                             const double imu_sampling_ratio,
                             const double landmark_sampling_ratio)
        : rangefinder_sampler(rangefinder_sampling_ratio),
          odometry_sampler(odometry_sampling_ratio),
          fixed_frame_pose_sampler(fixed_frame_pose_sampling_ratio),
          imu_sampler(imu_sampling_ratio),
          landmark_sampler(landmark_sampling_ratio) {}

    ::cartographer::common::FixedRatioSampler rangefinder_sampler;
    ::cartographer::common::FixedRatioSampler odometry_sampler;
    ::cartographer::common::FixedRatioSampler fixed_frame_pose_sampler;
    ::cartographer::common::FixedRatioSampler imu_sampler;
    ::cartographer::common::FixedRatioSampler landmark_sampler;
  };

  // These are keyed with 'trajectory_id'.
  std::map<int, ::cartographer::mapping::PoseExtrapolator> extrapolators_;
  std::map<int, ::ros::Time> last_published_tf_stamps_;
  std::unordered_map<int, TrajectorySensorSamplers> sensor_samplers_;
  std::unordered_map<int, std::vector<Subscriber>> subscribers_;
  std::unordered_set<std::string> subscribed_topics_;
  std::unordered_set<int> trajectories_scheduled_for_finish_;

  // We have to keep the timer handles of ::ros::WallTimers around, otherwise
  // they do not fire.
  std::vector<::ros::WallTimer> wall_timers_;

  // The timer for publishing local trajectory data (i.e. pose transforms and
  // range data point clouds) is a regular timer which is not triggered when
  // simulation time is standing still. This prevents overflowing the transform
  // listener buffer by publishing the same transforms over and over again.
  ::ros::Timer publish_local_trajectory_data_timer_;

  std::string temp_trajectory_type = "";
  TrajectoryType current_trajectory_type = TrajectoryType::IDLE;
  TrajectoryType scheduled_trajectory_type = TrajectoryType::IDLE;
  ::cartographer::transform::Rigid3d current_tracking_to_map;
  ::cartographer::transform::Rigid3d smooth_tracking_to_map;
  ::cartographer::transform::Rigid3d last_tracking_to_map;
  std::map<std::string, int> trajectory_id_toint;
  std::string last_map_trajectory_id_name;

  int last_trajectory_id = 0;  // slam or navigation
  std::string last_trajectory_id_name;
  bool is_service_done = true;
  std::thread* start_relocalize_timer_thread_;
  bool is_start_robot_relocalizaton = false;
  cartographer_ros_msgs::LocalizeTrajectory::Request relocalization_request;

  std::thread* update_map_timer_thread_;

  ros::Time last_localization_time = ros::Time(0);
  ros::Time last_reset_time = ros::Time(0);
  tf2_ros::Buffer* tf_buffer_node_;
  ::cartographer_ros_msgs::WorkingState current_working_state;
  struct qr_data{

      qr_data(double qr_x, double qr_y, double qr_yaw, ros::Time qr_time)
      : x(qr_x),
        y(qr_y),
        yaw(qr_yaw),
        time(qr_time){
        }

      double x;
      double y;
      double yaw;
      ros::Time time;
  };

  std::deque<qr_data> qr_msgs;
};

}  // namespace cartographer_ros

#endif  // CARTOGRAPHER_ROS_CARTOGRAPHER_ROS_NODE_H
