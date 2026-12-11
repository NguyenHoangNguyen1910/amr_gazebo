;; Auto-generated. Do not edit!


(when (boundp 'yoyo_msgs::FootPrint)
  (if (not (find-package "YOYO_MSGS"))
    (make-package "YOYO_MSGS"))
  (shadow 'FootPrint (find-package "YOYO_MSGS")))
(unless (find-package "YOYO_MSGS::FOOTPRINT")
  (make-package "YOYO_MSGS::FOOTPRINT"))

(in-package "ROS")
;;//! \htmlinclude FootPrint.msg.html


(defclass yoyo_msgs::FootPrint
  :super ros::object
  :slots (_length _width _x _y _d_x _d_y _inflation_radius ))

(defmethod yoyo_msgs::FootPrint
  (:init
   (&key
    ((:length __length) 0.0)
    ((:width __width) 0.0)
    ((:x __x) 0.0)
    ((:y __y) 0.0)
    ((:d_x __d_x) 0.0)
    ((:d_y __d_y) 0.0)
    ((:inflation_radius __inflation_radius) 0.0)
    )
   (send-super :init)
   (setq _length (float __length))
   (setq _width (float __width))
   (setq _x (float __x))
   (setq _y (float __y))
   (setq _d_x (float __d_x))
   (setq _d_y (float __d_y))
   (setq _inflation_radius (float __inflation_radius))
   self)
  (:length
   (&optional __length)
   (if __length (setq _length __length)) _length)
  (:width
   (&optional __width)
   (if __width (setq _width __width)) _width)
  (:x
   (&optional __x)
   (if __x (setq _x __x)) _x)
  (:y
   (&optional __y)
   (if __y (setq _y __y)) _y)
  (:d_x
   (&optional __d_x)
   (if __d_x (setq _d_x __d_x)) _d_x)
  (:d_y
   (&optional __d_y)
   (if __d_y (setq _d_y __d_y)) _d_y)
  (:inflation_radius
   (&optional __inflation_radius)
   (if __inflation_radius (setq _inflation_radius __inflation_radius)) _inflation_radius)
  (:serialization-length
   ()
   (+
    ;; float32 _length
    4
    ;; float32 _width
    4
    ;; float32 _x
    4
    ;; float32 _y
    4
    ;; float32 _d_x
    4
    ;; float32 _d_y
    4
    ;; float32 _inflation_radius
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float32 _length
       (sys::poke _length (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _width
       (sys::poke _width (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _x
       (sys::poke _x (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _y
       (sys::poke _y (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _d_x
       (sys::poke _d_x (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _d_y
       (sys::poke _d_y (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _inflation_radius
       (sys::poke _inflation_radius (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float32 _length
     (setq _length (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _width
     (setq _width (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _x
     (setq _x (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _y
     (setq _y (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _d_x
     (setq _d_x (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _d_y
     (setq _d_y (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _inflation_radius
     (setq _inflation_radius (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get yoyo_msgs::FootPrint :md5sum-) "36227096ed4e7876ed28904c6d6cefcb")
(setf (get yoyo_msgs::FootPrint :datatype-) "yoyo_msgs/FootPrint")
(setf (get yoyo_msgs::FootPrint :definition-)
      "float32 length
float32 width
float32 x
float32 y
float32 d_x
float32 d_y
float32 inflation_radius
")



(provide :yoyo_msgs/FootPrint "36227096ed4e7876ed28904c6d6cefcb")


