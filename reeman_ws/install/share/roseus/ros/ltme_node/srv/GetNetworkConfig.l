;; Auto-generated. Do not edit!


(when (boundp 'ltme_node::GetNetworkConfig)
  (if (not (find-package "LTME_NODE"))
    (make-package "LTME_NODE"))
  (shadow 'GetNetworkConfig (find-package "LTME_NODE")))
(unless (find-package "LTME_NODE::GETNETWORKCONFIG")
  (make-package "LTME_NODE::GETNETWORKCONFIG"))
(unless (find-package "LTME_NODE::GETNETWORKCONFIGREQUEST")
  (make-package "LTME_NODE::GETNETWORKCONFIGREQUEST"))
(unless (find-package "LTME_NODE::GETNETWORKCONFIGRESPONSE")
  (make-package "LTME_NODE::GETNETWORKCONFIGRESPONSE"))

(in-package "ROS")





(defclass ltme_node::GetNetworkConfigRequest
  :super ros::object
  :slots ())

(defmethod ltme_node::GetNetworkConfigRequest
  (:init
   (&key
    )
   (send-super :init)
   self)
  (:serialization-length
   ()
   (+
    0
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;;
   self)
  )

(defclass ltme_node::GetNetworkConfigResponse
  :super ros::object
  :slots (_ip_address _subnet_mask ))

(defmethod ltme_node::GetNetworkConfigResponse
  (:init
   (&key
    ((:ip_address __ip_address) "")
    ((:subnet_mask __subnet_mask) "")
    )
   (send-super :init)
   (setq _ip_address (string __ip_address))
   (setq _subnet_mask (string __subnet_mask))
   self)
  (:ip_address
   (&optional __ip_address)
   (if __ip_address (setq _ip_address __ip_address)) _ip_address)
  (:subnet_mask
   (&optional __subnet_mask)
   (if __subnet_mask (setq _subnet_mask __subnet_mask)) _subnet_mask)
  (:serialization-length
   ()
   (+
    ;; string _ip_address
    4 (length _ip_address)
    ;; string _subnet_mask
    4 (length _subnet_mask)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _ip_address
       (write-long (length _ip_address) s) (princ _ip_address s)
     ;; string _subnet_mask
       (write-long (length _subnet_mask) s) (princ _subnet_mask s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _ip_address
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _ip_address (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _subnet_mask
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _subnet_mask (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass ltme_node::GetNetworkConfig
  :super ros::object
  :slots ())

(setf (get ltme_node::GetNetworkConfig :md5sum-) "63633eab7b97195a975c0b23c038b3b2")
(setf (get ltme_node::GetNetworkConfig :datatype-) "ltme_node/GetNetworkConfig")
(setf (get ltme_node::GetNetworkConfig :request) ltme_node::GetNetworkConfigRequest)
(setf (get ltme_node::GetNetworkConfig :response) ltme_node::GetNetworkConfigResponse)

(defmethod ltme_node::GetNetworkConfigRequest
  (:response () (instance ltme_node::GetNetworkConfigResponse :init)))

(setf (get ltme_node::GetNetworkConfigRequest :md5sum-) "63633eab7b97195a975c0b23c038b3b2")
(setf (get ltme_node::GetNetworkConfigRequest :datatype-) "ltme_node/GetNetworkConfigRequest")
(setf (get ltme_node::GetNetworkConfigRequest :definition-)
      "---
string ip_address
string subnet_mask

")

(setf (get ltme_node::GetNetworkConfigResponse :md5sum-) "63633eab7b97195a975c0b23c038b3b2")
(setf (get ltme_node::GetNetworkConfigResponse :datatype-) "ltme_node/GetNetworkConfigResponse")
(setf (get ltme_node::GetNetworkConfigResponse :definition-)
      "---
string ip_address
string subnet_mask

")



(provide :ltme_node/GetNetworkConfig "63633eab7b97195a975c0b23c038b3b2")


