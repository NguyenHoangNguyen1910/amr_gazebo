
(cl:in-package :asdf)

(defsystem "ltme_node-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "GetNetworkConfig" :depends-on ("_package_GetNetworkConfig"))
    (:file "_package_GetNetworkConfig" :depends-on ("_package"))
    (:file "QueryFirmwareVersion" :depends-on ("_package_QueryFirmwareVersion"))
    (:file "_package_QueryFirmwareVersion" :depends-on ("_package"))
    (:file "QueryHardwareVersion" :depends-on ("_package_QueryHardwareVersion"))
    (:file "_package_QueryHardwareVersion" :depends-on ("_package"))
    (:file "QueryModel" :depends-on ("_package_QueryModel"))
    (:file "_package_QueryModel" :depends-on ("_package"))
    (:file "QuerySerial" :depends-on ("_package_QuerySerial"))
    (:file "_package_QuerySerial" :depends-on ("_package"))
    (:file "SetNetworkConfig" :depends-on ("_package_SetNetworkConfig"))
    (:file "_package_SetNetworkConfig" :depends-on ("_package"))
  ))