#!/usr/bin/env python3
# coding:utf-8

# 上面指定编码utf-8，使python能够识别中文

# 加载必需模块，注意service模块的加载方式，from 包名.srv import *
# 其中srv指的是在包根目录下的srv文件夹，也即srv模块
import rospy
import socket,sys
from time import sleep

from std_msgs.msg import Float64
from std_msgs.msg import Int32
from std_msgs.msg import String

from tf_conversions import transformations
from math import pi
import tf
import hashlib
import os
import json
import yaml
from nav_msgs.msg import Odometry

linear_x, angular_z = 0.0, 0.0

class RobotServer:
	def __init__(self):
		print ("init socket_server")
		self._odom_sub = rospy.Subscriber("/odom", Odometry, self.odom_callback)
		self.tf_listener = tf.TransformListener()
		try:
			self.tf_listener.waitForTransform('/map', '/base_link', rospy.Time(), rospy.Duration(1.0))
		except (tf.Exception, tf.ConnectivityException, tf.LookupException):
			# print('tf1 init error')
			return

	def odom_callback(self, odom):
		#rospy.loginfo("odom data:{}" .format(odom.twist.twist.linear.x))               
		global linear_x
		global angular_z
		linear_x = round(odom.twist.twist.linear.x, 2)
		angular_z = round(odom.twist.twist.angular.z, 2)

	def get_pos(self):
		try:
			(trans, rot) = self.tf_listener.lookupTransform('/map', '/base_link', rospy.Time())
		except (tf.LookupException, tf.ConnectivityException, tf.ExtrapolationException):
			# rospy.loginfo("tf1 Error")
			return None
		euler = transformations.euler_from_quaternion(rot)
		#print euler[2] / pi * 180

		x = round(trans[0], 2)
		y = round(trans[1], 2)
		th = round(euler[2], 2)

		return (x, y, th, linear_x, angular_z)

	def get_filemd5(self, filename):
		if not os.path.isfile(filename):
			return
		myhash = hashlib.md5()
		f = open(filename, 'rb')
		while True:
			b = f.read(8096)
			if not b:
				break
			myhash.update(b)
		f.close()
		return myhash.hexdigest()

if __name__ == "__main__":
	
	# 初始化节点，命名为 "socket_server"
	rospy.init_node("socket_server", anonymous=True)
	# 阻塞程序结束
	# rospy.spin()

	addr=('<broadcast>',6209)
	s=socket.socket(socket.AF_INET,socket.SOCK_DGRAM)
	s.setsockopt(socket.SOL_SOCKET,socket.SO_BROADCAST,1)

	host_name = socket.gethostname()
	print ("socket_server host_name:",host_name)

	filepath = '/home/reeman/data/maps/default.pgm'
	robot = RobotServer()
	print ("socket_server map_name",robot.get_filemd5(filepath))
	map_name = robot.get_filemd5(filepath)

	print("--------server_socket allow work!!!---------")
	r = rospy.Rate(5)
	while not rospy.is_shutdown():
		try:
			data = {"hn":host_name, "mn": map_name, "xyz": robot.get_pos()}
			# print(data)
			# num = num + 1
			s.sendto(json.dumps(data).encode(),addr)
			# print('sendto client num:', num)
			# rev_data=s.recvfrom(1024)
			# if not rev_data:
			# 	break
			# print "I'm here: ",rev_data
		except Exception as e:
			print(e)
		r.sleep()
	s.close()