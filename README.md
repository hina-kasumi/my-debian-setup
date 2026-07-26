# MyDebianSetup

Script tự động hoá cài đặt và cấu hình một máy Debian mới theo sở thích cá nhân: apt sources, quyền sudo, zsh, package manager (Flatpak/Homebrew), ngôn ngữ lập trình (Node, Java, Terraform, Python tooling), devtools, và các ứng dụng GUI.

## Cách dùng

Chạy theo đúng **2 bước, đúng thứ tự**:

### Bước 1 — `setup-prerequisites.sh` (bắt buộc chạy trước, cần root)

```bash
sudo ./setup-prerequisites.sh
```

Script này thiết lập phần hệ thống cấp thấp: cấu hình lại apt sources, cài gói bootstrap, thêm user vào group `sudo`, cài & cấu hình zsh mặc định cho user, cài Flatpak. Ở cuối script sẽ hỏi có muốn **reboot ngay** hay không.

> **Quan trọng: phải reboot lại máy sau khi script này chạy xong, trước khi sang bước 2.** Việc reboot áp dụng các thay đổi group (`sudo`), shell mặc định (`chsh`), và kernel/gói hệ thống vừa `apt upgrade`. Nếu chưa reboot mà chạy `setup.sh` ngay, một số thay đổi (ví dụ quyền sudo mới, shell mới) có thể chưa có hiệu lực trong phiên đăng nhập hiện tại.

Nếu chọn không reboot ngay khi được hỏi, hãy tự `sudo reboot` trước khi qua bước 2.

### Bước 2 — `setup.sh` (chạy sau khi đã reboot, **không** dùng sudo)

```bash
./setup.sh
```

Script này thiết lập phần cấp user: cài Homebrew, các ngôn ngữ/runtime (uv, sdkman + Java/Gradle/Maven, nvm + Node.js, tfenv + Terraform), devtools (Git config + SSH key, direnv, các tool cài qua uv/brew), và cuối cùng tự nâng quyền bằng `sudo` cho riêng bước cài ứng dụng GUI (TimeShift, VS Code, Flatpak apps, Fcitx5, Virt-Manager).

Chạy trực tiếp bằng user thường (không `sudo`) — Homebrew sẽ từ chối chạy nếu là root, nên phần đầu script cần chạy dưới quyền user bình thường; riêng bước cài GUI apps script sẽ tự hỏi mật khẩu sudo khi cần.

## Cấu hình trước khi chạy

Sửa [config.sh](config.sh) trước khi chạy bất kỳ script nào:

| Biến | Ý nghĩa |
|---|---|
| `SUDO_USERS` | Danh sách username sẽ được thêm vào group `sudo` |
| `ZSH_THEME` | Theme Oh My Zsh mặc định |
| `USERS_USE_ZSH` | Danh sách username sẽ được cài & đặt zsh làm shell mặc định |
| `NVM_VERSION` / `NODE_VERSION` | Phiên bản NVM / Node.js sẽ cài qua `nvm` |
| `JAVA_VERSION` / `GRADLE_VERSION` / `MAVEN_VERSION` | Phiên bản cài qua `sdkman` (để trống `GRADLE_VERSION`/`MAVEN_VERSION` để lấy bản mới nhất) |
| `GIT_USER_NAME` / `GIT_USER_EMAIL` | Cấu hình Git global + dùng để sinh SSH key |
| `TOOLS_TO_INSTALL_FROM_UV` | Danh sách CLI tool cài qua `uv tool install` |
| `TOOLS_TO_INSTALL_FROM_BREW` | Danh sách formula cài qua `brew install` |
| `APPS_TO_INSTALL_FROM_FLATPAK` | Danh sách app ID cài qua Flatpak (Flathub) |

## Cấu trúc thư mục

```
config.sh                     # Cấu hình chung, sửa ở đây trước khi chạy
setup-prerequisites.sh        # Bước 1: chạy bằng root, xong thì reboot
setup.sh                      # Bước 2: chạy bằng user thường, sau khi đã reboot

lib/
  log.sh                      # log/warn/error
  check.sh                    # package_installed/command_exists/is_root
  common.sh                   # require_root/install_packages/backup_file/confirm

modules/
  00-system.sh                # apt sources, bootstrap packages, sudo
  01-shell.sh                 # zsh + Oh My Zsh
  02-package-managers.sh      # Flatpak
  03-languages.sh             # uv, sdkman, nvm, tfenv
  04-devtools.sh              # git, direnv, uv/brew tools
  05-gui-apps.sh               # TimeShift, VS Code, Flatpak apps, Fcitx5, Virt-Manager
  systems/ shells/ package-managers/ languages/ devtools/ gui-apps/
                               # script con tương ứng cho từng module số ở trên
```

Mỗi script trong `modules/` đều idempotent (chạy lại nhiều lần an toàn, tự bỏ qua phần đã cài).
