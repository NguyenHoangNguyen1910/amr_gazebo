
(cl:in-package :asdf)

(defsystem "hi_driver-msg"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "areacom" :depends-on ("_package_areacom"))
    (:file "_package_areacom" :depends-on ("_package"))
    (:file "laserinfo" :depends-on ("_package_laserinfo"))
    (:file "_package_laserinfo" :depends-on ("_package"))
  ))