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
		self.tf_listener = tf.TransformListener()
		try:
			self.tf_listener.waitForTransform('/map', '/base_link', rospy.Time(), rospy.Duration(1.0))
		except (tf.Exception, tf.ConnectivityException, tf.LookupException):
			# print('tf2 init error')
			return
	  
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

		x = round(trans[0], 2)
		y = round(trans[1], 2)
		th = round(euler[2], 2)
		return (x, y, th)

	def get_distance(self,x0, y0, x1, y1):
		return math.sqrt(math.pow(x0-x1,2)+math.pow(y0-y1,2))

if __name__ == "__main__":

	# 初始化节点，命名为 "socket_client"
	rospy.init_node("socket_client", anonymous=True)
	pub1 = rospy.Publisher('/get_host_name', String, queue_size=1)
	pub2 = rospy.Publisher('/people', People , queue_size=10)

	curtype = 0 #0 default, 1 run, 2 stop

	# 阻塞程序结束
	# rospy.spin()

	host = ''
	port = 6209

	s =socket.socket(socket.AF_INET,socket.SOCK_DGRAM)
	s.setsockopt(socket.SOL_SOCKET,socket.SO_REUSEADDR,1)
	s.setsockopt(socket.SOL_SOCKET,socket.SO_BROADCAST,1)
	s.bind((host,port))

	host_name = socket.gethostname()

	filepath = '/home/reeman/data/maps/default.pgm'
	robot = RobotClient()
	
	map_name = robot.get_filemd5(filepath)
	tmp_host = host_name
	people_msg = People()
	people_msg.header.frame_id = "map"

	print("--------client_socket allow work!!!---------")
	# r = rospy.Rate(4)
	while not rospy.is_shutdown():
		try:
			message,addr = s.recvfrom(8192)
			data = json.loads(message.decode())
			if data['hn']!=host_name:

				if (len(people_msg.people)>4):
					rospy.logerror("robot nums out 4")
					continue
				if map_name==data['mn'] and data['xyz']!=None:
					pub1.publish(data['hn'])
					x0 = data['xyz'][0]
					y0 = data['xyz'][1]
					z0 = data['xyz'][2]
					n0 = data['hn']
                                            
					curpos = robot.get_pos()	
					if curpos!=None:
						x1 = curpos[0]
						y1 = curpos[1]
						z1 = curpos[2]
						distance = robot.get_distance(x0,y0,x1,y1)
						if (distance>2.5):
							continue

						for i in people_msg.people:
							if n0 == i.name:
								people_msg.people.remove(i)
								continue
						p1 = Person()
						p1.position.x = x0
						p1.position.y = y0
						p1.velocity.x = data['xyz'][3]*math.cos(z0/180*3.14159)
						p1.velocity.y = data['xyz'][3]*math.sin(z0/180*3.14159)
						p1.reliability = rospy.Time.now().to_sec()
						p1.name= n0

						if (abs(data['xyz'][3]) <= 0.01 and abs(data['xyz'][4]) <= 0.01):
							p1.covar= 0.03

						people_msg.people.append(p1)							
                                        
			else:
				for ii in people_msg.people:
					if(rospy.Time.now().to_sec()-ii.reliability>2):
						people_msg.people.remove(ii)
				# if(distance < 2.5):
				people_msg.header.stamp = rospy.Time.now()
				pub2.publish(people_msg)
		except Exception as e:
			print(e)
		# r.sleep()
	s.close()
