;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::MakePlan)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'MakePlan (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::MAKEPLAN")
  (make-package "YOYO_MSGS::MAKEPLAN"))

(in-package "ROS")
;;//! \htmlinclude MakePlan.msg.html


(intern "*POINT*" (find-package "YOYO_MSGS::MAKEPLAN"))
(shadow '*POINT* (find-package "YOYO_MSGS::MAKEPLAN"))
(defconstant yoyo_msgs::MakePlan::*POINT* 0)
(intern "*DEFINED*" (find-package "YOYO_MSGS::MAKEPLAN"))
(shadow '*DEFINED* (find-package "YOYO_MSGS::MAKEPLAN"))
(defconstant yoyo_msgs::MakePlan::*DEFINED* 1)

(defun yoyo_msgs::MakePlan-to-symbol (const)
  (cond
        ((= const 0) 'yoyo_msgs::MakePlan::*POINT*)
        ((= const 1) 'yoyo_msgs::MakePlan::*DEFINED*)
        (t nil)))

(defclass yoyo_msgs::MakePlan
  :super ros::object
  :slots (_name _mode _tolerance _x _y _z ))

(defmethod yoyo_msgs::MakePlan
  (:init
   (&key
    ((:name __name) "")
    ((:mode __mode) 0)
    ((:tolerance __tolerance) 0.0)
    ((:x __x) 0.0)
    ((:y __y) 0.0)
    ((:z __z) 0.0)
    )
   (send-super :init)
   (setq _name (string __name))
   (setq _mode (round __mode))
   (setq _tolerance (float __tolerance))
   (setq _x (float __x))
   (setq _y (float __y))
   (setq _z (float __z))
   self)
  (:name
   (&optional __name)
   (if __name (setq _name __name)) _name)
  (:mode
   (&optional __mode)
   (if __mode (setq _mode __mode)) _mode)
  (:tolerance
   (&optional __tolerance)
   (if __tolerance (setq _tolerance __tolerance)) _tolerance)
  (:x
   (&optional __x)
   (if __x (setq _x __x)) _x)
  (:y
   (&optional __y)
   (if __y (setq _y __y)) _y)
  (:z
   (&optional __z)
   (if __z (setq _z __z)) _z)
  (:serialization-length
   ()
   (+
    ;; string _name
    4 (length _name)
    ;; int8 _mode
    1
    ;; float32 _tolerance
    4
    ;; float32 _x
    4
    ;; float32 _y
    4
    ;; float32 _z
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _name
       (write-long (length _name) s) (princ _name s)
     ;; int8 _mode
       (write-byte _mode s)
     ;; float32 _tolerance
       (sys::poke _tolerance (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _x
       (sys::poke _x (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _y
       (sys::poke _y (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _z
       (sys::poke _z (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; int8 _mode
     (setq _mode (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _mode 127) (setq _mode (- _mode 256)))
   ;; float32 _tolerance
     (setq _tolerance (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _x
     (setq _x (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _y
     (setq _y (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _z
     (setq _z (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get yoyo_msgs::MakePlan :md5sum-) "edbf2349d87863eff0b0f0a91606ec64")
(setf (get yoyo_msgs::MakePlan :datatype-) "yoyo_msgs/MakePlan")
(setf (get yoyo_msgs::MakePlan :definition-)
      "string name
int8 mode
float32 tolerance
float32 x
float32 y
float32 z

int8 POINT = 0
int8 DEFINED = 1
")



(provide :yoyo_msgs/MakePlan "edbf2349d87863eff0b0f0a91606ec64")


