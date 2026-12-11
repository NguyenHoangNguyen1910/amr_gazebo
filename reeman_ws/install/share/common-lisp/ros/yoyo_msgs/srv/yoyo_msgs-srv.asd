
(cl:in-package :asdf)

(defsystem "yoyo_msgs-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :geometry_msgs-msg
               :nav_msgs-msg
               :yoyo_msgs-msg
)
  :components ((:file "_package")
    (:file "GetPlanService" :depends-on ("_package_GetPlanService"))
    (:file "_package_GetPlanService" :depends-on ("_package"))
    (:file "LoadPlanService" :depends-on ("_package_LoadPlanService"))
    (:file "_package_LoadPlanService" :depends-on ("_package"))
    (:file "MakePlanService" :depends-on ("_package_MakePlanService"))
    (:file "_package_MakePlanService" :depends-on ("_package"))
    (:file "ObstacleService" :depends-on ("_package_ObstacleService"))
    (:file "_package_ObstacleService" :depends-on ("_package"))
    (:file "RecordPlanService" :depends-on ("_package_RecordPlanService"))
    (:file "_package_RecordPlanService" :depends-on ("_package"))
    (:file "ZoneService" :depends-on ("_package_ZoneService"))
    (:file "_package_ZoneService" :depends-on ("_package"))
  ))