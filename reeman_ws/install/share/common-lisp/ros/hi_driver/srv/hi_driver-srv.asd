
(cl:in-package :asdf)

(defsystem "hi_driver-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "cmd_srv" :depends-on ("_package_cmd_srv"))
    (:file "_package_cmd_srv" :depends-on ("_package"))
  ))