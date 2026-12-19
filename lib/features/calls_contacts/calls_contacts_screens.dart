import 'package:flutter/material.dart';
import 'package:zalo_redesign/core/routes/app_routes.dart';
import 'package:zalo_redesign/core/theme/zalo_colors.dart';
import 'package:zalo_redesign/core/widgets/zalo_widgets.dart';
import 'package:zalo_redesign/data/mock_data.dart';

Widget _callCircleButton({
  required IconData icon,
  required String label,
  required Color bg,
  VoidCallback? onTap,
}) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(32),
        child: Container(
          width: 58,
          height: 58,
          decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
          child: Icon(icon, color: ZaloColors.white, size: 26),
        ),
      ),
      const SizedBox(height: 6),
      Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11.5)),
    ],
  );
}

/// 3.1 Cuộc gọi thoại đến
class IncomingAudioCallScreen extends StatelessWidget {
  const IncomingAudioCallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: ZaloColors.callGradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: ZaloColors.alpha(ZaloColors.white, 0.14),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: const Text('Cuộc gọi thoại Zalo đến • CallKit', style: TextStyle(color: Colors.white, fontSize: 12)),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: ZaloColors.alpha(ZaloColors.primary, 0.25), shape: BoxShape.circle),
                  child: const ZaloAvatar(initials: 'TH', color: ZaloColors.primary, size: 100),
                ),
                const SizedBox(height: 16),
                const Text('Trần Hùng', style: TextStyle(color: ZaloColors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                const Text('Đang đổ chuông... (SRTP Encrypted)', style: TextStyle(color: Color(0xFF93C5FD))),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _callCircleButton(icon: Icons.call_end_rounded, label: 'Từ chối', bg: ZaloColors.danger, onTap: () => Navigator.pop(context)),
                    _callCircleButton(icon: Icons.chat_bubble_outline_rounded, label: 'Nhắn tin', bg: ZaloColors.darkBorder, onTap: () => Navigator.pushNamed(context, AppRoutes.chatDetail)),
                    _callCircleButton(icon: Icons.call_rounded, label: 'Trả lời', bg: ZaloColors.online, onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.activeAudioCall)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 3.2 Cuộc gọi video đến
class IncomingVideoCallScreen extends StatelessWidget {
  const IncomingVideoCallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: ZaloColors.callGradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: ZaloColors.alpha(ZaloColors.online, 0.25),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: const Text('Cuộc gọi Video HD đến • 720p', style: TextStyle(color: Colors.white, fontSize: 12)),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: ZaloColors.alpha(ZaloColors.online, 0.25), shape: BoxShape.circle),
                  child: const ZaloAvatar(initials: 'LN', color: ZaloColors.online, size: 100),
                ),
                const SizedBox(height: 16),
                const Text('Lan Nguyễn', style: TextStyle(color: ZaloColors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                const Text('Mời bạn tham gia cuộc gọi Video...', style: TextStyle(color: Color(0xFFA7F3D0))),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _callCircleButton(icon: Icons.call_end_rounded, label: 'Từ chối', bg: ZaloColors.danger, onTap: () => Navigator.pop(context)),
                    _callCircleButton(icon: Icons.videocam_off_rounded, label: 'Tắt cam', bg: ZaloColors.darkBorder, onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.activeAudioCall)),
                    _callCircleButton(icon: Icons.videocam_rounded, label: 'Nghe Video', bg: ZaloColors.online, onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.activeVideoCall)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 3.4 Cuộc gọi thoại đang diễn ra (Tương tác bật/tắt loa, mic, lên Video)
class ActiveAudioCallScreen extends StatefulWidget {
  const ActiveAudioCallScreen({super.key});

  @override
  State<ActiveAudioCallScreen> createState() => _ActiveAudioCallScreenState();
}

class _ActiveAudioCallScreenState extends State<ActiveAudioCallScreen> {
  bool _speaker = true;
  bool _muted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: ZaloColors.callGradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Text('Đã kết nối • Mã hóa đầu cuối SRTP', style: TextStyle(color: Color(0xFF86EFAC), fontWeight: FontWeight.w600)),
                const Spacer(),
                const ZaloAvatar(initials: 'TH', color: ZaloColors.primary, size: 106),
                const SizedBox(height: 16),
                const Text('Trần Hùng', style: TextStyle(color: ZaloColors.white, fontSize: 23, fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                Text(_muted ? '04:18 • Đã tắt micro' : '04:18 • Tín hiệu ổn định', style: const TextStyle(color: Color(0xFF93C5FD))),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                  decoration: BoxDecoration(
                    color: ZaloColors.alpha(ZaloColors.darkBg, 0.7),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _callCircleButton(
                        icon: _speaker ? Icons.volume_up_rounded : Icons.volume_down_rounded,
                        label: 'Loa ngoài',
                        bg: _speaker ? ZaloColors.primary : ZaloColors.darkBorder,
                        onTap: () => setState(() => _speaker = !_speaker),
                      ),
                      _callCircleButton(
                        icon: _muted ? Icons.mic_off_rounded : Icons.mic_rounded,
                        label: _muted ? 'Đã tắt mic' : 'Tắt mic',
                        bg: _muted ? ZaloColors.warning : ZaloColors.darkBorder,
                        onTap: () => setState(() => _muted = !_muted),
                      ),
                      _callCircleButton(
                        icon: Icons.videocam_rounded,
                        label: 'Lên Video',
                        bg: ZaloColors.darkBorder,
                        onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.activeVideoCall),
                      ),
                      _callCircleButton(
                        icon: Icons.call_end_rounded,
                        label: 'Kết thúc',
                        bg: ZaloColors.danger,
                        onTap: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 3.5 Cuộc gọi Video HD đang diễn ra (có khung PiP camera cá nhân)
class ActiveVideoCallScreen extends StatefulWidget {
  const ActiveVideoCallScreen({super.key});

  @override
  State<ActiveVideoCallScreen> createState() => _ActiveVideoCallScreenState();
}

class _ActiveVideoCallScreenState extends State<ActiveVideoCallScreen> {
  bool _camOn = true;
  bool _micOn = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: ZaloColors.callGradient),
        child: SafeArea(
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    ZaloAvatar(initials: 'LN', color: ZaloColors.online, size: 110),
                    SizedBox(height: 14),
                    Text('Lan Nguyễn', style: TextStyle(color: ZaloColors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                    SizedBox(height: 4),
                    Text('HD 720p • 14:22 • Kết nối ổn định', style: TextStyle(color: Color(0xFF86EFAC))),
                  ],
                ),
              ),
              Positioned(
                right: 16,
                top: 16,
                child: Container(
                  width: 96,
                  height: 132,
                  decoration: BoxDecoration(
                    color: ZaloColors.darkSurface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFF38BDF8), width: 1.5),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ZaloAvatar(initials: 'BẠN', color: _camOn ? ZaloColors.primary : ZaloColors.textMuted, size: 42),
                      const SizedBox(height: 8),
                      Text(_camOn ? 'Camera bật' : 'Camera tắt', style: const TextStyle(color: ZaloColors.white, fontSize: 10.5)),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 20,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  decoration: BoxDecoration(
                    color: ZaloColors.alpha(ZaloColors.darkBg, 0.75),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _callCircleButton(
                        icon: Icons.groups_rounded,
                        label: 'Gọi nhóm',
                        bg: ZaloColors.darkBorder,
                        onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.groupCall),
                      ),
                      _callCircleButton(
                        icon: _camOn ? Icons.videocam_rounded : Icons.videocam_off_rounded,
                        label: _camOn ? 'Tắt cam' : 'Bật cam',
                        bg: _camOn ? ZaloColors.darkBorder : ZaloColors.warning,
                        onTap: () => setState(() => _camOn = !_camOn),
                      ),
                      _callCircleButton(
                        icon: _micOn ? Icons.mic_rounded : Icons.mic_off_rounded,
                        label: _micOn ? 'Tắt mic' : 'Bật mic',
                        bg: _micOn ? ZaloColors.darkBorder : ZaloColors.warning,
                        onTap: () => setState(() => _micOn = !_micOn),
                      ),
                      _callCircleButton(
                        icon: Icons.call_end_rounded,
                        label: 'Kết thúc',
                        bg: ZaloColors.danger,
                        onTap: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 3.8 Cuộc gọi nhóm đang diễn ra (Lưới 2x2 WebRTC SFU)
class GroupCallScreen extends StatelessWidget {
  const GroupCallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final peers = [
      ('LN', 'Lan Nguyễn', ZaloColors.online, true),
      ('TH', 'Trần Hùng', ZaloColors.warning, false),
      ('MT', 'Minh Thư', ZaloColors.violet, false),
      ('BẠN', 'Thái Hiệp (Bạn)', ZaloColors.primary, false),
    ];

    return Scaffold(
      backgroundColor: ZaloColors.darkBg,
      appBar: AppBar(
        backgroundColor: ZaloColors.darkBg,
        foregroundColor: ZaloColors.white,
        title: const Text('Họp nhóm Dự án Zalo (4) • 22:15', style: TextStyle(fontSize: 15)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.78,
                ),
                itemCount: peers.length,
                itemBuilder: (_, i) {
                  final p = peers[i];
                  return Container(
                    decoration: BoxDecoration(
                      color: ZaloColors.darkSurface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: p.$4 ? ZaloColors.online : ZaloColors.darkBorder, width: p.$4 ? 2 : 1),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ZaloAvatar(initials: p.$1, color: p.$3, size: 64),
                        const SizedBox(height: 12),
                        Text(p.$2, style: const TextStyle(color: ZaloColors.white, fontWeight: FontWeight.w600)),
                        if (p.$4)
                          const Padding(
                            padding: EdgeInsets.only(top: 4),
                            child: Text('● Đang nói', style: TextStyle(color: ZaloColors.online, fontSize: 11)),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _callCircleButton(icon: Icons.screen_share_rounded, label: 'Chia sẻ', bg: ZaloColors.primary, onTap: () {}),
                _callCircleButton(icon: Icons.videocam_rounded, label: 'Camera', bg: ZaloColors.darkBorder, onTap: () {}),
                _callCircleButton(icon: Icons.mic_rounded, label: 'Micro', bg: ZaloColors.darkBorder, onTap: () {}),
                _callCircleButton(icon: Icons.call_end_rounded, label: 'Rời họp', bg: ZaloColors.danger, onTap: () => Navigator.pop(context)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// 3.10 Lịch sử & Cuộc gọi nhỡ
class CallHistoryScreen extends StatelessWidget {
  const CallHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Lịch sử cuộc gọi'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ZaloCard(
            color: ZaloColors.dangerSoft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Cuộc gọi Video nhỡ từ Trần Hùng', style: TextStyle(fontWeight: FontWeight.w800, color: Color(0xFFB91C1C))),
                const SizedBox(height: 4),
                const Text('14:12 hôm nay • Không trả lời sau 45 giây', style: TextStyle(fontSize: 12, color: Color(0xFF7F1D1D))),
                const SizedBox(height: 10),
                ZaloButton(
                  label: 'Gọi Video lại ngay',
                  icon: Icons.videocam_rounded,
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.activeVideoCall),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const ZaloSectionTitle('Cuộc gọi gần đây'),
          ZaloNavTile(
            icon: Icons.videocam_rounded,
            iconColor: ZaloColors.online,
            title: 'Lan Nguyễn • Video Call',
            subtitle: '14:22 • Thời lượng 14 phút',
            trailingText: 'Gọi lại',
            trailingColor: ZaloColors.primary,
            onTap: () => Navigator.pushNamed(context, AppRoutes.activeVideoCall),
          ),
          ZaloNavTile(
            icon: Icons.groups_rounded,
            iconColor: ZaloColors.violet,
            title: 'Họp nhóm Dự án Zalo (4)',
            subtitle: 'Hôm qua • Thời lượng 22 phút',
            trailingText: 'Gọi lại',
            trailingColor: ZaloColors.primary,
            onTap: () => Navigator.pushNamed(context, AppRoutes.groupCall),
          ),
          ZaloNavTile(
            icon: Icons.call_missed_rounded,
            iconColor: ZaloColors.danger,
            title: 'Trần Hùng • Cuộc gọi nhỡ',
            subtitle: '14:12 • Hôm nay',
            trailingText: 'Gọi lại',
            trailingColor: ZaloColors.danger,
            onTap: () => Navigator.pushNamed(context, AppRoutes.incomingAudioCall),
          ),
        ],
      ),
    );
  }
}

/// 3.11 Danh bạ (Bạn bè / Nhóm / OA)
class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  int _seg = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ZaloSearchAppBar(
        hint: 'Tìm bạn bè, nhóm, Official Account...',
        onSearchTap: () => Navigator.pushNamed(context, AppRoutes.globalSearch),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add_alt_1_rounded, color: ZaloColors.white),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.addFriend),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Theme.of(context).cardColor,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
            child: Row(
              children: [
                _segBtn('Bạn bè (248)', 0),
                const SizedBox(width: 8),
                _segBtn('Nhóm (14)', 1),
                const SizedBox(width: 8),
                _segBtn('OA (8)', 2),
              ],
            ),
          ),
          Expanded(
            child: _seg == 2
                ? ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      ZaloNavTile(
                        icon: Icons.verified_rounded,
                        iconColor: ZaloColors.warning,
                        title: 'Đại học Đồng Tháp (OA)',
                        subtitle: 'Tích vàng chính thức • 48.2K quan tâm',
                        onTap: () => Navigator.pushNamed(context, AppRoutes.officialAccount),
                      ),
                      ZaloNavTile(
                        icon: Icons.security_rounded,
                        title: 'Zalo Bảo Mật (OA)',
                        subtitle: 'Cảnh báo đăng nhập & bảo vệ tài khoản',
                        onTap: () => Navigator.pushNamed(context, AppRoutes.deviceSecurity),
                      ),
                    ],
                  )
                : ListView(
                    padding: const EdgeInsets.all(14),
                    children: [
                      ZaloNavTile(
                        icon: Icons.group_add_rounded,
                        title: 'Lời mời kết bạn',
                        subtitle: '2 lời mời đang chờ duyệt',
                        trailingText: '2 mới',
                        trailingColor: ZaloColors.danger,
                        onTap: () => Navigator.pushNamed(context, AppRoutes.friendRequests),
                      ),
                      ZaloNavTile(
                        icon: Icons.contact_phone_rounded,
                        iconColor: ZaloColors.online,
                        title: 'Danh bạ máy (Đồng bộ SHA-256)',
                        subtitle: '3 liên hệ mới đang dùng Zalo',
                        onTap: () => Navigator.pushNamed(context, AppRoutes.addFriend),
                      ),
                      ZaloNavTile(
                        icon: Icons.history_rounded,
                        iconColor: ZaloColors.violet,
                        title: 'Lịch sử cuộc gọi & Cuộc gọi nhỡ',
                        onTap: () => Navigator.pushNamed(context, AppRoutes.callHistory),
                      ),
                      const ZaloSectionTitle('Bạn bè mới truy cập'),
                      ...MockData.friends.map((f) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: ZaloCard(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            onTap: () => Navigator.pushNamed(context, AppRoutes.chatDetail),
                            child: Row(
                              children: [
                                ZaloAvatar(
                                  initials: f['init'] as String,
                                  color: f['color'] as Color,
                                  size: 40,
                                  online: f['online'] as bool,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(f['name'] as String, style: const TextStyle(fontWeight: FontWeight.w700)),
                                      Text(f['role'] as String, style: const TextStyle(fontSize: 11.5, color: ZaloColors.textSecondary)),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.call_rounded, color: ZaloColors.primary, size: 20),
                                  onPressed: () => Navigator.pushNamed(context, AppRoutes.activeAudioCall),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.videocam_rounded, color: ZaloColors.primary, size: 20),
                                  onPressed: () => Navigator.pushNamed(context, AppRoutes.activeVideoCall),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _segBtn(String text, int idx) {
    final active = _seg == idx;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _seg = idx),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: active ? ZaloColors.brandSoft : ZaloColors.bgCanvas,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            text,
            style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: active ? ZaloColors.primary : ZaloColors.textSecondary),
          ),
        ),
      ),
    );
  }
}

/// 3.12 Nguồn kết bạn & Mã QR cá nhân
class AddFriendScreen extends StatelessWidget {
  const AddFriendScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Thêm bạn mới & Mã QR'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(gradient: ZaloColors.brandGradient, borderRadius: BorderRadius.circular(18)),
            child: Column(
              children: [
                const Text('Thái Hồng Hiệp', style: TextStyle(color: ZaloColors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                const Text('Quét mã QR để kết bạn Zalo tức thì', style: TextStyle(color: Color(0xFFDBEAFE), fontSize: 12)),
                const SizedBox(height: 14),
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(color: ZaloColors.white, borderRadius: BorderRadius.circular(14)),
                  child: const Icon(Icons.qr_code_2_rounded, size: 112, color: ZaloColors.textPrimary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const ZaloInput(label: 'Tìm bạn qua số điện thoại (+84)', hint: 'Nhập SĐT cần tìm...', prefixIcon: Icons.search_rounded),
          const SizedBox(height: 12),
          ZaloButton(label: 'Tìm kiếm & Gửi lời mời', onPressed: () => Navigator.pushNamed(context, AppRoutes.friendRequests)),
          const SizedBox(height: 14),
          const ZaloNavTile(icon: Icons.contact_phone_rounded, iconColor: ZaloColors.online, title: 'Đồng bộ Danh bạ máy', subtitle: 'Hash SHA-256 cục bộ an toàn'),
          const ZaloNavTile(icon: Icons.groups_rounded, iconColor: ZaloColors.violet, title: 'Bạn bè có thể quen từ nhóm chung', trailingText: '8 gợi ý'),
        ],
      ),
    );
  }
}

/// 3.14 Lời mời kết bạn đã nhận (Tương tác Đồng ý / Từ chối)
class FriendRequestsScreen extends StatefulWidget {
  const FriendRequestsScreen({super.key});

  @override
  State<FriendRequestsScreen> createState() => _FriendRequestsScreenState();
}

class _FriendRequestsScreenState extends State<FriendRequestsScreen> {
  final List<Map<String, dynamic>> _requests = [
    {'name': 'Phạm Quang Huy', 'init': 'QH', 'color': const Color(0xFFF97316), 'msg': 'Từ mã QR • "Chào bạn, mình bên team UI"', 'accepted': false},
    {'name': 'Nguyễn Minh Khôi', 'init': 'MK', 'color': ZaloColors.skyAccent, 'msg': 'Nhóm chung • "Kết bạn trao đổi đồ án nhé"', 'accepted': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Lời mời kết bạn'),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _requests.length,
        itemBuilder: (_, i) {
          final r = _requests[i];
          final accepted = r['accepted'] as bool;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ZaloCard(
              child: Column(
                children: [
                  Row(
                    children: [
                      ZaloAvatar(initials: r['init'] as String, color: r['color'] as Color),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(r['name'] as String, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5)),
                            const SizedBox(height: 2),
                            Text(r['msg'] as String, style: const TextStyle(fontSize: 12, color: ZaloColors.textSecondary)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (accepted)
                    const Text('✓ Đã trở thành bạn bè 2 chiều', style: TextStyle(color: ZaloColors.online, fontWeight: FontWeight.w700))
                  else
                    Row(
                      children: [
                        Expanded(
                          child: ZaloButton(
                            label: 'Từ chối',
                            secondary: true,
                            onPressed: () => setState(() => _requests.removeAt(i)),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ZaloButton(
                            label: 'Đồng ý',
                            onPressed: () => setState(() => _requests[i]['accepted'] = true),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// 3.17 Trang Official Account (OA tích vàng xác thực)
class OfficialAccountScreen extends StatefulWidget {
  const OfficialAccountScreen({super.key});

  @override
  State<OfficialAccountScreen> createState() => _OfficialAccountScreenState();
}

class _OfficialAccountScreenState extends State<OfficialAccountScreen> {
  bool _following = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Official Account'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ZaloCard(
            child: Column(
              children: [
                const ZaloAvatar(initials: 'OA', color: ZaloColors.warning, size: 68),
                const SizedBox(height: 10),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.verified_rounded, color: ZaloColors.warning, size: 20),
                    SizedBox(width: 6),
                    Text('Đại học Đồng Tháp (OA)', style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800)),
                  ],
                ),
                const SizedBox(height: 4),
                const Text('48.200 người quan tâm • Tổ chức giáo dục xác thực', style: TextStyle(fontSize: 12, color: ZaloColors.textSecondary)),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: ZaloButton(
                        label: 'Nhắn tin OA',
                        onPressed: () => Navigator.pushNamed(context, AppRoutes.chatDetail),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ZaloButton(
                        label: _following ? 'Đang quan tâm' : '+ Quan tâm',
                        secondary: _following,
                        onPressed: () => setState(() => _following = !_following),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          const ZaloSectionTitle('Dịch vụ & Broadcast mới nhất'),
          const ZaloNavTile(icon: Icons.calendar_month_rounded, title: 'Tra cứu lịch thi học kỳ 1', trailingText: 'Mở'),
          const ZaloNavTile(icon: Icons.campaign_rounded, iconColor: ZaloColors.danger, title: 'Nhắc lịch nộp Đồ án Cuối kỳ 21/12', trailingText: 'Mới', trailingColor: ZaloColors.danger),
          const ZaloNavTile(icon: Icons.support_agent_rounded, iconColor: ZaloColors.online, title: 'Cổng hỗ trợ sinh viên 24/7', trailingText: 'Chat'),
        ],
      ),
    );
  }
}
