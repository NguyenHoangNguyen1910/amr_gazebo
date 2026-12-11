# AMR Sandbox

Chạy các lệnh dưới đây từ thư mục gốc AMR trên Ubuntu 20.04 x86_64 đã cài Gazebo Classic và các thư viện cần thiết.

Chọn một chế độ.

```bash
bash sandbox/bringup.sh --bag       # Bag mẫu trong sandbox/datasets/
bash sandbox/bringup.sh --mock      # Cảm biến giả lập
bash sandbox/bringup.sh --headless  # Gazebo Classic
```

Lệnh `--bag /đường/dẫn/file.bag` chọn bag riêng. Để dùng công cụ ROS ở terminal khác, chạy `source sandbox/setup.bash`.

[Danh sách file và kết quả kiểm thử](sandbox/VALIDATION.md)
