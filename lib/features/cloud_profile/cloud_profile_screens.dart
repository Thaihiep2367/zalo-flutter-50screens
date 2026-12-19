import 'package:flutter/material.dart';
import 'package:zalo_redesign/core/routes/app_routes.dart';
import 'package:zalo_redesign/core/theme/theme_controller.dart';
import 'package:zalo_redesign/core/theme/zalo_colors.dart';
import 'package:zalo_redesign/core/widgets/zalo_widgets.dart';
import 'package:zalo_redesign/data/mock_data.dart';

/// 4.1 Tab Cá nhân (Me Hub)
class MeHubScreen extends StatelessWidget {
  const MeHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ZaloSearchAppBar(
        hint: 'Tìm kiếm cài đặt, Cloud của tôi...',
        onSearchTap: () => Navigator.pushNamed(context, AppRoutes.globalSearch),
        actions: [
          IconButton(
            icon: const Icon(Icons.grid_view_rounded, color: ZaloColors.white),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.directory),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          ZaloCard(
            onTap: () => Navigator.pushNamed(context, AppRoutes.editProfile),
            child: Row(
              children: [
                const ZaloAvatar(initials: 'TH', color: ZaloColors.primary, size: 54, online: true),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Thái Hồng Hiệp', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                      SizedBox(height: 2),
                      Text('Xem trang cá nhân & Chỉnh sửa hồ sơ', style: TextStyle(fontSize: 12, color: ZaloColors.textSecondary)),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.qr_code_rounded, color: ZaloColors.primary),
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.addFriend),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ZaloNavTile(
            icon: Icons.cloud_done_rounded,
            title: 'Cloud của tôi',
            subtitle: 'Đồng bộ file & ghi chú giữa PC ↔ Mobile',
            trailingText: '1.2 / 5 GB',
            trailingColor: ZaloColors.primary,
            onTap: () => Navigator.pushNamed(context, AppRoutes.myCloud),
          ),
          ZaloNavTile(
            icon: Icons.backup_rounded,
            iconColor: ZaloColors.online,
            title: 'Sao lưu & Khôi phục tin nhắn (E2E)',
            subtitle: 'Bản gần nhất: Hôm nay 02:00',
            onTap: () => Navigator.pushNamed(context, AppRoutes.backupRestore),
          ),
          ZaloNavTile(
            icon: Icons.storage_rounded,
            iconColor: ZaloColors.warning,
            title: 'Dung lượng và dữ liệu thiết bị',
            trailingText: '1.84 GB',
            trailingColor: ZaloColors.warning,
            onTap: () => Navigator.pushNamed(context, AppRoutes.storageManager),
          ),
          ZaloNavTile(
            icon: Icons.lock_person_rounded,
            title: 'Quyền riêng tư (Privacy)',
            subtitle: 'Trạng thái đã xem, chặn người lạ',
            onTap: () => Navigator.pushNamed(context, AppRoutes.privacySettings),
          ),
          ZaloNavTile(
            icon: Icons.security_rounded,
            iconColor: ZaloColors.online,
            title: 'Tài khoản & Bảo mật (2FA, Thiết bị)',
            onTap: () => Navigator.pushNamed(context, AppRoutes.deviceSecurity),
          ),
          ZaloNavTile(
            icon: Icons.dark_mode_rounded,
            iconColor: ZaloColors.violet,
            title: 'Giao diện Light / Dark Mode & Cỡ chữ',
            onTap: () => Navigator.pushNamed(context, AppRoutes.themeSettings),
          ),
          ZaloNavTile(
            icon: Icons.person_pin_rounded,
            iconColor: ZaloColors.pink,
            title: 'Trang Nhật ký cá nhân',
            onTap: () => Navigator.pushNamed(context, AppRoutes.profileTimeline),
          ),
        ],
      ),
    );
  }
}

/// 4.2 Cloud của tôi (My Cloud — Tương tác thêm ghi chú + lọc 4 tab)
class MyCloudScreen extends StatefulWidget {
  const MyCloudScreen({super.key});

  @override
  State<MyCloudScreen> createState() => _MyCloudScreenState();
}

class _MyCloudScreenState extends State<MyCloudScreen> {
  int _filter = 0; // 0 All, 1 File, 2 Link, 3 Note
  final _ctrl = TextEditingController();
  final List<Map<String, String>> _items = [
    {'type': 'File', 'title': 'Zalo_HighFi_100Screens.fig (24.2 MB)', 'sub': 'Gửi từ Zalo PC • Đồng bộ tự động'},
    {'type': 'Link', 'title': 'https://figma.com/design/STnEYT5Ca5...', 'sub': 'Link nộp bài Figma cuối kỳ'},
    {'type': 'Note', 'title': 'Checklist thuyết trình 5 thành viên (5–10 phút)', 'sub': 'Ghi chú cá nhân • Hôm nay 14:30'},
  ];

  void _addNote() {
    final t = _ctrl.text.trim();
    if (t.isEmpty) return;
    setState(() {
      _items.insert(0, {'type': 'Note', 'title': t, 'sub': 'Vừa lưu vào Cloud • Đã đồng bộ PC'});
      _ctrl.clear();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final labels = ['Tất cả', 'File', 'Link', 'Ghi chú'];
    final filtered = _items.where((it) {
      if (_filter == 1) return it['type'] == 'File';
      if (_filter == 2) return it['type'] == 'Link';
      if (_filter == 3) return it['type'] == 'Note';
      return true;
    }).toList();

    return Scaffold(
      appBar: const ZaloAppBar(title: 'Cloud của tôi', subtitle: 'Đã dùng 1.2 GB / 5 GB • Đồng bộ PC'),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: List.generate(labels.length, (i) {
                final a = _filter == i;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: ChoiceChip(
                      label: Center(child: Text(labels[i], style: const TextStyle(fontSize: 12))),
                      selected: a,
                      selectedColor: ZaloColors.brandSoft,
                      onSelected: (_) => setState(() => _filter = i),
                    ),
                  ),
                );
              }),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final it = filtered[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: ZaloCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(it['type']!.toUpperCase(), style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800, color: ZaloColors.primary)),
                        const SizedBox(height: 4),
                        Text(it['title']!, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
                        const SizedBox(height: 2),
                        Text(it['sub']!, style: const TextStyle(fontSize: 11.5, color: ZaloColors.textSecondary)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            color: Theme.of(context).cardColor,
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _ctrl,
                      onSubmitted: (_) => _addNote(),
                      decoration: InputDecoration(
                        hintText: 'Lưu nhanh ghi chú, link vào Cloud...',
                        filled: true,
                        fillColor: ZaloColors.bgCanvas,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: ZaloColors.primary,
                    child: IconButton(icon: const Icon(Icons.send_rounded, color: ZaloColors.white, size: 18), onPressed: _addNote),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 4.5 Tìm kiếm toàn cục (Global Search — Lọc trực tiếp)
class GlobalSearchScreen extends StatefulWidget {
  const GlobalSearchScreen({super.key});

  @override
  State<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends State<GlobalSearchScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final q = _query.toLowerCase();
    final matched = MockData.conversations.where((c) {
      if (q.isEmpty) return true;
      return c.name.toLowerCase().contains(q) || c.preview.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: const ZaloAppBar(title: 'Tìm kiếm toàn cục'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ZaloInput(
            label: '',
            hint: 'Nhập tên, tin nhắn, file (VD: Zalo, Lan, Cloud)...',
            prefixIcon: Icons.search_rounded,
            onChanged: (v) => setState(() => _query = v),
          ),
          const SizedBox(height: 12),
          ZaloSectionTitle('Kết quả hội thoại (${matched.length})'),
          ...matched.map(
            (c) => ZaloNavTile(
              icon: c.isGroup ? Icons.groups_rounded : Icons.person_rounded,
              iconColor: c.color,
              title: c.name,
              subtitle: c.preview,
              trailingText: c.time,
              onTap: () => Navigator.pushNamed(context, c.isGroup ? AppRoutes.groupChat : AppRoutes.chatDetail),
            ),
          ),
        ],
      ),
    );
  }
}

/// 4.7 Sao lưu & Khôi phục tin nhắn (Backup E2E)
class BackupRestoreScreen extends StatefulWidget {
  const BackupRestoreScreen({super.key});

  @override
  State<BackupRestoreScreen> createState() => _BackupRestoreScreenState();
}

class _BackupRestoreScreenState extends State<BackupRestoreScreen> {
  bool _autoBackup = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Sao lưu & Khôi phục (E2E)'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(gradient: ZaloColors.brandGradient, borderRadius: BorderRadius.circular(16)),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('BẢN SAO LƯU MÃ HÓA GẦN NHẤT', style: TextStyle(color: Color(0xFFDBEAFE), fontSize: 11, fontWeight: FontWeight.w700)),
                SizedBox(height: 4),
                Text('Hôm nay • 02:00 AM', style: TextStyle(color: ZaloColors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                SizedBox(height: 6),
                Text('Tin nhắn: 142 MB • Ảnh Google Drive: 1.1 GB\nBảo vệ bằng Mật khẩu mã hóa đầu cuối (E2E)', style: TextStyle(color: Color(0xFFEBF3FF), fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ZaloCard(
            padding: EdgeInsets.zero,
            child: SwitchListTile(
              title: const Text('Tự động sao lưu mỗi ngày qua Wi-Fi', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
              activeColor: ZaloColors.primary,
              value: _autoBackup,
              onChanged: (v) => setState(() => _autoBackup = v),
            ),
          ),
          const SizedBox(height: 14),
          ZaloButton(
            label: 'Khôi phục dữ liệu (Xem tiến trình)',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.restoreProgress),
          ),
        ],
      ),
    );
  }
}

/// 4.9 Tiến trình Khôi phục dữ liệu
class RestoreProgressScreen extends StatelessWidget {
  const RestoreProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Tiến trình khôi phục dữ liệu'),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            const ZaloAvatar(initials: '78%', color: ZaloColors.primary, size: 88),
            const SizedBox(height: 16),
            const Text('Đang giải mã & đồng bộ dữ liệu...', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: const LinearProgressIndicator(value: 0.78, minHeight: 10, color: ZaloColors.primary, backgroundColor: ZaloColors.border),
            ),
            const SizedBox(height: 8),
            const Text('Đã khôi phục 18.420 / 23.600 tin nhắn • Còn ~15 giây', style: TextStyle(fontSize: 12, color: ZaloColors.textSecondary)),
            const SizedBox(height: 20),
            const ZaloNavTile(icon: Icons.check_circle_rounded, iconColor: ZaloColors.online, title: '1. Xác thực mật khẩu E2E', trailingText: 'Xong', trailingColor: ZaloColors.online),
            const ZaloNavTile(icon: Icons.sync_rounded, title: '2. Tải lịch sử hội thoại', trailingText: '78%', trailingColor: ZaloColors.primary),
            const ZaloNavTile(icon: Icons.cloud_download_rounded, iconColor: ZaloColors.textMuted, title: '3. Đồng bộ ảnh Google Drive', trailingText: 'Đang chờ'),
          ],
        ),
      ),
    );
  }
}

/// 4.11 Chỉnh sửa Hồ sơ cá nhân
class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Chỉnh sửa hồ sơ cá nhân'),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Center(child: ZaloAvatar(initials: 'TH', color: ZaloColors.primary, size: 84)),
          const SizedBox(height: 16),
          const ZaloInput(label: 'Tên hiển thị', hint: 'Thái Hồng Hiệp'),
          const SizedBox(height: 12),
          const ZaloInput(label: 'Tiểu sử (Bio)', hint: 'UX/UI Designer • Đại học Đồng Tháp'),
          const SizedBox(height: 12),
          const ZaloInput(label: 'Ngày sinh', hint: '14/05/2005'),
          const SizedBox(height: 20),
          ZaloButton(
            label: 'Lưu thay đổi hồ sơ',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Đã lưu thông tin hồ sơ!')));
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}

/// 4.12 Cài đặt Quyền riêng tư (Privacy Guard)
class PrivacySettingsScreen extends StatefulWidget {
  const PrivacySettingsScreen({super.key});

  @override
  State<PrivacySettingsScreen> createState() => _PrivacySettingsScreenState();
}

class _PrivacySettingsScreenState extends State<PrivacySettingsScreen> {
  bool _seen = true;
  bool _online = true;
  bool _strangerMsg = false;
  bool _strangerCall = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Quyền riêng tư (Privacy)'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ZaloSectionTitle('Trạng thái & Tương tác'),
          ZaloCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Hiện trạng thái "Đã xem" (2 chiều)', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
                  activeColor: ZaloColors.primary,
                  value: _seen,
                  onChanged: (v) => setState(() => _seen = v),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Hiện trạng thái trực tuyến', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
                  activeColor: ZaloColors.primary,
                  value: _online,
                  onChanged: (v) => setState(() => _online = v),
                ),
              ],
            ),
          ),
          const ZaloSectionTitle('Chống làm phiền người lạ'),
          ZaloCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Nhận tin nhắn từ người lạ', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
                  activeColor: ZaloColors.primary,
                  value: _strangerMsg,
                  onChanged: (v) => setState(() => _strangerMsg = v),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Nhận cuộc gọi từ người lạ', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
                  activeColor: ZaloColors.primary,
                  value: _strangerCall,
                  onChanged: (v) => setState(() => _strangerCall = v),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 4.15 Quản lý Dung lượng & Dọn Cache tương tác
class StorageManagerScreen extends StatefulWidget {
  const StorageManagerScreen({super.key});

  @override
  State<StorageManagerScreen> createState() => _StorageManagerScreenState();
}

class _StorageManagerScreenState extends State<StorageManagerScreen> {
  int _cacheMb = 520;

  @override
  Widget build(BuildContext context) {
    final totalGb = ((1320 + _cacheMb) / 1000).toStringAsFixed(2);
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Quản lý dung lượng & Cache'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ZaloCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tổng dung lượng trên máy: $totalGb GB', style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800)),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: (1320 + _cacheMb) / 3000,
                    minHeight: 10,
                    color: ZaloColors.primary,
                    backgroundColor: ZaloColors.border,
                  ),
                ),
                const SizedBox(height: 8),
                Text('• Bộ nhớ đệm (Cache): $_cacheMb MB\n• Dữ liệu trò chuyện: 1.32 GB', style: const TextStyle(fontSize: 12.5, color: ZaloColors.textSecondary)),
                const SizedBox(height: 12),
                ZaloButton(
                  label: _cacheMb > 0 ? 'Dọn bộ nhớ đệm (Giải phóng $_cacheMb MB)' : 'Bộ nhớ đệm đã sạch ✓',
                  secondary: _cacheMb == 0,
                  onPressed: _cacheMb == 0 ? null : () => setState(() => _cacheMb = 0),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const ZaloSectionTitle('Hội thoại chiếm nhiều dung lượng'),
          const ZaloNavTile(icon: Icons.groups_rounded, iconColor: ZaloColors.danger, title: 'Dự án Zalo UX/UI (5)', trailingText: '612 MB', trailingColor: ZaloColors.danger),
          const ZaloNavTile(icon: Icons.family_restroom_rounded, iconColor: ZaloColors.warning, title: 'Gia đình thân yêu (6)', trailingText: '384 MB', trailingColor: ZaloColors.warning),
          const ZaloNavTile(icon: Icons.person_rounded, title: 'Lan Nguyễn', trailingText: '218 MB'),
        ],
      ),
    );
  }
}

/// 4.18 Giao diện Light / Dark Mode (Chuyển màu thật toàn App!)
class ThemeSettingsScreen extends StatelessWidget {
  const ThemeSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Giao diện Light / Dark Mode'),
      body: ValueListenableBuilder<ThemeMode>(
        valueListenable: zaloThemeMode,
        builder: (context, mode, _) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const ZaloSectionTitle('Chế độ hiển thị (Đổi trực tiếp toàn ứng dụng)'),
              ZaloCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    RadioListTile<ThemeMode>(
                      title: const Text('Giao diện Sáng (Zalo Light Mode)', style: TextStyle(fontWeight: FontWeight.w600)),
                      value: ThemeMode.light,
                      groupValue: mode,
                      activeColor: ZaloColors.primary,
                      onChanged: (v) {
                        if (v != null) zaloThemeMode.value = v;
                      },
                    ),
                    const Divider(height: 1),
                    RadioListTile<ThemeMode>(
                      title: const Text('Giao diện Tối (Zalo Dark Mode)', style: TextStyle(fontWeight: FontWeight.w600)),
                      value: ThemeMode.dark,
                      groupValue: mode,
                      activeColor: ZaloColors.primary,
                      onChanged: (v) {
                        if (v != null) zaloThemeMode.value = v;
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const ZaloNavTile(icon: Icons.text_fields_rounded, title: 'Cỡ chữ tin nhắn', trailingText: 'Trung bình (14px)'),
              const ZaloNavTile(icon: Icons.language_rounded, iconColor: ZaloColors.online, title: 'Ngôn ngữ hiển thị', trailingText: 'Tiếng Việt'),
            ],
          );
        },
      ),
    );
  }
}

/// 4.19 Tab Khám phá (Tiện ích & Dịch vụ công)
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ZaloSearchAppBar(
        hint: 'Tìm tiện ích, dịch vụ công, OA...',
        onSearchTap: () => Navigator.pushNamed(context, AppRoutes.globalSearch),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ZaloSectionTitle('Tiện ích nổi bật'),
          ZaloNavTile(
            icon: Icons.account_balance_rounded,
            title: 'Dịch vụ công trực tuyến (OA)',
            subtitle: 'Tra cứu hồ sơ & thủ tục hành chính',
            onTap: () => Navigator.pushNamed(context, AppRoutes.officialAccount),
          ),
          const ZaloNavTile(
            icon: Icons.wb_sunny_rounded,
            iconColor: ZaloColors.warning,
            title: 'Thời tiết & Lịch âm hôm nay',
            trailingText: '31°C • Nắng',
          ),
          ZaloNavTile(
            icon: Icons.qr_code_scanner_rounded,
            iconColor: ZaloColors.online,
            title: 'Quét mã QR nhanh',
            subtitle: 'Đăng nhập PC, kết bạn, tra cứu tài liệu',
            onTap: () => Navigator.pushNamed(context, AppRoutes.qrLoginConfirm),
          ),
          ZaloNavTile(
            icon: Icons.cloud_rounded,
            iconColor: ZaloColors.violet,
            title: 'Cloud lưu trữ tài liệu học tập',
            onTap: () => Navigator.pushNamed(context, AppRoutes.myCloud),
          ),
        ],
      ),
    );
  }
}
