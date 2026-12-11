;; Auto-generated. Do not edit!


(when (boundp 'socket_demo::socket_virt)
  (if (not (find-package "SOCKET_DEMO"))
    (make-package "SOCKET_DEMO"))
  (shadow 'socket_virt (find-package "SOCKET_DEMO")))
(unless (find-package "SOCKET_DEMO::SOCKET_VIRT")
  (make-package "SOCKET_DEMO::SOCKET_VIRT"))

(in-package "ROS")
;;//! \htmlinclude socket_virt.msg.html


(defclass socket_demo::socket_virt
  :super ros::object
  :slots (_x _y _z _d _n ))

(defmethod socket_demo::socket_virt
  (:init
   (&key
    ((:x __x) 0.0)
    ((:y __y) 0.0)
    ((:z __z) 0.0)
    ((:d __d) 0.0)
    ((:n __n) "")
    )
   (send-super :init)
   (setq _x (float __x))
   (setq _y (float __y))
   (setq _z (float __z))
   (setq _d (float __d))
   (setq _n (string __n))
   self)
  (:x
   (&optional __x)
   (if __x (setq _x __x)) _x)
  (:y
   (&optional __y)
   (if __y (setq _y __y)) _y)
  (:z
   (&optional __z)
   (if __z (setq _z __z)) _z)
  (:d
   (&optional __d)
   (if __d (setq _d __d)) _d)
  (:n
   (&optional __n)
   (if __n (setq _n __n)) _n)
  (:serialization-length
   ()
   (+
    ;; float32 _x
    4
    ;; float32 _y
    4
    ;; float32 _z
    4
    ;; float32 _d
    4
    ;; string _n
    4 (length _n)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float32 _x
       (sys::poke _x (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _y
       (sys::poke _y (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _z
       (sys::poke _z (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _d
       (sys::poke _d (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; string _n
       (write-long (length _n) s) (princ _n s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float32 _x
     (setq _x (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _y
     (setq _y (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _z
     (setq _z (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _d
     (setq _d (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; string _n
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _n (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get socket_demo::socket_virt :md5sum-) "a76c63f8c79da7f4da5bc2dc3b4a1259")
(setf (get socket_demo::socket_virt :datatype-) "socket_demo/socket_virt")
(setf (get socket_demo::socket_virt :definition-)
      "float32 x
float32 y
float32 z
float32 d
string  n
")



(provide :socket_demo/socket_virt "a76c63f8c79da7f4da5bc2dc3b4a1259")


