
(cl:in-package :asdf)

(defsystem "socket_demo-msg"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "socket_virt" :depends-on ("_package_socket_virt"))
    (:file "_package_socket_virt" :depends-on ("_package"))
  ))