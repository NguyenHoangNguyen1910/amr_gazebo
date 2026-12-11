/*
 * Copyright 2017 The Cartographer Authors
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

#ifndef CARTOGRAPHER_MAPPING_KALMAN_POSE_EXTRAPOLATOR_H_
#define CARTOGRAPHER_MAPPING_KALMAN_POSE_EXTRAPOLATOR_H_

#include <deque>
#include <memory>

#include "cartographer/common/time.h"
#include "cartographer/mapping/imu_tracker.h"
#include "cartographer/mapping/pose_extrapolator_interface.h"
#include "cartographer/sensor/imu_data.h"
#include "cartographer/sensor/odometry_data.h"
#include "cartographer/transform/rigid_transform.h"

//okagv
#include "Eigen/Cholesky"
#include "Eigen/Core"
#include "cartographer/kalman_filter/gaussian_distribution.h"
#include "cartographer/kalman_filter/unscented_kalman_filter.h"
#include "cartographer/kalman_filter/proto/kalman_pose_extrapolator_options.pb.h"

namespace cartographer {
namespace mapping {

typedef Eigen::Matrix3d Pose2DCovariance;
typedef Eigen::Matrix<double,6,6> PoseCovariance;

// 带协方差的位姿
struct PoseAndCovariance {
  transform::Rigid3d pose;
  PoseCovariance covariance;
};

PoseAndCovariance operator*(const transform::Rigid3d& transform,
                            const PoseAndCovariance& pose_and_covariance);

// Projects a 3D pose covariance into a 2D pose covariance.
Pose2DCovariance Project2D(const PoseCovariance& embedded_covariance);

// Embeds a 2D pose covariance into a 3D pose covariance.
PoseCovariance Embed3D(const Pose2DCovariance& embedded_covariance,
                       double position_variance, double orientation_variance);

PoseCovariance BuildPoseCovariance(double translational_variance,
                                   double rotational_variance);

// Deserializes the 'proto_matrix' into a PoseCovariance.
//从proto中加载以及保存到proto

/*
PoseCovariance PoseCovarianceFromProtoMatrix(
    const sensor::proto::Matrix& proto_matrix);
*/

kalman_filter::proto::KalmanPoseExtrapolatorOptions CreateKalmanPoseExtrapolatorOptions(
    common::LuaParameterDictionary* parameter_dictionary);

// Keep poses for a certain duration to estimate linear and angular velocity.
// Uses the velocities to extrapolate motion. Uses IMU and/or odometry data if
// available to improve the extrapolation.
class KalmanPoseExtrapolator : public PoseExtrapolatorInterface {
 public:

  //okagv
    //系统的状态
  //这个枚举类型表示系统的 状态变量的下标 和 对应的状态变量的位数

  //从这个枚举变量我们可以看到，整个系统变量的维数为9维
  //分别为：xyz的位置 roll\pitch\yaw三个欧拉角 xyz三轴的速度
    enum {
    kMapPositionX = 0,
    kMapPositionY,
    kMapPositionZ,
    kMapOrientationX,
    kMapOrientationY,
    kMapOrientationZ,
    kMapVelocityX,
    kMapVelocityY,
    kMapVelocityZ,
    kDimension  // We terminate loops with this.
  };

  //kalman滤波器的预测方程的选择，2d预测方程，还是3d预测方程
  //如果车子在平面运动的话，那么只需要2d的预测方程就可以了，
  //但是如果要在整个空间中运动，就需要3d的预测方程
  enum class ModelFunction { k2D, k3D };

  using KalmanFilter = kalman_filter::UnscentedKalmanFilter<double, kDimension>;

  //定义状态变量
  using State = KalmanFilter::StateType;
  //定义协方差矩阵
  using StateCovariance = Eigen::Matrix<double, kDimension, kDimension>;
  //定义高斯分布
  using Distribution = kalman_filter::GaussianDistribution<double, kDimension>;

  explicit KalmanPoseExtrapolator(
         const kalman_filter::proto::KalmanPoseExtrapolatorOptions& options_,
         common::Duration pose_queue_duration,
         double imu_gravity_time_constant);

  KalmanPoseExtrapolator(const KalmanPoseExtrapolator&) = delete;
  KalmanPoseExtrapolator& operator=(const KalmanPoseExtrapolator&) = delete;

  /*
  static std::unique_ptr<KalmanPoseExtrapolator> InitializeWithImu(
      common::Duration pose_queue_duration, double imu_gravity_time_constant,
      const sensor::ImuData& imu_data);
      */

  // Returns the time of the last added pose or Time::min() if no pose was added
  // yet.
  common::Time GetLastPoseTime() const override;
  common::Time GetLastExtrapolatedTime() const override;

  void AddPose(common::Time time, const transform::Rigid3d& pose) override;
  void AddImuData(const sensor::ImuData& imu_data) override;
  void AddOdometryData(const sensor::OdometryData& odometry_data) override;
  transform::Rigid3d ExtrapolatePose(common::Time time) override;

  //3D 
  ExtrapolationResult ExtrapolatePosesWithGravity(
      const std::vector<common::Time>& times) override;

  // Returns the current gravity alignment estimate as a rotation from
  // the tracking frame into a gravity aligned frame.
  Eigen::Quaterniond EstimateGravityOrientation(common::Time time) override;

 private:
  void UpdateVelocitiesFromPoses();
  void TrimImuData();
  void TrimOdometryData();
  void AdvanceImuTracker(common::Time time, ImuTracker* imu_tracker); //const;
  Eigen::Quaterniond ExtrapolateRotation(common::Time time,
                                         ImuTracker* imu_tracker); //const;
  Eigen::Vector3d ExtrapolateTranslation(common::Time time);

  const common::Duration pose_queue_duration_;
  struct TimedPose {
    common::Time time;
    transform::Rigid3d pose;
  };
  std::deque<TimedPose> timed_pose_queue_;
  Eigen::Vector3d linear_velocity_from_poses_ = Eigen::Vector3d::Zero();
  Eigen::Vector3d angular_velocity_from_poses_ = Eigen::Vector3d::Zero();

  const double gravity_time_constant_;
  std::deque<sensor::ImuData> imu_data_;
  std::unique_ptr<ImuTracker> imu_tracker_;
  std::unique_ptr<ImuTracker> odometry_imu_tracker_;
  std::unique_ptr<ImuTracker> extrapolation_imu_tracker_;
  TimedPose cached_extrapolated_pose_;

  std::deque<sensor::OdometryData> odometry_data_;
  Eigen::Vector3d linear_velocity_from_odometry_ = Eigen::Vector3d::Zero();
  Eigen::Vector3d angular_velocity_from_odometry_ = Eigen::Vector3d::Zero();
  
  //okagv add for kalmanfilter
  public:
    // Sets 'pose' and 'covariance' to the mean and covariance of the belief at
  // 'time' which must be >= to the current time. Must not be nullptr.
  void GetPoseEstimateMeanAndCovariance(common::Time time,
                                        transform::Rigid3d* pose,
                                        PoseCovariance* covariance);
  // Updates from an IMU reading (in the IMU frame).
  void AddImuLinearAccelerationObservation(
      common::Time time, const Eigen::Vector3d& imu_linear_acceleration);
  void AddImuAngularVelocityObservation(
      common::Time time, const Eigen::Vector3d& imu_angular_velocity);
  // Updates from a pose estimate in the map frame.
  void AddPoseObservation(common::Time time, const transform::Rigid3d& pose,
                          const PoseCovariance& covariance);
  // Updates from a pose estimate in the odometer's map-like frame.
  void AddOdometerPoseObservation(common::Time time,
                                  const transform::Rigid3d& pose,
                                  const PoseCovariance& covariance);
  common::Time time() const { return time_; }
  // Returns the belief at the 'time' which must be >= to the current time.
  Distribution GetBelief(common::Time time);

  private:
  // Returns the distribution required to initialize the KalmanFilter.
  static Distribution KalmanFilterInit();
  // Build a model noise distribution (zero mean) for the given time delta.
  const Distribution BuildModelNoise(double delta_t) const;
  // Predict the state forward in time. This is a no-op if 'time' has not moved
  // forward.
  void Predict(common::Time time);
  // Computes a pose combining the given 'state' with the 'imu_tracker_'
  // orientation.
  transform::Rigid3d RigidFromState(const KalmanPoseExtrapolator::State& state);

  //okagv 
  const kalman_filter::proto::KalmanPoseExtrapolatorOptions options_;
  const ModelFunction model_function_; //滤波器预测函数 2D or 3D
  KalmanFilter kalman_filter_; //kalman滤波器

  //okagv
  common::Time time_; //上一次更新的时刻
  double last_angle;
  bool odom_missing = false;
};

}  // namespace mapping
}  // namespace cartographer

#endif  // CARTOGRAPHER_MAPPING_KALMAN_POSE_EXTRAPOLATOR_H_
