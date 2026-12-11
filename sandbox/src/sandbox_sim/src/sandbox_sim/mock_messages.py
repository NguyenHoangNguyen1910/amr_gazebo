"""Construct ROS messages from the Mock drive and sensor models."""
import math
import random

from geometry_msgs.msg import Quaternion
from nav_msgs.msg import Odometry
from sensor_msgs.msg import Imu, JointState, LaserScan

from sandbox_sim.mock_map import raycast


def yaw_to_quaternion(yaw):
    q = Quaternion()
    q.x = 0.0
    q.y = 0.0
    q.z = math.sin(yaw * 0.5)
    q.w = math.cos(yaw * 0.5)
    return q


def odometry_messages(drive, stamp, frames, joints, vl, vr):
    odom = Odometry()
    odom.header.stamp = stamp
    odom.header.frame_id = frames["odom"]
    odom.child_frame_id = frames["base"]
    odom.pose.pose.position.x = drive.x
    odom.pose.pose.position.y = drive.y
    odom.pose.pose.orientation = yaw_to_quaternion(drive.yaw)
    odom.twist.twist.linear.x = drive.vx
    odom.twist.twist.angular.z = drive.wz

    odom.pose.covariance[0] = 1e-6
    odom.pose.covariance[7] = 1e-6
    odom.pose.covariance[14] = 1e6
    odom.pose.covariance[21] = 1e6
    odom.pose.covariance[28] = 1e6
    odom.pose.covariance[35] = 1e-6

    odom.twist.covariance[0] = 1e-6
    odom.twist.covariance[7] = 1e-6
    odom.twist.covariance[14] = 1e6
    odom.twist.covariance[21] = 1e6
    odom.twist.covariance[28] = 1e6
    odom.twist.covariance[35] = 1e-3
    js = JointState()
    js.header.stamp = stamp
    js.name = joints
    js.position = [drive.wheel_left_pos, drive.wheel_right_pos]
    js.velocity = [vl, vr]
    return odom, js


def imu_message(drive, stamp, settings):
    yaw_noise = settings["imu_yaw_noise_std"]
    wz_noise = settings["imu_wz_noise_std"]
    wz_bias = settings["imu_wz_bias"]
    gravity = settings["gravity_z"]
    imu = Imu()
    imu.header.stamp = stamp
    imu.header.frame_id = settings["frames"]["imu"]
    yaw_meas = drive.yaw + (random.gauss(0.0, yaw_noise) if yaw_noise > 0.0 else 0.0)
    wz_meas = drive.wz + wz_bias + (random.gauss(0.0, wz_noise) if wz_noise > 0.0 else 0.0)
    imu.orientation = yaw_to_quaternion(yaw_meas)
    imu.angular_velocity.z = wz_meas
    if gravity != 0.0:
        imu.linear_acceleration.x = drive.last_ax
        imu.linear_acceleration.z = gravity
    return imu


def scan_message(drive, stamp, grid, noise, frame_id, offset_x, angle_min, angle_max, num_rays, rmin, rmax, scan_time):
    scan = LaserScan()
    scan.header.stamp = stamp
    scan.header.frame_id = frame_id
    scan.angle_min = angle_min
    scan.angle_max = angle_max
    scan.angle_increment = (angle_max - angle_min) / (num_rays - 1)
    scan.scan_time = scan_time
    scan.time_increment = scan_time / num_rays
    scan.range_min = rmin
    scan.range_max = rmax

    ox = drive.x + offset_x * math.cos(drive.yaw)
    oy = drive.y + offset_x * math.sin(drive.yaw)

    ranges = []
    intensities = []
    for i in range(num_rays):
        angle = drive.yaw + angle_min + i * scan.angle_increment
        dx = math.cos(angle)
        dy = math.sin(angle)
        best = raycast(grid, ox, oy, dx, dy, rmin, rmax)
        if best < rmax:
            if noise > 0.0:
                best = max(rmin, min(rmax, best + random.gauss(0.0, noise)))
            ranges.append(best)
            intensities.append(100.0)
        else:
            ranges.append(float("inf"))
            intensities.append(0.0)

    scan.ranges = ranges
    scan.intensities = intensities
    return scan
