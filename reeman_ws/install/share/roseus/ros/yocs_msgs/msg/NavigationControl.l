;; Auto-generated. Do not edit!


(when (boundp 'yocs_msgs::NavigationControl)
  (if (not (find-package "YOCS_MSGS"))
    (make-package "YOCS_MSGS"))
  (shadow 'NavigationControl (find-package "YOCS_MSGS")))
(unless (find-package "YOCS_MSGS::NAVIGATIONCONTROL")
  (make-package "YOCS_MSGS::NAVIGATIONCONTROL"))

(in-package "ROS")
;;//! \htmlinclude NavigationControl.msg.html


(intern "*STOP*" (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(shadow '*STOP* (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(defconstant yocs_msgs::NavigationControl::*STOP* 0)
(intern "*START*" (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(shadow '*START* (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(defconstant yocs_msgs::NavigationControl::*START* 1)
(intern "*PAUSE*" (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(shadow '*PAUSE* (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(defconstant yocs_msgs::NavigationControl::*PAUSE* 2)
(intern "*RESUME*" (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(shadow '*RESUME* (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(defconstant yocs_msgs::NavigationControl::*RESUME* 3)
(intern "*POINT*" (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(shadow '*POINT* (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(defconstant yocs_msgs::NavigationControl::*POINT* 4)
(intern "*GOAL*" (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(shadow '*GOAL* (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(defconstant yocs_msgs::NavigationControl::*GOAL* 5)
(intern "*PATH*" (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(shadow '*PATH* (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(defconstant yocs_msgs::NavigationControl::*PATH* 6)
(intern "*PLAN*" (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(shadow '*PLAN* (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(defconstant yocs_msgs::NavigationControl::*PLAN* 7)
(intern "*LIST*" (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(shadow '*LIST* (find-package "YOCS_MSGS::NAVIGATIONCONTROL"))
(defconstant yocs_msgs::NavigationControl::*LIST* 8)

(defun yocs_msgs::NavigationControl-to-symbol (const)
  (cond
        ((= const 0) 'yocs_msgs::NavigationControl::*STOP*)
        ((= const 1) 'yocs_msgs::NavigationControl::*START*)
        ((= const 2) 'yocs_msgs::NavigationControl::*PAUSE*)
        ((= const 3) 'yocs_msgs::NavigationControl::*RESUME*)
        ((= const 4) 'yocs_msgs::NavigationControl::*POINT*)
        ((= const 5) 'yocs_msgs::NavigationControl::*GOAL*)
        ((= const 6) 'yocs_msgs::NavigationControl::*PATH*)
        ((= const 7) 'yocs_msgs::NavigationControl::*PLAN*)
        ((= const 8) 'yocs_msgs::NavigationControl::*LIST*)
        (t nil)))

(defclass yocs_msgs::NavigationControl
  :super ros::object
  :slots (_control _mode _x _y _z _goal_name _set_points ))

(defmethod yocs_msgs::NavigationControl
  (:init
   (&key
    ((:control __control) 0)
    ((:mode __mode) 0)
    ((:x __x) 0.0)
    ((:y __y) 0.0)
    ((:z __z) 0.0)
    ((:goal_name __goal_name) "")
    ((:set_points __set_points) "")
    )
   (send-super :init)
   (setq _control (round __control))
   (setq _mode (round __mode))
   (setq _x (float __x))
   (setq _y (float __y))
   (setq _z (float __z))
   (setq _goal_name (string __goal_name))
   (setq _set_points (string __set_points))
   self)
  (:control
   (&optional __control)
   (if __control (setq _control __control)) _control)
  (:mode
   (&optional __mode)
   (if __mode (setq _mode __mode)) _mode)
  (:x
   (&optional __x)
   (if __x (setq _x __x)) _x)
  (:y
   (&optional __y)
   (if __y (setq _y __y)) _y)
  (:z
   (&optional __z)
   (if __z (setq _z __z)) _z)
  (:goal_name
   (&optional __goal_name)
   (if __goal_name (setq _goal_name __goal_name)) _goal_name)
  (:set_points
   (&optional __set_points)
   (if __set_points (setq _set_points __set_points)) _set_points)
  (:serialization-length
   ()
   (+
    ;; int8 _control
    1
    ;; int8 _mode
    1
    ;; float32 _x
    4
    ;; float32 _y
    4
    ;; float32 _z
    4
    ;; string _goal_name
    4 (length _goal_name)
    ;; string _set_points
    4 (length _set_points)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int8 _control
       (write-byte _control s)
     ;; int8 _mode
       (write-byte _mode s)
     ;; float32 _x
       (sys::poke _x (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _y
       (sys::poke _y (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _z
       (sys::poke _z (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; string _goal_name
       (write-long (length _goal_name) s) (princ _goal_name s)
     ;; string _set_points
       (write-long (length _set_points) s) (princ _set_points s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int8 _control
     (setq _control (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _control 127) (setq _control (- _control 256)))
   ;; int8 _mode
     (setq _mode (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _mode 127) (setq _mode (- _mode 256)))
   ;; float32 _x
     (setq _x (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _y
     (setq _y (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _z
     (setq _z (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; string _goal_name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _goal_name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _set_points
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _set_points (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get yocs_msgs::NavigationControl :md5sum-) "17450c291664bb3e23e2d15e672a568a")
(setf (get yocs_msgs::NavigationControl :datatype-) "yocs_msgs/NavigationControl")
(setf (get yocs_msgs::NavigationControl :definition-)
      "# control the way point/trajectory navigation
int8 control
int8 mode

float32 x
float32 y
float32 z

int8 STOP  = 0
int8 START = 1
int8 PAUSE = 2
int8 RESUME = 3

int8 POINT = 4
int8 GOAL = 5
int8 PATH = 6
int8 PLAN = 7
int8 LIST = 8

# name of the way point(s) / trajectory to be execute
# leave empty, when stopping or pausing
string goal_name
string set_points
")



(provide :yocs_msgs/NavigationControl "17450c291664bb3e23e2d15e672a568a")


