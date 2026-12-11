#!/usr/bin/env python3
# coding:utf-8

# 上面指定编码utf-8，使python能够识别中文

# 加载必需模块，注意service模块的加载方式，from 包名.srv import *
# 其中srv指的是在包根目录下的srv文件夹，也即srv模块
import rospy
import socket,traceback,sys
from time import sleep

import json
import hashlib
import os
from tf_conversions import transformations
from math import pi
import tf
import math
from std_msgs.msg import Float64
from std_msgs.msg import Int32
from std_msgs.msg import String
import yaml
from people_msgs.msg import People 
from people_msgs.msg import Person
from nav_msgs.msg import Odometry

class RobotClient:

	def __init__(self):
		print ("init socket_client")
		self.pub2 = rospy.Publisher('/people', People , queue_size=10)
		self.sub1 = rospy.Subscriber('/robot_cost', String, self.callback)
		self.messg = None

		self.tf_listener = tf.TransformListener()
		try:
			self.tf_listener.waitForTransform('/map', '/base_link', rospy.Time(), rospy.Duration(1.0))
		except (tf.Exception, tf.ConnectivityException, tf.LookupException):
			# print('tf2 init error')
			return

	def callback(self, data):
		self.messg = data.data
		# rospy.loginfo(rospy.get_caller_id() + "I heard %s", data.data)
	  
	def get_filemd5(self,filename):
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

	def get_pos(self):
		try:
			(trans, rot) = self.tf_listener.lookupTransform('/map', '/base_link', rospy.Time())
		except (tf.LookupException, tf.ConnectivityException, tf.ExtrapolationException):
			# rospy.loginfo("tf2 Error")
			return None
		euler = transformations.euler_from_quaternion(rot)
		#print euler[2] / pi * 180

		x = trans[0]
		y = trans[1]
		th = euler[2] / pi * 180
		return (x, y, th)

	def get_distance(self,x0, y0, x1, y1):
		return math.sqrt(math.pow(x0-x1,2)+math.pow(y0-y1,2))

if __name__ == "__main__":

	# 初始化节点，命名为 "esp_client"
	rospy.init_node("esp_client", anonymous=True)
	robot = RobotClient()
	people_msg = People()
	people_msg.header.frame_id = "map"

	print("--------client_esp allow work!!!---------")
	r = rospy.Rate(10)
	while not rospy.is_shutdown():
		try:
			message = robot.messg
			if message!=None:
				if (len(people_msg.people)>4):
					rospy.logerror("robot nums out 4")
					continue
				list1 = message.split(',')
				if len(list1) == 6:
					x0 = float(list1[0])
					y0 = float(list1[1])
					z0 = float(list1[2])
					v0 = float(list1[3])
					n0 = list1[4]
					c0 = float(list1[5])                 
					for i in people_msg.people:
						if n0 == i.name:
							people_msg.people.remove(i)
							continue
					p1 = Person()
					p1.position.x = x0
					p1.position.y = y0
					p1.velocity.x = v0*math.cos(z0)
					p1.velocity.y = v0*math.sin(z0)
					p1.reliability = rospy.Time.now().to_sec()
					p1.name= n0
					p1.covar= c0
					people_msg.people.append(p1)
					robot.messg = None						
                                        
			else:
				for ii in people_msg.people:
					if(rospy.Time.now().to_sec()-ii.reliability>2):
						people_msg.people.remove(ii)
				people_msg.header.stamp = rospy.Time.now()
				robot.pub2.publish(people_msg)
		except:
			print("recv except0")
		r.sleep()
