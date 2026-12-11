;; Auto-generated. Do not edit!


(when (boundp 'driver_msgs::BatteryInfo)
  (if (not (find-package "DRIVER_MSGS"))
    (make-package "DRIVER_MSGS"))
  (shadow 'BatteryInfo (find-package "DRIVER_MSGS")))
(unless (find-package "DRIVER_MSGS::BATTERYINFO")
  (make-package "DRIVER_MSGS::BATTERYINFO"))

(in-package "ROS")
;;//! \htmlinclude BatteryInfo.msg.html


(defclass driver_msgs::BatteryInfo
  :super ros::object
  :slots (_manufacturer _nominal_voltage _temperature _cycle_times _rated_capacity _full_capacity _capacity _battery_health ))

(defmethod driver_msgs::BatteryInfo
  (:init
   (&key
    ((:manufacturer __manufacturer) "")
    ((:nominal_voltage __nominal_voltage) 0)
    ((:temperature __temperature) 0)
    ((:cycle_times __cycle_times) 0)
    ((:rated_capacity __rated_capacity) 0)
    ((:full_capacity __full_capacity) 0)
    ((:capacity __capacity) 0)
    ((:battery_health __battery_health) 0)
    )
   (send-super :init)
   (setq _manufacturer (string __manufacturer))
   (setq _nominal_voltage (round __nominal_voltage))
   (setq _temperature (round __temperature))
   (setq _cycle_times (round __cycle_times))
   (setq _rated_capacity (round __rated_capacity))
   (setq _full_capacity (round __full_capacity))
   (setq _capacity (round __capacity))
   (setq _battery_health (round __battery_health))
   self)
  (:manufacturer
   (&optional __manufacturer)
   (if __manufacturer (setq _manufacturer __manufacturer)) _manufacturer)
  (:nominal_voltage
   (&optional __nominal_voltage)
   (if __nominal_voltage (setq _nominal_voltage __nominal_voltage)) _nominal_voltage)
  (:temperature
   (&optional __temperature)
   (if __temperature (setq _temperature __temperature)) _temperature)
  (:cycle_times
   (&optional __cycle_times)
   (if __cycle_times (setq _cycle_times __cycle_times)) _cycle_times)
  (:rated_capacity
   (&optional __rated_capacity)
   (if __rated_capacity (setq _rated_capacity __rated_capacity)) _rated_capacity)
  (:full_capacity
   (&optional __full_capacity)
   (if __full_capacity (setq _full_capacity __full_capacity)) _full_capacity)
  (:capacity
   (&optional __capacity)
   (if __capacity (setq _capacity __capacity)) _capacity)
  (:battery_health
   (&optional __battery_health)
   (if __battery_health (setq _battery_health __battery_health)) _battery_health)
  (:serialization-length
   ()
   (+
    ;; string _manufacturer
    4 (length _manufacturer)
    ;; uint16 _nominal_voltage
    2
    ;; int16 _temperature
    2
    ;; uint16 _cycle_times
    2
    ;; uint16 _rated_capacity
    2
    ;; uint16 _full_capacity
    2
    ;; uint16 _capacity
    2
    ;; uint8 _battery_health
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _manufacturer
       (write-long (length _manufacturer) s) (princ _manufacturer s)
     ;; uint16 _nominal_voltage
       (write-word _nominal_voltage s)
     ;; int16 _temperature
       (write-word _temperature s)
     ;; uint16 _cycle_times
       (write-word _cycle_times s)
     ;; uint16 _rated_capacity
       (write-word _rated_capacity s)
     ;; uint16 _full_capacity
       (write-word _full_capacity s)
     ;; uint16 _capacity
       (write-word _capacity s)
     ;; uint8 _battery_health
       (write-byte _battery_health s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _manufacturer
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _manufacturer (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; uint16 _nominal_voltage
     (setq _nominal_voltage (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; int16 _temperature
     (setq _temperature (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _cycle_times
     (setq _cycle_times (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _rated_capacity
     (setq _rated_capacity (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _full_capacity
     (setq _full_capacity (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _capacity
     (setq _capacity (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint8 _battery_health
     (setq _battery_health (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get driver_msgs::BatteryInfo :md5sum-) "694394c81cb07480f2a1a1db1d6678b5")
(setf (get driver_msgs::BatteryInfo :datatype-) "driver_msgs/BatteryInfo")
(setf (get driver_msgs::BatteryInfo :definition-)
      "string manufacturer
uint16 nominal_voltage
int16 temperature
uint16 cycle_times
uint16 rated_capacity
uint16 full_capacity
uint16 capacity
uint8 battery_health
")



(provide :driver_msgs/BatteryInfo "694394c81cb07480f2a1a1db1d6678b5")


