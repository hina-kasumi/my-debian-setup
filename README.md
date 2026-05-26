# MyDebianSetup

Repository chứa các script dùng để thiết lập môi trường Debian/Ubuntu cơ bản trên máy mới.

Yêu cầu
- Chạy với quyền `root` (nhiều script dùng `apt` và thay đổi hệ thống).
- Kết nối Internet.

Các script chính
- `main-setup.sh` - script điều phối, chạy lần lượt các script khác hoặc theo tham số.
- `install-apps.sh` - cài app cơ bản (Timeshift, vim, git, code, flatpak...).
- `debian-repo-setup.sh` - (nếu tồn tại) cấu hình kho APT riêng.
- `code-env-setup.sh` - (nếu tồn tại) thiết lập môi trường code.
- `zsh-setup.sh` - (nếu tồn tại) cấu hình zsh / oh-my-zsh.

Cách dùng

- Chạy toàn bộ (mặc định):

```bash
sudo ./main-setup.sh
```

- Chạy tất cả rõ ràng:

```bash
sudo ./main-setup.sh all
```

- Liệt kê các script được `main-setup.sh` sẽ chạy:

```bash
./main-setup.sh list
```

- Chạy từng script cụ thể (theo thứ tự bạn cung cấp):

```bash
sudo ./main-setup.sh install-apps.sh zsh-setup.sh
```

Lưu ý và an toàn
- `main-setup.sh` kiểm tra `EUID` và yêu cầu chạy bằng `root`.
- `main-setup.sh` sẽ đánh dấu file không thực thi là executable trước khi chạy (tuy nhiên bạn có thể chạy `chmod +x *.sh`).
- Một số script có tương tác với người dùng (ví dụ Timeshift có thể yêu cầu tạo snapshot). Hãy theo hướng dẫn trên màn hình.
- Nếu một script trả về mã khác 0, `main-setup.sh` sẽ dừng để tránh trạng thái không nhất quán.

Gợi ý trước khi chạy

```bash
# Xem lại nội dung script trước khi chạy
less install-apps.sh

# Tạo quyền thực thi cho tất cả script
chmod +x *.sh

# Chạy orchestrator
sudo ./main-setup.sh
```

Thông tin thêm
- Nếu bạn muốn chế độ `dry-run` hoặc logging chi tiết, mình có thể bổ sung tính năng đó vào `main-setup.sh`.

File liên quan: `main-setup.sh`, `install-apps.sh`, `debian-repo-setup.sh`, `code-env-setup.sh`, `zsh-setup.sh`.

Licence: không có.
