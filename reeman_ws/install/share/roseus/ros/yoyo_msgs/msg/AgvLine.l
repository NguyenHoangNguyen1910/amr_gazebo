;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::AgvLine)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'AgvLine (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::AGVLINE")
  (make-package "YOYO_MSGS::AGVLINE"))

(in-package "ROS")
;;//! \htmlinclude AgvLine.msg.html


(defclass yoyo_msgs::AgvLine
  :super ros::object
  :slots (_start _leftd _rightd _left _right _goal _name ))

(defmethod yoyo_msgs::AgvLine
  (:init
   (&key
    ((:start __start) "")
    ((:leftd __leftd) 0.0)
    ((:rightd __rightd) 0.0)
    ((:left __left) (let (r) (dotimes (i 0) (push "" r)) r))
    ((:right __right) (let (r) (dotimes (i 0) (push "" r)) r))
    ((:goal __goal) "")
    ((:name __name) "")
    )
   (send-super :init)
   (setq _start (string __start))
   (setq _leftd (float __leftd))
   (setq _rightd (float __rightd))
   (setq _left __left)
   (setq _right __right)
   (setq _goal (string __goal))
   (setq _name (string __name))
   self)
  (:start
   (&optional __start)
   (if __start (setq _start __start)) _start)
  (:leftd
   (&optional __leftd)
   (if __leftd (setq _leftd __leftd)) _leftd)
  (:rightd
   (&optional __rightd)
   (if __rightd (setq _rightd __rightd)) _rightd)
  (:left
   (&optional __left)
   (if __left (setq _left __left)) _left)
  (:right
   (&optional __right)
   (if __right (setq _right __right)) _right)
  (:goal
   (&optional __goal)
   (if __goal (setq _goal __goal)) _goal)
  (:name
   (&optional __name)
   (if __name (setq _name __name)) _name)
  (:serialization-length
   ()
   (+
    ;; string _start
    4 (length _start)
    ;; float32 _leftd
    4
    ;; float32 _rightd
    4
    ;; string[] _left
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _left)) 4
    ;; string[] _right
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _right)) 4
    ;; string _goal
    4 (length _goal)
    ;; string _name
    4 (length _name)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _start
       (write-long (length _start) s) (princ _start s)
     ;; float32 _leftd
       (sys::poke _leftd (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _rightd
       (sys::poke _rightd (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; string[] _left
     (write-long (length _left) s)
     (dolist (elem _left)
       (write-long (length elem) s) (princ elem s)
       )
     ;; string[] _right
     (write-long (length _right) s)
     (dolist (elem _right)
       (write-long (length elem) s) (princ elem s)
       )
     ;; string _goal
       (write-long (length _goal) s) (princ _goal s)
     ;; string _name
       (write-long (length _name) s) (princ _name s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _start
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _start (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float32 _leftd
     (setq _leftd (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _rightd
     (setq _rightd (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; string[] _left
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _left (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _left i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;; string[] _right
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _right (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _right i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;; string _goal
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _goal (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get yoyo_msgs::AgvLine :md5sum-) "469b6b81814deb3c0656bd618be737d6")
(setf (get yoyo_msgs::AgvLine :datatype-) "yoyo_msgs/AgvLine")
(setf (get yoyo_msgs::AgvLine :definition-)
      "string start
float32 leftd
float32 rightd
string[] left
string[] right
string goal
string name
")



(provide :yoyo_msgs/AgvLine "469b6b81814deb3c0656bd618be737d6")


