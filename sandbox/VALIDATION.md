# Cấu trúc và kiểm thử

## Phạm vi

Gói dựa trên `amr-master-b9ca24040a5c843109e65803b9a8b7dbd5d8e230.zip` và bổ sung `README.md` cùng `sandbox/` ở cấp root. Sandbox dùng `web/ros_env.sh` để nạp ROS Noetic và các prefix cài sẵn. Các launch dùng EKF, Cartographer, Navigation, bộ lọc laser và bộ điều phối vận tốc hiện có.

Trong sandbox, bubblewrap mount cây AMR ở chế độ chỉ đọc tại `/home/reeman` để binary gốc tìm bản đồ. Riêng `sandbox/` có quyền ghi. Catkin build vào `sandbox/.sandbox-build/`. ROS master của sandbox dùng loopback cổng `11312`, log và cache nằm trong `sandbox/.state/`.

Ba nguồn cùng đưa `/scan`, `/imu`, `/mobile/odom`, `/joint_states` và `/clock` vào stack. EKF phát `/odom`, còn robot state publisher, EKF và Cartographer cung cấp TF. Bag mẫu `reeman_ref.bag` được lấy từ bản sandbox đã kiểm tra trước đó. `downfile/diag/forward_test.bag.active` trong ZIP gốc là một bản ghi chưa đóng.

## Danh sách bổ sung

`README.md` ở cấp root. Các đường dẫn trong bảng nằm trong `sandbox/`.

| Đường dẫn | Công việc |
| --- | --- |
| `bringup.sh`, `setup.bash` | Chọn mode, nạp runtime gốc và chạy với ROS master riêng |
| `Makefile`, `.gitignore`, `dependencies/ubuntu20.04.txt` | Build, install, khai báo dependency và bỏ qua file phát sinh |
| `VALIDATION.md` | Báo cáo kiểm thử |
| `datasets/reeman_ref.bag` | Dataset hoàn chỉnh cho Bag |
| `src/CMakeLists.txt`, `src/sandbox_sim/{CMakeLists.txt,package.xml,setup.py}` | Catkin workspace và package |
| `src/sandbox_sim/launch/{sandbox_bringup,sensors,core}.launch` | Điều phối, xử lý laser và core stack |
| `src/sandbox_sim/launch/sources/{bag,mock,gazebo}.launch` | Ba nguồn độc lập |
| `src/sandbox_sim/scripts/{bag_loop_replayer.py,sensor_replay_node.py,run_gzserver.sh,run_gzclient.sh}` | Node replay, node Mock và chương trình khởi chạy Gazebo |
| `src/sandbox_sim/src/sandbox_sim/{__init__,config,bag_reader,replay_messages,replay_timing,mock_map,kinematics,mock_messages}.py` | Module Python cho Bag và Mock |
| `src/sandbox_sim/config/{bag,mock,gazebo,laser_merger}.yaml` | Cấu hình cảm biến, frame và bộ gộp laser |
| `src/sandbox_sim/urdf/robot18_gazebo.urdf.xacro`, `src/sandbox_sim/worlds/sandbox_room.world` | Robot, plugin cảm biến và world |
| `src/sandbox_sim/tests/{verify_sandbox,ab_test_comparator}.py` | Kiểm tra tích hợp và so sánh odometry |

## Chạy lại kiểm tra

Khởi chạy một mode theo README. Tại terminal khác, ở thư mục gốc của AMR, chạy lệnh sau cho Bag.

```bash
source sandbox/setup.bash
rosrun sandbox_sim verify_sandbox.py --mode bag --duration 38
```

Dùng `--mode mock` hoặc `--mode gazebo` với `--drive-test` khi mode mô phỏng tương ứng đang chạy. Thêm `--log-file` trỏ tới log của lần chạy trong `sandbox/.state/logs/` để kiểm tra số vòng replay và lỗi TF.

## Kết quả thực tế

Đã chạy trên Ubuntu 20.04 x86_64 trong WSL 2, mỗi mode dùng một ROS master cô lập. `make -C sandbox install` cài thành công cả ba launch nguồn và công cụ kiểm thử vào `sandbox/.sandbox-build/install/`.

| Chế độ | Kiểm tra tích hợp | `/scan` | `/imu` | `/clock` lùi |
| --- | --- | --- | --- | --- |
| Bag | 5/5, hoàn thành 2 vòng replay | 586 message | 3.892 message | 0 |
| Mock | 5/5, có thử chuyển động | 121 message | 625 message | 0 |
| Gazebo Classic headless | 5/5, có thử chuyển động | 95 message | 639 message | 0 |

Cả ba mode đều có TF tại timestamp của scan, Cartographer chạy và Navigation nhận cả hai costmap. Một phép thử Gazebo riêng xác nhận `yoyo_sandbox` xuất hiện trong `/gazebo/model_states`, `/scan` và `/imu` đến từ `/gazebo`, và vị trí mô hình thay đổi **0,305 m** sau khi gửi `/cmd_vel`.

### Giới hạn

- Gazebo GUI chưa chạy thử. Phiên xác minh dùng Gazebo Classic headless.
- `forward_test.bag.active` chưa hoàn tất ghi và nằm nguyên trong gói gốc. Kết quả replay dùng `sandbox/datasets/reeman_ref.bag`.
- Gazebo mô phỏng trạng thái khớp và odometry. Xung encoder thô nằm ngoài mô hình hiện tại.
