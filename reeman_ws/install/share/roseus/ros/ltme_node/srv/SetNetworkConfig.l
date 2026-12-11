;; Auto-generated. Do not edit!


(when (boundp 'ltme_node::SetNetworkConfig)
  (if (not (find-package "LTME_NODE"))
    (make-package "LTME_NODE"))
  (shadow 'SetNetworkConfig (find-package "LTME_NODE")))
(unless (find-package "LTME_NODE::SETNETWORKCONFIG")
  (make-package "LTME_NODE::SETNETWORKCONFIG"))
(unless (find-package "LTME_NODE::SETNETWORKCONFIGREQUEST")
  (make-package "LTME_NODE::SETNETWORKCONFIGREQUEST"))
(unless (find-package "LTME_NODE::SETNETWORKCONFIGRESPONSE")
  (make-package "LTME_NODE::SETNETWORKCONFIGRESPONSE"))

(in-package "ROS")





(defclass ltme_node::SetNetworkConfigRequest
  :super ros::object
  :slots (_ip_address _subnet_mask ))

(defmethod ltme_node::SetNetworkConfigRequest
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

(defclass ltme_node::SetNetworkConfigResponse
  :super ros::object
  :slots ())

(defmethod ltme_node::SetNetworkConfigResponse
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

(defclass ltme_node::SetNetworkConfig
  :super ros::object
  :slots ())

(setf (get ltme_node::SetNetworkConfig :md5sum-) "63633eab7b97195a975c0b23c038b3b2")
(setf (get ltme_node::SetNetworkConfig :datatype-) "ltme_node/SetNetworkConfig")
(setf (get ltme_node::SetNetworkConfig :request) ltme_node::SetNetworkConfigRequest)
(setf (get ltme_node::SetNetworkConfig :response) ltme_node::SetNetworkConfigResponse)

(defmethod ltme_node::SetNetworkConfigRequest
  (:response () (instance ltme_node::SetNetworkConfigResponse :init)))

(setf (get ltme_node::SetNetworkConfigRequest :md5sum-) "63633eab7b97195a975c0b23c038b3b2")
(setf (get ltme_node::SetNetworkConfigRequest :datatype-) "ltme_node/SetNetworkConfigRequest")
(setf (get ltme_node::SetNetworkConfigRequest :definition-)
      "string ip_address
string subnet_mask
---

")

(setf (get ltme_node::SetNetworkConfigResponse :md5sum-) "63633eab7b97195a975c0b23c038b3b2")
(setf (get ltme_node::SetNetworkConfigResponse :datatype-) "ltme_node/SetNetworkConfigResponse")
(setf (get ltme_node::SetNetworkConfigResponse :definition-)
      "string ip_address
string subnet_mask
---

")



(provide :ltme_node/SetNetworkConfig "63633eab7b97195a975c0b23c038b3b2")


