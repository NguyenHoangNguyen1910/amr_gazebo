#!/usr/bin/env python3
# encoding: utf-8

import os
import rospy
import roslaunch

launch = None
uuid = None
dependencies = ['ros-noetic-rgbd-launch',
                'ros-noetic-libuvc-camera',
                'ros-noetic-libuvc-ros'
                ]
devices = ['/dev/astra_mini_s', '/dev/dabai', '/dev/dabai_max', '/dev/astra_mini_s_pro']

def checkDependency(dep):
    installed = False
    lines = os.popen('dpkg -s ' + dep).readlines()
    for line in lines:
        if line.startswith('Status: install ok installed'):
            installed = True
            break
    if installed:
        rospy.loginfo(dep + ' installed.')
    else:
        rospy.logerr(dep + ' not installed')
    return installed

def checkDevice(dev):
    installed = False
    lines = os.popen('ls ' + dev).readlines()
    for line in lines:
        if line.startswith(dev):
            installed = True
            break
    if installed:
        rospy.loginfo(dev + ' installed.')
    else:
        rospy.logerr(dev + ' not installed')
    return installed


def check():
    deps_all_installed = True
    devs_all_installed = True
    for dep in dependencies:
        if not checkDependency(dep):
            deps_all_installed = False
    for dev in devices:
        if not checkDevice(dev):
            devs_all_installed = False
        else:
            devs_all_installed = True
            break;
    return deps_all_installed and devs_all_installed


def run():
    global launch, uuid
    # launch = roslaunch.parent.ROSLaunchParent(uuid, roslaunch_3d)
    rospy.loginfo("launch 3d camera ....")
    launch.start()
    pass


def main():
    global launch, uuid, d3cam
    rospy.init_node('point_cloud_d3', anonymous=True)

    d3cam = rospy.get_param("~d3cam", "nouse")
    point_str = "pointcloud_"+d3cam+".launch"
    if d3cam=="nouse":
        return

    rospy.loginfo("point_cloud_d3 d3cam: %s", point_str)
    rospy.loginfo(point_str)
    uuid = roslaunch.rlutil.get_or_generate_uuid(None, False)
    roslaunch.configure_logging(uuid)
    roslaunch_3d = roslaunch.rlutil.resolve_launch_arguments(['yoyo_bringup', point_str])
    launch = roslaunch.parent.ROSLaunchParent(uuid, roslaunch_3d)
    if check():
        run()
        rospy.spin()


if __name__ == '__main__':
    main()
