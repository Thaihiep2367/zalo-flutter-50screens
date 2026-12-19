import 'package:flutter/material.dart';
import 'package:zalo_redesign/core/routes/app_routes.dart';
import 'package:zalo_redesign/core/theme/zalo_colors.dart';
import 'package:zalo_redesign/core/widgets/zalo_widgets.dart';
import 'package:zalo_redesign/data/mock_data.dart';

/// 2.1 Danh sách Tin nhắn (Chat List)
class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  int _tab = 0; // 0: Ưu tiên, 1: Chưa đọc, 2: Nhóm

  @override
  Widget build(BuildContext context) {
    final items = MockData.conversations.where((c) {
      if (_tab == 1) return c.unread > 0;
      if (_tab == 2) return c.isGroup;
      return true;
    }).toList();

    return Scaffold(
      appBar: ZaloSearchAppBar(
        hint: 'Tìm kiếm bạn bè, tin nhắn, mã PIN...',
        onSearchTap: () => Navigator.pushNamed(context, AppRoutes.globalSearch),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner_rounded, color: ZaloColors.white),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.qrLoginConfirm),
          ),
          IconButton(
            icon: const Icon(Icons.add_rounded, color: ZaloColors.white),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.createGroup),
          ),
          IconButton(
            tooltip: 'Danh mục 50 Screens',
            icon: const Icon(Icons.grid_view_rounded, color: ZaloColors.white),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.directory),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Theme.of(context).cardColor,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Row(
              children: [
                _chip('Ưu tiên', 0),
                const SizedBox(width: 8),
                _chip('Chưa đọc (1)', 1),
                const SizedBox(width: 8),
                _chip('Nhóm', 2),
                const Spacer(),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.hiddenPin),
                  child: const Text('Mã PIN', style: TextStyle(fontSize: 12)),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(height: 1, indent: 74),
              itemBuilder: (context, idx) {
                final c = items[idx];
                return ListTile(
                  tileColor: c.pinned ? ZaloColors.alpha(ZaloColors.primary, 0.04) : null,
                  leading: ZaloAvatar(initials: c.initials, color: c.color, online: c.online),
                  title: Row(
                    children: [
                      if (c.pinned)
                        const Padding(
                          padding: EdgeInsets.only(right: 4),
                          child: Icon(Icons.push_pin_rounded, size: 14, color: ZaloColors.primary),
                        ),
                      Expanded(
                        child: Text(
                          c.name,
                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(c.time, style: const TextStyle(fontSize: 11.5, color: ZaloColors.textMuted)),
                    ],
                  ),
                  subtitle: Row(
                    children: [
                      Expanded(
                        child: Text(
                          c.preview,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: c.unread > 0 ? FontWeight.w600 : FontWeight.w400,
                            color: c.unread > 0 ? ZaloColors.textPrimary : ZaloColors.textSecondary,
                          ),
                        ),
                      ),
                      if (c.unread > 0)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: ZaloColors.danger,
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Text(
                            '${c.unread}',
                            style: const TextStyle(color: ZaloColors.white, fontSize: 10.5, fontWeight: FontWeight.w700),
                          ),
                        ),
                    ],
                  ),
                  onTap: () {
                    if (c.isCloud) {
                      Navigator.pushNamed(context, AppRoutes.myCloud);
                    } else if (c.isGroup) {
                      Navigator.pushNamed(context, AppRoutes.groupChat);
                    } else if (c.id == 'oa') {
                      Navigator.pushNamed(context, AppRoutes.officialAccount);
                    } else {
                      Navigator.pushNamed(context, AppRoutes.chatDetail);
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, int idx) {
    final active = _tab == idx;
    return GestureDetector(
      onTap: () => setState(() => _tab = idx),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: active ? ZaloColors.brandSoft : ZaloColors.bgCanvas,
          borderRadius: BorderRadius.circular(99),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: active ? ZaloColors.primary : ZaloColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

/// 2.2 Khung Chat 1-1 (Tương tác gửi tin nhắn thật)
class ChatDetailScreen extends StatefulWidget {
  const ChatDetailScreen({super.key});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final List<MockMessage> _messages = List.of(MockData.directMessages);
  final _ctrl = TextEditingController();

  void _send() {
    final txt = _ctrl.text.trim();
    if (txt.isEmpty) return;
    setState(() {
      _messages.add(MockMessage(
        sender: 'Bạn',
        initials: 'TH',
        color: ZaloColors.primary,
        text: txt,
        time: 'Vừa xong • Đã gửi ✓',
        isMe: true,
      ));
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
    return Scaffold(
      backgroundColor: ZaloColors.chatCanvas,
      appBar: ZaloAppBar(
        title: 'Lan Nguyễn',
        subtitle: 'Đang truy cập',
        actions: [
          IconButton(
            icon: const Icon(Icons.call_rounded),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.activeAudioCall),
          ),
          IconButton(
            icon: const Icon(Icons.videocam_rounded),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.activeVideoCall),
          ),
          IconButton(
            icon: const Icon(Icons.perm_media_outlined),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.mediaVault),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(14),
              itemCount: _messages.length,
              itemBuilder: (context, idx) {
                final m = _messages[idx];
                return GestureDetector(
                  onLongPress: () => Navigator.pushNamed(context, AppRoutes.messageActions),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      mainAxisAlignment: m.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (!m.isMe) ...[
                          ZaloAvatar(initials: m.initials, color: m.color, size: 30),
                          const SizedBox(width: 8),
                        ],
                        Flexible(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                            decoration: BoxDecoration(
                              color: m.isMe ? ZaloColors.bubbleMe : ZaloColors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: m.isMe ? Border.all(color: ZaloColors.brandBorder) : null,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (m.replyQuote != null)
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 6),
                                    padding: const EdgeInsets.only(left: 8, top: 3, bottom: 3),
                                    decoration: const BoxDecoration(
                                      border: Border(left: BorderSide(color: ZaloColors.primary, width: 2.5)),
                                    ),
                                    child: Text(m.replyQuote!, style: const TextStyle(fontSize: 11, color: ZaloColors.textSecondary)),
                                  ),
                                if (m.isFile)
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.insert_drive_file_rounded, color: ZaloColors.primary, size: 22),
                                      const SizedBox(width: 8),
                                      Flexible(child: Text(m.text, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13))),
                                    ],
                                  )
                                else
                                  Text(m.text, style: const TextStyle(fontSize: 13.5, color: ZaloColors.textPrimary)),
                                const SizedBox(height: 4),
                                Text(
                                  m.time,
                                  style: TextStyle(fontSize: 10, color: m.isMe ? ZaloColors.primary : ZaloColors.textMuted),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            color: ZaloColors.white,
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 12),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.more_horiz_rounded, color: ZaloColors.textSecondary),
                    onPressed: () => Navigator.pushNamed(context, AppRoutes.messageActions),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _ctrl,
                      onSubmitted: (_) => _send(),
                      decoration: InputDecoration(
                        hintText: 'Nhập tin nhắn (Nhấn giữ tin để mở Action)...',
                        filled: true,
                        fillColor: ZaloColors.bgCanvas,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  CircleAvatar(
                    backgroundColor: ZaloColors.primary,
                    child: IconButton(
                      icon: const Icon(Icons.send_rounded, color: ZaloColors.white, size: 18),
                      onPressed: _send,
                    ),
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

/// 2.3 Khung Chat Nhóm + Bình chọn Poll tương tác
class GroupChatScreen extends StatefulWidget {
  const GroupChatScreen({super.key});

  @override
  State<GroupChatScreen> createState() => _GroupChatScreenState();
}

class _GroupChatScreenState extends State<GroupChatScreen> {
  int _selectedPoll = 0;
  final List<int> _votes = [4, 1];

  @override
  Widget build(BuildContext context) {
    final opts = ['20:00 Tối nay (Thứ 7)', '09:00 Sáng mai (Chủ Nhật)'];
    return Scaffold(
      backgroundColor: ZaloColors.chatCanvas,
      appBar: ZaloAppBar(
        title: 'Dự án Zalo UX/UI (5)',
        subtitle: '5 thành viên • 4 đang truy cập',
        actions: [
          IconButton(
            icon: const Icon(Icons.video_call_rounded),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.groupCall),
          ),
          IconButton(
            icon: const Icon(Icons.checklist_rounded),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.groupTodo),
          ),
          IconButton(
            icon: const Icon(Icons.menu_rounded),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.groupSettings),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          ZaloCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: const Row(
              children: [
                Icon(Icons.push_pin_rounded, color: ZaloColors.primary, size: 18),
                SizedBox(width: 8),
                Expanded(
                  child: Text('Ghim: Tổng duyệt 100 screens Figma & 50 screens Flutter', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: ZaloColors.primaryDark)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ZaloCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Bình chọn: Thời gian quay Video Full Demo?', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14.5)),
                const SizedBox(height: 4),
                Text('Tổng ${_votes[0] + _votes[1]} phiếu • Bấm để đổi lựa chọn', style: const TextStyle(fontSize: 11.5, color: ZaloColors.textSecondary)),
                const SizedBox(height: 10),
                ...List.generate(opts.length, (i) {
                  final active = _selectedPoll == i;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () {
                        if (_selectedPoll != i) {
                          setState(() {
                            _votes[_selectedPoll]--;
                            _selectedPoll = i;
                            _votes[i]++;
                          });
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: active ? ZaloColors.brandSoft : ZaloColors.bgCanvas,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: active ? ZaloColors.primary : ZaloColors.border, width: active ? 1.5 : 1),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('${active ? '✓ ' : ''}${opts[i]}', style: TextStyle(fontWeight: FontWeight.w600, color: active ? ZaloColors.primaryDark : ZaloColors.textPrimary)),
                            Text('${_votes[i]} phiếu', style: TextStyle(fontWeight: FontWeight.w700, color: active ? ZaloColors.primary : ZaloColors.textSecondary)),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 4),
                ZaloButton(
                  label: 'Tạo bình chọn mới',
                  secondary: true,
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.createPoll),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 2.4 Tương tác tin nhắn & Thu hồi (Action Sheet)
class MessageActionsScreen extends StatelessWidget {
  const MessageActionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = [
      ('Trả lời', Icons.reply_rounded, ZaloColors.primary),
      ('Chuyển tiếp', Icons.forward_rounded, ZaloColors.primary),
      ('Ghim tin', Icons.push_pin_rounded, ZaloColors.warning),
      ('Sao chép', Icons.copy_rounded, ZaloColors.textSecondary),
      ('Thu hồi (≤24h)', Icons.undo_rounded, ZaloColors.danger),
      ('Xóa phía tôi', Icons.delete_outline_rounded, ZaloColors.danger),
    ];

    return Scaffold(
      backgroundColor: ZaloColors.darkBg,
      appBar: AppBar(backgroundColor: ZaloColors.darkBg, foregroundColor: ZaloColors.white, title: const Text('Tương tác tin nhắn')),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ZaloCard(
              color: ZaloColors.bubbleMe,
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Mình đang xuất 50 screens Flutter để đạt trần 10 điểm!', style: TextStyle(fontWeight: FontWeight.w600, color: ZaloColors.textPrimary)),
                  SizedBox(height: 4),
                  Text('14:25 • Tin nhắn đang chọn', style: TextStyle(fontSize: 11, color: ZaloColors.primary)),
                ],
              ),
            ),
            const SizedBox(height: 14),
            ZaloCard(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  Text('Tim', style: TextStyle(fontWeight: FontWeight.w800, color: ZaloColors.danger)),
                  Text('Haha', style: TextStyle(fontWeight: FontWeight.w800, color: ZaloColors.warning)),
                  Text('Wow', style: TextStyle(fontWeight: FontWeight.w800, color: ZaloColors.skyAccent)),
                  Text('Buồn', style: TextStyle(fontWeight: FontWeight.w800, color: ZaloColors.violet)),
                  Text('Like', style: TextStyle(fontWeight: FontWeight.w800, color: ZaloColors.primary)),
                ],
              ),
            ),
            const SizedBox(height: 14),
            ZaloCard(
              child: GridView.count(
                shrinkWrap: true,
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.7,
                children: actions.map((a) {
                  return InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: ZaloColors.bgCanvas,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Icon(a.$2, color: a.$3, size: 18),
                          const SizedBox(width: 8),
                          Expanded(child: Text(a.$1, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5, color: a.$3))),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 2.5 Tạo nhóm mới
class CreateGroupScreen extends StatefulWidget {
  const CreateGroupScreen({super.key});

  @override
  State<CreateGroupScreen> createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends State<CreateGroupScreen> {
  final Set<String> _picked = {'Lan Nguyễn', 'Trần Hùng', 'Minh Thư'};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ZaloAppBar(title: 'Tạo nhóm mới', subtitle: 'Đã chọn ${_picked.length} thành viên'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ZaloInput(label: 'Tên nhóm', hint: 'VD: Dự án Zalo UX/UI — Nhóm 5', prefixIcon: Icons.group_rounded),
          const SizedBox(height: 14),
          const ZaloSectionTitle('Chọn thành viên'),
          ...MockData.friends.map((f) {
            final name = f['name'] as String;
            final ok = _picked.contains(name);
            return CheckboxListTile(
              value: ok,
              activeColor: ZaloColors.primary,
              secondary: ZaloAvatar(initials: f['init'] as String, color: f['color'] as Color, size: 38),
              title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(f['role'] as String, style: const TextStyle(fontSize: 12)),
              onChanged: (v) => setState(() => v == true ? _picked.add(name) : _picked.remove(name)),
            );
          }),
          const SizedBox(height: 16),
          ZaloButton(
            label: 'Tạo nhóm (${_picked.length} thành viên)',
            onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.groupChat),
          ),
        ],
      ),
    );
  }
}

/// 2.6 Tùy chọn & Phân quyền nhóm (RBAC)
class GroupSettingsScreen extends StatefulWidget {
  const GroupSettingsScreen({super.key});

  @override
  State<GroupSettingsScreen> createState() => _GroupSettingsScreenState();
}

class _GroupSettingsScreenState extends State<GroupSettingsScreen> {
  bool _approve = true;
  bool _adminOnly = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Tùy chọn & Phân quyền nhóm'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ZaloCard(
            child: Column(
              children: [
                ZaloAvatar(initials: 'DA', color: ZaloColors.violet, size: 62),
                SizedBox(height: 8),
                Text('Dự án Zalo UX/UI (5)', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                Text('1 Trưởng nhóm • 1 Phó nhóm • 3 Thành viên', style: TextStyle(fontSize: 12, color: ZaloColors.textSecondary)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ZaloNavTile(
            icon: Icons.perm_media_rounded,
            title: 'Kho Ảnh, File, Link đã gửi',
            trailingText: '128 mục',
            onTap: () => Navigator.pushNamed(context, AppRoutes.mediaVault),
          ),
          ZaloNavTile(
            icon: Icons.checklist_rounded,
            iconColor: ZaloColors.online,
            title: 'Bảng giao việc nhóm (Zalo To-Do)',
            trailingText: '4 việc',
            onTap: () => Navigator.pushNamed(context, AppRoutes.groupTodo),
          ),
          ZaloNavTile(
            icon: Icons.visibility_off_rounded,
            iconColor: ZaloColors.violet,
            title: 'Ẩn trò chuyện (Mã PIN 4 số)',
            trailingText: 'Đặt PIN',
            onTap: () => Navigator.pushNamed(context, AppRoutes.hiddenPin),
          ),
          const ZaloSectionTitle('Phân quyền quản trị'),
          ZaloCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Phê duyệt thành viên mới', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
                  activeColor: ZaloColors.primary,
                  value: _approve,
                  onChanged: (v) => setState(() => _approve = v),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Chỉ Trưởng/Phó nhóm nhắn tin', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
                  activeColor: ZaloColors.primary,
                  value: _adminOnly,
                  onChanged: (v) => setState(() => _adminOnly = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ZaloButton(label: 'Rời khỏi nhóm', danger: true, onPressed: () => Navigator.pop(context)),
        ],
      ),
    );
  }
}

/// 2.7 Tạo Bình chọn (Poll)
class CreatePollScreen extends StatefulWidget {
  const CreatePollScreen({super.key});

  @override
  State<CreatePollScreen> createState() => _CreatePollScreenState();
}

class _CreatePollScreenState extends State<CreatePollScreen> {
  bool _multi = false;
  bool _anon = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Tạo bình chọn mới'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ZaloInput(label: 'Câu hỏi bình chọn', hint: 'Thời gian quay Video Full Demo?'),
          const SizedBox(height: 12),
          const ZaloInput(label: 'Phương án 1', hint: '20:00 Tối nay (Thứ 7)'),
          const SizedBox(height: 10),
          const ZaloInput(label: 'Phương án 2', hint: '09:00 Sáng mai (Chủ Nhật)'),
          const SizedBox(height: 14),
          ZaloCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Cho phép chọn nhiều phương án', style: TextStyle(fontSize: 13.5)),
                  activeColor: ZaloColors.primary,
                  value: _multi,
                  onChanged: (v) => setState(() => _multi = v),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Ẩn danh sách người bình chọn', style: TextStyle(fontSize: 13.5)),
                  activeColor: ZaloColors.primary,
                  value: _anon,
                  onChanged: (v) => setState(() => _anon = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          ZaloButton(label: 'Đăng bình chọn vào nhóm', onPressed: () => Navigator.pop(context)),
        ],
      ),
    );
  }
}

/// 2.8 Ẩn trò chuyện (Mã PIN 4 số tương tác)
class HiddenPinScreen extends StatefulWidget {
  const HiddenPinScreen({super.key});

  @override
  State<HiddenPinScreen> createState() => _HiddenPinScreenState();
}

class _HiddenPinScreenState extends State<HiddenPinScreen> {
  String _pin = '12';

  void _tap(String k) {
    setState(() {
      if (k == '⌫') {
        if (_pin.isNotEmpty) _pin = _pin.substring(0, _pin.length - 1);
      } else if (_pin.length < 4) {
        _pin += k;
      }
    });
    if (_pin.length == 4) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Đã mở khóa hội thoại ẩn!')));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final rows = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['Hủy', '0', '⌫'],
    ];
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Mã PIN trò chuyện ẩn'),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            const ZaloAvatar(initials: 'PIN', color: ZaloColors.primary, size: 68),
            const SizedBox(height: 12),
            const Text('Nhập mã PIN 4 số', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            const Text('Hội thoại ẩn không hiển thị xem trước khi có tin nhắn mới.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12.5, color: ZaloColors.textSecondary)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (i) {
                final filled = i < _pin.length;
                return Container(
                  width: 50,
                  height: 54,
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: filled ? ZaloColors.brandSoft : ZaloColors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: filled ? ZaloColors.primary : ZaloColors.border, width: 1.5),
                  ),
                  child: Text(filled ? '●' : '', style: const TextStyle(fontSize: 20, color: ZaloColors.primary)),
                );
              }),
            ),
            const Spacer(),
            ...rows.map(
              (r) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: r.map((k) {
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => k == 'Hủy' ? Navigator.pop(context) : _tap(k),
                          child: Container(
                            height: 48,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: ZaloColors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: ZaloColors.border),
                            ),
                            child: Text(k, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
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

/// 2.18 Kho Ảnh, File & Link trong hội thoại
class MediaVaultScreen extends StatelessWidget {
  const MediaVaultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tiles = [
      (ZaloColors.primary, ZaloColors.skyAccent, 'UI High-Fi #1'),
      (ZaloColors.online, const Color(0xFF34D399), 'Flowchart #2'),
      (ZaloColors.violet, const Color(0xFFA78BFA), 'Prototype #3'),
      (ZaloColors.warning, const Color(0xFFFBBF24), 'Flutter #4'),
      (ZaloColors.pink, const Color(0xFFF472B6), 'Demo #5'),
      (const Color(0xFF0EA5E9), const Color(0xFF2DD4BF), 'ERD #6'),
    ];

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Ảnh, File, Link đã gửi'),
          bottom: const TabBar(
            indicatorColor: ZaloColors.white,
            labelColor: ZaloColors.white,
            unselectedLabelColor: Color(0xFFBFDBFE),
            tabs: [Tab(text: 'Ảnh/Video (84)'), Tab(text: 'File (26)'), Tab(text: 'Link (18)')],
          ),
        ),
        body: TabBarView(
          children: [
            GridView.builder(
              padding: const EdgeInsets.all(14),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 8, mainAxisSpacing: 8),
              itemCount: tiles.length,
              itemBuilder: (_, i) => ZaloMediaTile(startColor: tiles[i].$1, endColor: tiles[i].$2, label: tiles[i].$3, height: 110),
            ),
            ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                ZaloNavTile(icon: Icons.picture_as_pdf_rounded, iconColor: ZaloColors.danger, title: 'Zalo_BA_Spec_v1.0.pdf', trailingText: '4.8 MB'),
                ZaloNavTile(icon: Icons.design_services_rounded, iconColor: ZaloColors.violet, title: 'Zalo_HighFi_100Screens.fig', trailingText: '24.2 MB'),
                ZaloNavTile(icon: Icons.folder_zip_rounded, iconColor: ZaloColors.primary, title: 'Flutter_50Screens.zip', trailingText: '18.6 MB'),
              ],
            ),
            ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                ZaloNavTile(icon: Icons.link_rounded, title: 'figma.com/design/STnEYT5Ca5...', subtitle: 'Zalo High-Fi Prototype 100 Screens'),
                ZaloNavTile(icon: Icons.link_rounded, iconColor: ZaloColors.online, title: 'drive.google.com/Final-Project-2025', subtitle: 'Thư mục đề bài & template slide'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// 2.20 Giao việc trong nhóm (Zalo To-Do)
class GroupTodoScreen extends StatefulWidget {
  const GroupTodoScreen({super.key});

  @override
  State<GroupTodoScreen> createState() => _GroupTodoScreenState();
}

class _GroupTodoScreenState extends State<GroupTodoScreen> {
  final List<Map<String, dynamic>> _tasks = [
    {'title': 'Hoàn thiện 100 screens High-Fi trên Figma', 'who': 'Cả nhóm • Đã hoàn tất', 'done': true},
    {'title': 'Xuất 50 screens Front-end bằng Flutter', 'who': 'TV2 & TV5 • Hạn 20/12', 'done': true},
    {'title': 'Hoàn thiện 23 Slide + Phân tích 20 apps', 'who': 'TV1 & TV4 • Hạn 20/12', 'done': false},
    {'title': 'Quay Video Demo High-Fi & Thuyết trình 5 TV', 'who': '5 thành viên • Hạn 21/12', 'done': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Zalo To-Do — Công việc nhóm'),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _tasks.length,
        itemBuilder: (_, i) {
          final t = _tasks[i];
          final done = t['done'] as bool;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: ZaloCard(
              padding: EdgeInsets.zero,
              child: CheckboxListTile(
                value: done,
                activeColor: ZaloColors.online,
                title: Text(
                  t['title'] as String,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                    decoration: done ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Text(t['who'] as String, style: const TextStyle(fontSize: 12)),
                onChanged: (v) => setState(() => _tasks[i]['done'] = v ?? false),
              ),
            ),
          );
        },
      ),
    );
  }
}
