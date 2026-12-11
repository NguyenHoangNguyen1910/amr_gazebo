# AMR Sandbox

Giải nén gói trên Ubuntu 20.04 x86_64 để giữ quyền thực thi và liên kết của runtime. Chạy từ thư mục gốc AMR.

```bash
sudo apt-get update
xargs -a sandbox/dependencies/ubuntu20.04.txt sudo apt-get install --no-install-recommends
make -C sandbox install
```

Chọn một chế độ.

```bash
bash sandbox/bringup.sh --bag       # Bag mẫu trong sandbox/datasets/
bash sandbox/bringup.sh --mock      # Cảm biến giả lập
bash sandbox/bringup.sh --headless  # Gazebo Classic
```

Lệnh `--bag /đường/dẫn/file.bag` chọn bag riêng. Để dùng công cụ ROS ở terminal khác, chạy `source sandbox/setup.bash`.

[Danh sách file và kết quả kiểm thử](sandbox/VALIDATION.md)
