;; Auto-generated. Do not edit!


(when (boundp 'ltme_node::QueryModel)
  (if (not (find-package "LTME_NODE"))
    (make-package "LTME_NODE"))
  (shadow 'QueryModel (find-package "LTME_NODE")))
(unless (find-package "LTME_NODE::QUERYMODEL")
  (make-package "LTME_NODE::QUERYMODEL"))
(unless (find-package "LTME_NODE::QUERYMODELREQUEST")
  (make-package "LTME_NODE::QUERYMODELREQUEST"))
(unless (find-package "LTME_NODE::QUERYMODELRESPONSE")
  (make-package "LTME_NODE::QUERYMODELRESPONSE"))

(in-package "ROS")





(defclass ltme_node::QueryModelRequest
  :super ros::object
  :slots ())

(defmethod ltme_node::QueryModelRequest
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

(defclass ltme_node::QueryModelResponse
  :super ros::object
  :slots (_model ))

(defmethod ltme_node::QueryModelResponse
  (:init
   (&key
    ((:model __model) "")
    )
   (send-super :init)
   (setq _model (string __model))
   self)
  (:model
   (&optional __model)
   (if __model (setq _model __model)) _model)
  (:serialization-length
   ()
   (+
    ;; string _model
    4 (length _model)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _model
       (write-long (length _model) s) (princ _model s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _model
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _model (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass ltme_node::QueryModel
  :super ros::object
  :slots ())

(setf (get ltme_node::QueryModel :md5sum-) "0147e4f36cba5cda7fa39c089e493413")
(setf (get ltme_node::QueryModel :datatype-) "ltme_node/QueryModel")
(setf (get ltme_node::QueryModel :request) ltme_node::QueryModelRequest)
(setf (get ltme_node::QueryModel :response) ltme_node::QueryModelResponse)

(defmethod ltme_node::QueryModelRequest
  (:response () (instance ltme_node::QueryModelResponse :init)))

(setf (get ltme_node::QueryModelRequest :md5sum-) "0147e4f36cba5cda7fa39c089e493413")
(setf (get ltme_node::QueryModelRequest :datatype-) "ltme_node/QueryModelRequest")
(setf (get ltme_node::QueryModelRequest :definition-)
      "---
string model

")

(setf (get ltme_node::QueryModelResponse :md5sum-) "0147e4f36cba5cda7fa39c089e493413")
(setf (get ltme_node::QueryModelResponse :datatype-) "ltme_node/QueryModelResponse")
(setf (get ltme_node::QueryModelResponse :definition-)
      "---
string model

")



(provide :ltme_node/QueryModel "0147e4f36cba5cda7fa39c089e493413")


