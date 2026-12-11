;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::AgvLineList)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'AgvLineList (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::AGVLINELIST")
  (make-package "YOYO_MSGS::AGVLINELIST"))

(in-package "ROS")
;;//! \htmlinclude AgvLineList.msg.html


(defclass yoyo_msgs::AgvLineList
  :super ros::object
  :slots (_agvlines ))

(defmethod yoyo_msgs::AgvLineList
  (:init
   (&key
    ((:agvlines __agvlines) ())
    )
   (send-super :init)
   (setq _agvlines __agvlines)
   self)
  (:agvlines
   (&rest __agvlines)
   (if (keywordp (car __agvlines))
       (send* _agvlines __agvlines)
     (progn
       (if __agvlines (setq _agvlines (car __agvlines)))
       _agvlines)))
  (:serialization-length
   ()
   (+
    ;; yoyo_msgs/AgvLine[] _agvlines
    (apply #'+ (send-all _agvlines :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; yoyo_msgs/AgvLine[] _agvlines
     (write-long (length _agvlines) s)
     (dolist (elem _agvlines)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; yoyo_msgs/AgvLine[] _agvlines
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _agvlines (let (r) (dotimes (i n) (push (instance yoyo_msgs::AgvLine :init) r)) r))
     (dolist (elem- _agvlines)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(setf (get yoyo_msgs::AgvLineList :md5sum-) "d5ce0b4e6b8b729fca2ea24ebb9e5ca7")
(setf (get yoyo_msgs::AgvLineList :datatype-) "yoyo_msgs/AgvLineList")
(setf (get yoyo_msgs::AgvLineList :definition-)
      "# tag lines

AgvLine[] agvlines
================================================================================
MSG: yoyo_msgs/AgvLine
string start
float32 leftd
float32 rightd
string[] left
string[] right
string goal
string name
")



(provide :yoyo_msgs/AgvLineList "d5ce0b4e6b8b729fca2ea24ebb9e5ca7")


