import 'package:flutter/material.dart';
import 'package:zalo_redesign/core/routes/app_routes.dart';
import 'package:zalo_redesign/core/theme/zalo_colors.dart';
import 'package:zalo_redesign/core/widgets/zalo_widgets.dart';

/// 1.1 Onboarding / Chào mừng
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ZaloColors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight - 48),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton.icon(
                              onPressed: () => Navigator.pushNamed(context, AppRoutes.directory),
                              icon: const Icon(Icons.grid_view_rounded, size: 18),
                              label: const Text('50 Screens'),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: ZaloColors.bgCanvas,
                                borderRadius: BorderRadius.circular(99),
                              ),
                              child: const Text('Tiếng Việt ▾', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Zalo',
                          style: TextStyle(
                            fontSize: 38,
                            fontWeight: FontWeight.w900,
                            color: ZaloColors.primary,
                            letterSpacing: -1,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            gradient: ZaloColors.brandGradient,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            children: [
                              Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  color: ZaloColors.alpha(ZaloColors.white, 0.2),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.chat_bubble_rounded, color: ZaloColors.white, size: 32),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'Nhắn tin & Gọi video siêu tốc',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: ZaloColors.white, fontSize: 17, fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Đồng bộ đa thiết bị • Cloud cá nhân 5GB • Bảo mật 2FA',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Color(0xFFDBEAFE), fontSize: 12.5),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Gọi video ổn định, gửi ảnh HD rõ nét và làm việc nhóm hiệu quả mọi lúc mọi nơi.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: ZaloColors.textSecondary, fontSize: 13.5),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Column(
                        children: [
                          ZaloButton(
                            label: 'Đăng nhập',
                            onPressed: () => Navigator.pushNamed(context, AppRoutes.login),
                          ),
                          const SizedBox(height: 12),
                          ZaloButton(
                            label: 'Tạo tài khoản mới',
                            secondary: true,
                            onPressed: () => Navigator.pushNamed(context, AppRoutes.registerName),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// 1.2 Đăng nhập SĐT & Mật khẩu
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneCtrl = TextEditingController(text: '0912 345 678');
  final _passCtrl = TextEditingController(text: 'Zalo@2026');
  bool _obscure = true;

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Đăng nhập'),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: ZaloColors.border,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: ZaloColors.white,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    alignment: Alignment.center,
                    child: const Text('Số điện thoại', style: TextStyle(fontWeight: FontWeight.w700, color: ZaloColors.primary)),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () => Navigator.pushNamed(context, AppRoutes.qrLoginConfirm),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Center(
                        child: Text('Quét mã QR', style: TextStyle(fontWeight: FontWeight.w600, color: ZaloColors.textSecondary)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          ZaloInput(label: 'Số điện thoại (+84)', hint: 'Nhập số điện thoại', controller: _phoneCtrl, prefixIcon: Icons.phone_android_rounded),
          const SizedBox(height: 14),
          ZaloInput(label: 'Mật khẩu', hint: 'Nhập mật khẩu', controller: _passCtrl, obscureText: _obscure, prefixIcon: Icons.lock_outline_rounded),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () => setState(() => _obscure = !_obscure),
                child: Text(_obscure ? 'Hiện mật khẩu' : 'Ẩn mật khẩu'),
              ),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, AppRoutes.passwordRecovery),
                child: const Text('Lấy lại mật khẩu ›'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ZaloButton(
            label: 'Đăng nhập (Gửi OTP)',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.otpVerify),
          ),
          const SizedBox(height: 18),
          ZaloCard(
            color: ZaloColors.brandSoft,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Quy tắc bảo mật M1', style: TextStyle(fontWeight: FontWeight.w700, color: ZaloColors.primaryDark)),
                SizedBox(height: 4),
                Text(
                  '• 1 SĐT gắn duy nhất 1 tài khoản chuẩn E.164.\n• Đăng nhập trên thiết bị di động mới tự động đăng xuất thiết bị cũ.',
                  style: TextStyle(fontSize: 12, color: ZaloColors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 1.3 Xác thực OTP (6 chữ số tương tác)
class OtpVerifyScreen extends StatefulWidget {
  const OtpVerifyScreen({super.key});

  @override
  State<OtpVerifyScreen> createState() => _OtpVerifyScreenState();
}

class _OtpVerifyScreenState extends State<OtpVerifyScreen> {
  String _code = '4829';

  void _tapKey(String k) {
    setState(() {
      if (k == '⌫') {
        if (_code.isNotEmpty) _code = _code.substring(0, _code.length - 1);
      } else if (_code.length < 6) {
        _code += k;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final keys = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['', '0', '⌫'],
    ];

    return Scaffold(
      appBar: const ZaloAppBar(title: 'Nhập mã xác thực OTP'),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text('Nhập mã OTP 6 chữ số đã gửi đến', style: TextStyle(color: ZaloColors.textSecondary)),
            const SizedBox(height: 4),
            const Text('(+84) 912 345 678', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: ZaloColors.primary)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(6, (i) {
                final ch = i < _code.length ? _code[i] : '';
                return Container(
                  width: 48,
                  height: 54,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: ch.isNotEmpty ? ZaloColors.brandSoft : ZaloColors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: i == _code.length ? ZaloColors.primary : ZaloColors.brandBorder,
                      width: i == _code.length ? 2 : 1.2,
                    ),
                  ),
                  child: Text(ch, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: ZaloColors.primaryDark)),
                );
              }),
            ),
            const SizedBox(height: 12),
            const Text('Gửi lại mã sau 00:45 • Hiệu lực 60 giây', style: TextStyle(fontSize: 12, color: ZaloColors.textSecondary)),
            const SizedBox(height: 16),
            ZaloButton(
              label: 'Xác nhận & Vào Zalo',
              onPressed: () => Navigator.pushNamedAndRemoveUntil(context, AppRoutes.shell, (_) => false),
            ),
            const SizedBox(height: 8),
            ZaloButton(label: 'Nhận mã qua Voice OTP', secondary: true, onPressed: () {}),
            const Spacer(),
            ...keys.map(
              (row) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: row.map((k) {
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: k.isEmpty
                            ? const SizedBox(height: 44)
                            : InkWell(
                                borderRadius: BorderRadius.circular(10),
                                onTap: () => _tapKey(k),
                                child: Container(
                                  height: 44,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: ZaloColors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: ZaloColors.border),
                                  ),
                                  child: Text(k, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                                ),
                              ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 1.4 Quét QR & Xác nhận đăng nhập PC (Anti-QRLJacking)
class QrLoginConfirmScreen extends StatelessWidget {
  const QrLoginConfirmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Xác nhận đăng nhập PC'),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            height: 190,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [ZaloColors.darkBg, Color(0xFF1E3A8A)]),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.qr_code_scanner_rounded, color: Color(0xFF38BDF8), size: 58),
                SizedBox(height: 10),
                Text('Đã nhận diện mã QR Zalo PC', style: TextStyle(color: ZaloColors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                SizedBox(height: 4),
                Text('Hiệu lực phiên: còn 72 / 90 giây', style: TextStyle(color: Color(0xFFBAE6FD), fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ZaloCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Xác nhận đăng nhập máy tính?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                const Text(
                  '• Thiết bị: Chrome trên Windows 11\n• Vị trí: TP. Hồ Chí Minh (IP: 113.161.x.x)\n• Thời gian: 19/12/2026 — 14:55',
                  style: TextStyle(fontSize: 13, color: ZaloColors.textSecondary, height: 1.5),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: ZaloColors.warningSoft,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFFDE68A)),
                  ),
                  child: const Text(
                    'Chống lừa đảo QRLJacking: Chỉ xác nhận nếu chính bạn đang quét mã QR trên máy tính này.',
                    style: TextStyle(fontSize: 12, color: Color(0xFF92400E), fontWeight: FontWeight.w500),
                  ),
                ),
                const SizedBox(height: 14),
                ZaloButton(
                  label: 'Đăng nhập Zalo PC',
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.deviceSecurity),
                ),
                const SizedBox(height: 8),
                ZaloButton(label: 'Từ chối', secondary: true, onPressed: () => Navigator.pop(context)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 1.5 Khôi phục mật khẩu & Xác minh 3 bạn bè
class PasswordRecoveryScreen extends StatefulWidget {
  const PasswordRecoveryScreen({super.key});

  @override
  State<PasswordRecoveryScreen> createState() => _PasswordRecoveryScreenState();
}

class _PasswordRecoveryScreenState extends State<PasswordRecoveryScreen> {
  final Set<String> _selected = {'Lan Nguyễn', 'Trần Hùng', 'Minh Thư'};
  final _candidates = ['Lan Nguyễn', 'Trần Hùng', 'Anh Tuấn', 'Minh Thư', 'Bảo Ngọc', 'Quang Huy'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Lấy lại mật khẩu', subtitle: 'Bước 2/3 • Xác minh bạn bè'),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text('Chọn 3 người bạn từng liên lạc gần đây', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _candidates.map((name) {
              final active = _selected.contains(name);
              return FilterChip(
                label: Text(name),
                selected: active,
                selectedColor: ZaloColors.brandSoft,
                checkmarkColor: ZaloColors.primary,
                onSelected: (v) => setState(() => v ? _selected.add(name) : _selected.remove(name)),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          const ZaloInput(label: 'Mật khẩu mới', hint: 'Tối thiểu 8 ký tự gồm chữ & số', obscureText: true),
          const SizedBox(height: 12),
          const ZaloInput(label: 'Nhập lại mật khẩu mới', hint: 'Xác nhận mật khẩu', obscureText: true),
          const SizedBox(height: 18),
          ZaloButton(
            label: 'Cập nhật mật khẩu',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Đã cập nhật mật khẩu thành công!')),
              );
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}

/// 1.6 Quản lý thiết bị & Bảo mật 2FA
class DeviceSecurityScreen extends StatefulWidget {
  const DeviceSecurityScreen({super.key});

  @override
  State<DeviceSecurityScreen> createState() => _DeviceSecurityScreenState();
}

class _DeviceSecurityScreenState extends State<DeviceSecurityScreen> {
  bool _twoFa = true;
  bool _loginAlert = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Thiết bị & Bảo mật 2FA'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ZaloSectionTitle('Bảo mật đăng nhập'),
          ZaloCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Bảo mật 2 lớp (2FA) máy lạ', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
                  value: _twoFa,
                  onChanged: (v) => setState(() => _twoFa = v),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Cảnh báo phiên đăng nhập mới', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
                  value: _loginAlert,
                  onChanged: (v) => setState(() => _loginAlert = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const ZaloSectionTitle('Thiết bị đang đăng nhập (3)'),
          ZaloNavTile(
            icon: Icons.phone_iphone_rounded,
            iconColor: ZaloColors.online,
            title: 'iPhone 15 Pro (Thiết bị này)',
            subtitle: 'Đang hoạt động • TP. Hồ Chí Minh',
            trailingText: 'Hiện tại',
            trailingColor: ZaloColors.online,
          ),
          ZaloNavTile(
            icon: Icons.desktop_windows_rounded,
            title: 'Zalo PC — Windows 11',
            subtitle: 'Chrome • Đăng nhập 14:30',
            trailingText: 'Đăng xuất',
            trailingColor: ZaloColors.danger,
            onTap: () {},
          ),
          ZaloNavTile(
            icon: Icons.laptop_mac_rounded,
            title: 'Zalo Web — MacBook Air',
            subtitle: 'Safari • Hôm qua 21:10',
            trailingText: 'Đăng xuất',
            trailingColor: ZaloColors.danger,
            onTap: () {},
          ),
          const SizedBox(height: 10),
          ZaloButton(
            label: 'Mở cài đặt Khóa ứng dụng (App Lock)',
            secondary: true,
            onPressed: () => Navigator.pushNamed(context, AppRoutes.appLock),
          ),
        ],
      ),
    );
  }
}

/// 1.7 Đăng ký — Nhập tên hiển thị
class RegisterNameScreen extends StatelessWidget {
  const RegisterNameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Tạo tài khoản mới', subtitle: 'Bước 1/3 • Tên hiển thị'),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Tên Zalo của bạn là gì?', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            const Text('Dùng tên thật để bạn bè và giảng viên dễ dàng nhận ra bạn.', style: TextStyle(color: ZaloColors.textSecondary)),
            const SizedBox(height: 18),
            const ZaloInput(label: 'Tên hiển thị', hint: 'VD: Thái Hồng Hiệp'),
            const SizedBox(height: 16),
            const Text('☑ Tôi đồng ý Điều khoản sử dụng & Chính sách bảo mật Zalo', style: TextStyle(fontSize: 12.5)),
            const Spacer(),
            ZaloButton(
              label: 'Tiếp tục',
              onPressed: () => Navigator.pushNamed(context, AppRoutes.registerPhone),
            ),
          ],
        ),
      ),
    );
  }
}

/// 1.8 Đăng ký — Nhập số điện thoại
class RegisterPhoneScreen extends StatelessWidget {
  const RegisterPhoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Nhập số điện thoại', subtitle: 'Bước 2/3 • Định danh SĐT'),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Nhập số điện thoại di động', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),
            const ZaloInput(label: 'Quốc gia / Vùng lãnh thổ', hint: 'Việt Nam (+84)'),
            const SizedBox(height: 12),
            const ZaloInput(label: 'Số điện thoại', hint: '0912 345 678', prefixIcon: Icons.phone_rounded),
            const Spacer(),
            ZaloButton(
              label: 'Tiếp tục cập nhật Hồ sơ',
              onPressed: () => Navigator.pushNamed(context, AppRoutes.registerProfile),
            ),
          ],
        ),
      ),
    );
  }
}

/// 1.9 Đăng ký — Ngày sinh, Giới tính & Ảnh đại diện
class RegisterProfileScreen extends StatefulWidget {
  const RegisterProfileScreen({super.key});

  @override
  State<RegisterProfileScreen> createState() => _RegisterProfileScreenState();
}

class _RegisterProfileScreenState extends State<RegisterProfileScreen> {
  String _gender = 'Nam';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Thông tin cá nhân', subtitle: 'Bước 3/3 • Hoàn tất'),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(child: ZaloAvatar(initials: 'TH', color: ZaloColors.primary, size: 88)),
          const SizedBox(height: 10),
          const Center(child: Text('Chạm để chọn ảnh đại diện', style: TextStyle(color: ZaloColors.primary, fontWeight: FontWeight.w600))),
          const SizedBox(height: 18),
          const ZaloInput(label: 'Ngày sinh', hint: '14 / 05 / 2005', prefixIcon: Icons.cake_outlined),
          const SizedBox(height: 14),
          const Text('Giới tính', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5)),
          const SizedBox(height: 8),
          Row(
            children: ['Nam', 'Nữ', 'Khác'].map((g) {
              final active = _gender == g;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Center(child: Text(g)),
                    selected: active,
                    selectedColor: ZaloColors.brandSoft,
                    onSelected: (_) => setState(() => _gender = g),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          ZaloButton(
            label: 'Hoàn tất & Xác thực OTP',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.otpVerify),
          ),
        ],
      ),
    );
  }
}

/// 1.18 Màn hình Mở khóa ứng dụng (Dark FaceID / PIN)
class AppLockScreen extends StatefulWidget {
  const AppLockScreen({super.key});

  @override
  State<AppLockScreen> createState() => _AppLockScreenState();
}

class _AppLockScreenState extends State<AppLockScreen> {
  int _dots = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ZaloColors.darkBg,
      appBar: AppBar(
        backgroundColor: ZaloColors.darkBg,
        foregroundColor: ZaloColors.white,
        title: const Text('Khóa ứng dụng Zalo', style: TextStyle(fontSize: 16)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: const BoxDecoration(gradient: ZaloColors.brandGradient, shape: BoxShape.circle),
              child: const Icon(Icons.lock_rounded, color: ZaloColors.white, size: 40),
            ),
            const SizedBox(height: 18),
            const Text('Zalo đang được khóa', style: TextStyle(color: ZaloColors.white, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            const Text('Xác thực FaceID hoặc nhập mã khóa 4 số', style: TextStyle(color: ZaloColors.textMuted)),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                4,
                (i) => Container(
                  width: 16,
                  height: 16,
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i < _dots ? const Color(0xFF38BDF8) : ZaloColors.darkBorder,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            ZaloButton(
              label: 'Mở khóa bằng FaceID / Vân tay',
              icon: Icons.fingerprint_rounded,
              onPressed: () {
                setState(() => _dots = 4);
                Navigator.pushNamedAndRemoveUntil(context, AppRoutes.shell, (_) => false);
              },
            ),
          ],
        ),
      ),
    );
  }
}
