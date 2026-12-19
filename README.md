# Zalo Redesign — Flutter Front-end UI (50 Screens)

Dự án Front-end Flutter (Material 3, Dart 3) mô phỏng đồng bộ 1:1 với **Zalo High-Fi Design System** trên Figma (5 phân hệ × 10 màn hình = **50 màn hình**, đạt mức **trần 10 điểm** theo tiêu chí đồ án UX/UI).

## 1. Cấu trúc mã nguồn (Clean Feature-First Architecture)

```text
zalo_flutter_app/
├── pubspec.yaml
├── analysis_options.yaml
├── lib/
│   ├── main.dart                                  # Root App + Light/Dark Theme switcher
│   ├── core/
│   │   ├── theme/
│   │   │   ├── zalo_colors.dart                   # Figma Brand & Semantic Color Tokens (#0068FF)
│   │   │   ├── zalo_theme.dart                    # Material 3 Light & Dark ThemeData
│   │   │   └── theme_controller.dart              # ValueNotifier đổi Light/Dark toàn ứng dụng
│   │   ├── routes/
│   │   │   └── app_routes.dart                    # Khai báo đủ 50 Named Routes + Registry
│   │   └── widgets/
│   │       └── zalo_widgets.dart                  # Reusable UI Kit (AppBar, Avatar, Button, Input, Card, Tile)
│   ├── data/
│   │   └── mock_data.dart                         # Dữ liệu mẫu tiếng Việt (Chat, Bạn bè, OA)
│   └── features/
│       ├── shell/
│       │   ├── main_shell_screen.dart             # Thanh 5 Tab đáy (Tin nhắn, Danh bạ, Khám phá, Nhật ký, Cá nhân)
│       │   └── screen_directory_screen.dart       # Màn hình mục lục 50 Screens mở nhanh khi chấm bài
│       ├── auth/auth_screens.dart                 # Phần 1 — 10 màn hình (1.1 → 1.18)
│       ├── chat/chat_screens.dart                 # Phần 2 — 10 màn hình (2.1 → 2.20)
│       ├── calls_contacts/calls_contacts_screens.dart # Phần 3 — 10 màn hình (3.1 → 3.17)
│       ├── cloud_profile/cloud_profile_screens.dart   # Phần 4 — 10 màn hình (4.1 → 4.19)
│       └── timeline/timeline_screens.dart         # Phần 5 — 10 màn hình (5.1 → 5.17)
└── test/
    └── widget_test.dart                           # Smoke test kiểm tra đủ 50 screens & boot app
```

## 2. Hướng dẫn chạy trên máy có cài Flutter SDK

Mở terminal ngay tại thư mục `D:\Figma\zalo_flutter_app` và chạy 3 lệnh:

```bash
flutter create . --platforms=android,ios,web
flutter pub get
flutter run -d chrome
```

*(Có thể thay `-d chrome` bằng máy ảo Android/iOS hoặc chạy `flutter test` để chạy unit/widget test).*

## 3. Tính năng tương tác thực tế (Front-end UI)
- **Mục lục 50 Screens (`50 Screens`):** Bấm nút **50 Screens** ở góc trên màn Onboarding hoặc icon lưới trên thanh tìm kiếm để mở bất kỳ màn hình nào trong 50 màn hình chỉ với 1 chạm (rất tiện lúc thuyết trình & quay video).
- **Nhập OTP & Mã PIN 4 số thực tế** (`1.3`, `2.8`).
- **Gửi tin nhắn trực tiếp trong Chat 1-1** (`2.2`), **Bình chọn Poll trực tiếp** (`2.3`), **Tick công việc Zalo To-Do** (`2.20`).
- **Bật/tắt Loa, Mic, Camera trong cuộc gọi Audio/Video** (`3.4`, `3.5`), **Đồng ý/Từ chối lời mời kết bạn** (`3.14`).
- **Lưu ghi chú vào My Cloud & Lọc 4 tab** (`4.2`), **Tìm kiếm trực tiếp** (`4.5`), **Dọn bộ nhớ Cache** (`4.15`), **Chuyển Light/Dark Mode thật toàn ứng dụng** (`4.18`).
- **Thả tim, gửi bình luận trực tiếp & chọn 4 mức quyền xem Nhật ký** (`5.1`, `5.2`, `5.3`, `5.9`).

## 4. Phân bổ 50 Screens theo 5 thành viên (10 screens/người)
- **Phần 1 (`auth_screens.dart` — 10 screens):** `1.1` Onboarding • `1.2` Login • `1.3` OTP • `1.4` QR Confirm PC • `1.5` Khôi phục MK • `1.6` Thiết bị & 2FA • `1.7` Đăng ký Tên • `1.8` Đăng ký SĐT • `1.9` Đăng ký Hồ sơ • `1.18` App Lock.
- **Phần 2 (`chat_screens.dart` — 10 screens):** `2.1` Chat List • `2.2` Chat 1-1 • `2.3` Chat Nhóm + Poll • `2.4` Action Sheet • `2.5` Tạo nhóm • `2.6` Phân quyền nhóm • `2.7` Tạo Poll • `2.8` Mã PIN 4 số • `2.18` Kho Media • `2.20` Zalo To-Do.
- **Phần 3 (`calls_contacts_screens.dart` — 10 screens):** `3.1` Gọi thoại đến • `3.2` Gọi video đến • `3.4` Đang gọi thoại • `3.5` Đang gọi Video (PiP) • `3.8` Gọi nhóm 2×2 • `3.10` Lịch sử gọi nhỡ • `3.11` Danh bạ • `3.12` Thêm bạn & QR • `3.14` Lời mời kết bạn • `3.17` Official Account.
- **Phần 4 (`cloud_profile_screens.dart` — 10 screens):** `4.1` Tab Cá nhân • `4.2` Cloud của tôi • `4.5` Tìm kiếm toàn cục • `4.7` Sao lưu E2E • `4.9` Tiến trình Khôi phục • `4.11` Sửa Hồ sơ • `4.12` Quyền riêng tư • `4.15` Quản lý Dung lượng • `4.18` Light/Dark Mode • `4.19` Khám phá.
- **Phần 5 (`timeline_screens.dart` — 10 screens):** `5.1` Nhật ký Feed • `5.2` Đăng bài (4 mức quyền) • `5.3` Bình luận khép kín • `5.4` Xem Story 24h • `5.5` Đăng Story • `5.6` Thông báo Nhật ký • `5.9` Sửa ảnh Filter • `5.15` Kho Archive Story • `5.16` Kỷ niệm • `5.17` Trang Nhật ký cá nhân.
