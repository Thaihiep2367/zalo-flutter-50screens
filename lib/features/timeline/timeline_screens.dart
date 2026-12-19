import 'package:flutter/material.dart';
import 'package:zalo_redesign/core/routes/app_routes.dart';
import 'package:zalo_redesign/core/theme/zalo_colors.dart';
import 'package:zalo_redesign/core/widgets/zalo_widgets.dart';

/// 5.1 Nhật ký (Timeline Feed + Story 24h)
class TimelineFeedScreen extends StatefulWidget {
  const TimelineFeedScreen({super.key});

  @override
  State<TimelineFeedScreen> createState() => _TimelineFeedScreenState();
}

class _TimelineFeedScreenState extends State<TimelineFeedScreen> {
  bool _liked = true;
  int _likes = 24;

  @override
  Widget build(BuildContext context) {
    final stories = [
      ('Lan Nguyễn', 'LN', ZaloColors.primary, ZaloColors.skyAccent),
      ('Trần Hùng', 'TH', ZaloColors.warning, const Color(0xFFEA580C)),
      ('Minh Thư', 'MT', ZaloColors.online, const Color(0xFF047857)),
    ];

    return Scaffold(
      appBar: ZaloSearchAppBar(
        hint: 'Tìm kiếm nhật ký, khoảnh khắc...',
        onSearchTap: () => Navigator.pushNamed(context, AppRoutes.globalSearch),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_note_rounded, color: ZaloColors.white),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.createPost),
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded, color: ZaloColors.white),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.feedNotifications),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          // Composer card
          ZaloCard(
            onTap: () => Navigator.pushNamed(context, AppRoutes.createPost),
            child: Column(
              children: [
                const Row(
                  children: [
                    ZaloAvatar(initials: 'TH', color: ZaloColors.primary, size: 38),
                    SizedBox(width: 10),
                    Text('Hôm nay bạn thế nào?', style: TextStyle(color: ZaloColors.textSecondary, fontSize: 14)),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _pill(context, 'Ảnh', ZaloColors.online, AppRoutes.photoEditor),
                    const SizedBox(width: 8),
                    _pill(context, 'Đăng bài', ZaloColors.primary, AppRoutes.createPost),
                    const SizedBox(width: 8),
                    _pill(context, 'Kỷ niệm', ZaloColors.warning, AppRoutes.memories),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Stories 24h strip
          ZaloCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Khoảnh khắc (Story 24h)', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5)),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, AppRoutes.storyArchive),
                      child: const Text('Kho lưu trữ ›', style: TextStyle(color: ZaloColors.primary, fontSize: 12, fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 118,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pushNamed(context, AppRoutes.createStory),
                        child: Container(
                          width: 84,
                          margin: const EdgeInsets.only(right: 10),
                          decoration: BoxDecoration(
                            color: ZaloColors.brandSoft,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: ZaloColors.primary, width: 1.4),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ZaloAvatar(initials: '+', color: ZaloColors.primary, size: 34),
                              SizedBox(height: 6),
                              Text('Tạo mới', style: TextStyle(color: ZaloColors.primary, fontWeight: FontWeight.w700, fontSize: 11.5)),
                            ],
                          ),
                        ),
                      ),
                      ...stories.map(
                        (st) => GestureDetector(
                          onTap: () => Navigator.pushNamed(context, AppRoutes.storyViewer),
                          child: Container(
                            width: 84,
                            margin: const EdgeInsets.only(right: 10),
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [st.$3, st.$4]),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ZaloAvatar(initials: st.$2, color: ZaloColors.darkBg, size: 28),
                                Text(st.$1, style: const TextStyle(color: ZaloColors.white, fontWeight: FontWeight.w700, fontSize: 11), maxLines: 2),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Sample Feed Post
          ZaloCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, AppRoutes.profileTimeline),
                  child: const Row(
                    children: [
                      ZaloAvatar(initials: 'LN', color: ZaloColors.online, size: 38),
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Lan Nguyễn', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                          Text('18 phút trước • Tất cả bạn bè', style: TextStyle(fontSize: 11.5, color: ZaloColors.textSecondary)),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                const Text('Hoàn thành trọn bộ 100 screens Figma & 50 screens Flutter cho đồ án UX/UI cuối kỳ!'),
                const SizedBox(height: 10),
                ZaloMediaTile(
                  startColor: ZaloColors.primary,
                  endColor: ZaloColors.violet,
                  label: 'Album UX/UI Workshop • 1/3',
                  icon: Icons.photo_library_rounded,
                  height: 170,
                  onTap: () => Navigator.pushNamed(context, AppRoutes.postDetail),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    TextButton.icon(
                      onPressed: () => setState(() {
                        _liked = !_liked;
                        _likes += _liked ? 1 : -1;
                      }),
                      icon: Icon(_liked ? Icons.favorite_rounded : Icons.favorite_border_rounded, color: ZaloColors.danger, size: 20),
                      label: Text('$_likes Thích', style: const TextStyle(color: ZaloColors.danger, fontWeight: FontWeight.w700)),
                    ),
                    const SizedBox(width: 8),
                    TextButton.icon(
                      onPressed: () => Navigator.pushNamed(context, AppRoutes.postDetail),
                      icon: const Icon(Icons.mode_comment_outlined, size: 19),
                      label: const Text('6 Bình luận'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pill(BuildContext context, String label, Color color, String route) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(99),
        onTap: () => Navigator.pushNamed(context, route),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 7),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: ZaloColors.alpha(color, 0.12),
            borderRadius: BorderRadius.circular(99),
          ),
          child: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 12)),
        ),
      ),
    );
  }
}

/// 5.2 Đăng bài Nhật ký & 4 mức quyền xem Zalo
class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  String _scope = 'Tất cả bạn bè (Mặc định)';

  @override
  Widget build(BuildContext context) {
    final scopes = [
      'Tất cả bạn bè (Mặc định)',
      'Bạn bè tôi chọn (Whitelist)',
      'Bạn bè ngoại trừ (Blacklist)',
      'Chỉ mình tôi (Private)',
    ];
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Tạo bài viết Nhật ký'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ZaloSectionTitle('Chọn 1 trong 4 mức quyền xem Zalo'),
          ZaloCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: scopes.map((s) {
                return RadioListTile<String>(
                  dense: true,
                  title: Text(s, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                  value: s,
                  groupValue: _scope,
                  activeColor: ZaloColors.primary,
                  onChanged: (v) {
                    if (v != null) setState(() => _scope = v);
                  },
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),
          const ZaloInput(label: 'Nội dung trạng thái', hint: 'Bạn đang nghĩ gì? Nhấn @ để gắn thẻ bạn bè...'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: ZaloMediaTile(startColor: ZaloColors.primary, endColor: ZaloColors.skyAccent, label: 'Ảnh 1', height: 100, onTap: () => Navigator.pushNamed(context, AppRoutes.photoEditor))),
              const SizedBox(width: 8),
              Expanded(child: ZaloMediaTile(startColor: ZaloColors.online, endColor: const Color(0xFF34D399), label: 'Ảnh 2', height: 100)),
            ],
          ),
          const SizedBox(height: 18),
          ZaloButton(
            label: 'Đăng lên Nhật ký',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Đã đăng bài với quyền: $_scope')));
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}

/// 5.3 Chi tiết bài viết & Bình luận khép kín (Gửi bình luận thật)
class PostDetailScreen extends StatefulWidget {
  const PostDetailScreen({super.key});

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  final _ctrl = TextEditingController();
  final List<Map<String, String>> _comments = [
    {'who': 'Trần Hùng', 'msg': 'Bản High-Fi & Flutter màu xanh Zalo chuẩn quá ông ơi!', 'time': '12 phút'},
    {'who': 'Lan Nguyễn (Tác giả)', 'msg': '@Trần Hùng cảm ơn ông, tối quay demo nhé!', 'time': '8 phút'},
  ];

  void _addComment() {
    final t = _ctrl.text.trim();
    if (t.isEmpty) return;
    setState(() {
      _comments.add({'who': 'Thái Hồng Hiệp', 'msg': t, 'time': 'Vừa xong'});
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
      appBar: ZaloAppBar(title: 'Bình luận (${_comments.length})'),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const ZaloMediaTile(startColor: ZaloColors.primary, endColor: ZaloColors.violet, label: 'Ảnh bài viết gốc • Lan Nguyễn', height: 150),
                const SizedBox(height: 10),
                ZaloCard(
                  color: ZaloColors.brandSoft,
                  padding: const EdgeInsets.all(10),
                  child: const Text(
                    'Quy tắc bình luận khép kín Zalo: Chỉ bạn chung của tác giả và người bình luận mới thấy bình luận của nhau.',
                    style: TextStyle(fontSize: 11.5, color: ZaloColors.primaryDark, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(height: 12),
                ..._comments.map(
                  (c) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ZaloCard(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(c['who']!, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                          const SizedBox(height: 3),
                          Text(c['msg']!, style: const TextStyle(fontSize: 13)),
                          const SizedBox(height: 4),
                          Text('${c['time']} • Trả lời', style: const TextStyle(fontSize: 11, color: ZaloColors.textMuted)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            color: Theme.of(context).cardColor,
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _ctrl,
                      onSubmitted: (_) => _addComment(),
                      decoration: InputDecoration(
                        hintText: 'Nhập bình luận...',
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
                    child: IconButton(icon: const Icon(Icons.send_rounded, color: ZaloColors.white, size: 18), onPressed: _addComment),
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

/// 5.4 Xem Khoảnh khắc (Story 24h Viewer)
class StoryViewerScreen extends StatelessWidget {
  const StoryViewerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [ZaloColors.primary, ZaloColors.pink]),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: List.generate(
                    3,
                    (i) => Expanded(
                      child: Container(
                        height: 4,
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        decoration: BoxDecoration(
                          color: ZaloColors.alpha(ZaloColors.white, i == 0 ? 1 : 0.35),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const ZaloAvatar(initials: 'LN', color: ZaloColors.online, size: 38),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Lan Nguyễn', style: TextStyle(color: ZaloColors.white, fontWeight: FontWeight.w700)),
                          Text('2 giờ trước • Tự ẩn sau 22 giờ', style: TextStyle(color: Colors.white70, fontSize: 11.5)),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded, color: ZaloColors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.auto_awesome_rounded, color: ZaloColors.white, size: 64),
                const SizedBox(height: 12),
                const Text(
                  'Khoảnh khắc Team UX/UI\n100 Screens High-Fi & 50 Screens Flutter!',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: ZaloColors.white, fontSize: 19, fontWeight: FontWeight.w800),
                ),
                const Spacer(),
                const Text('18 bạn bè đã xem • 5 lượt thả tim', style: TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 10),
                const ZaloInput(label: '', hint: 'Gửi tin nhắn trả lời khoảnh khắc...'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 5.5 Đăng Khoảnh khắc mới (Create Story 24h)
class CreateStoryScreen extends StatelessWidget {
  const CreateStoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Tạo Khoảnh khắc (24h)'),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Expanded(
              child: ZaloMediaTile(
                startColor: ZaloColors.skyAccent,
                endColor: ZaloColors.violet,
                label: 'Xem trước Camera / Ảnh Story 9:16 (Tối đa 30s)',
                icon: Icons.camera_alt_rounded,
                height: 400,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                Chip(label: Text('Chữ Aa')),
                Chip(label: Text('Sticker')),
                Chip(label: Text('Nhạc nền')),
                Chip(label: Text('Cắt 30s')),
              ],
            ),
            const SizedBox(height: 12),
            ZaloButton(
              label: 'Đăng lên Khoảnh khắc (Lưu 24h)',
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

/// 5.6 Thông báo & Quyền riêng tư Nhật ký
class FeedNotificationsScreen extends StatefulWidget {
  const FeedNotificationsScreen({super.key});

  @override
  State<FeedNotificationsScreen> createState() => _FeedNotificationsScreenState();
}

class _FeedNotificationsScreenState extends State<FeedNotificationsScreen> {
  bool _strangerView = false;
  bool _strangerComment = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Hoạt động & Quyền Nhật ký'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ZaloSectionTitle('Thông báo mới nhất'),
          const ZaloNavTile(icon: Icons.comment_rounded, title: 'Trần Hùng đã bình luận bài viết của bạn', trailingText: '12p'),
          const ZaloNavTile(icon: Icons.favorite_rounded, iconColor: ZaloColors.danger, title: 'Lan Nguyễn và 23 người đã thả tim', trailingText: '18p'),
          const ZaloSectionTitle('Quyền riêng tư Nhật ký'),
          ZaloCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Cho người lạ xem 10 bài gần nhất', style: TextStyle(fontSize: 13.5)),
                  activeColor: ZaloColors.primary,
                  value: _strangerView,
                  onChanged: (v) => setState(() => _strangerView = v),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Cho người lạ bình luận bài viết', style: TextStyle(fontSize: 13.5)),
                  activeColor: ZaloColors.primary,
                  value: _strangerComment,
                  onChanged: (v) => setState(() => _strangerComment = v),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 5.9 Chỉnh sửa ảnh Nhật ký (Interactive Filter Editor)
class PhotoEditorScreen extends StatefulWidget {
  const PhotoEditorScreen({super.key});

  @override
  State<PhotoEditorScreen> createState() => _PhotoEditorScreenState();
}

class _PhotoEditorScreenState extends State<PhotoEditorScreen> {
  int _filterIdx = 1;
  final _filters = [
    ('Gốc', ZaloColors.primary, ZaloColors.skyAccent),
    ('Rực rỡ', ZaloColors.online, ZaloColors.primary),
    ('Hoàng hôn', ZaloColors.warning, ZaloColors.pink),
    ('Đen trắng', ZaloColors.darkSurface, ZaloColors.textSecondary),
  ];

  @override
  Widget build(BuildContext context) {
    final cur = _filters[_filterIdx];
    return Scaffold(
      backgroundColor: ZaloColors.darkBg,
      appBar: const ZaloAppBar(title: 'Chỉnh sửa ảnh Nhật ký'),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ZaloMediaTile(
                startColor: cur.$2,
                endColor: cur.$3,
                label: 'Bộ lọc đang áp dụng: ${cur.$1}',
                icon: Icons.auto_fix_high_rounded,
                height: 380,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: List.generate(_filters.length, (i) {
                final a = _filterIdx == i;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Center(child: Text(_filters[i].$1, style: const TextStyle(fontSize: 11.5))),
                      selected: a,
                      selectedColor: ZaloColors.primary,
                      labelStyle: TextStyle(color: a ? ZaloColors.white : ZaloColors.textPrimary),
                      onSelected: (_) => setState(() => _filterIdx = i),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 14),
            ZaloButton(label: 'Lưu chỉnh sửa ảnh', onPressed: () => Navigator.pop(context)),
          ],
        ),
      ),
    );
  }
}

/// 5.15 Kho lưu trữ Khoảnh khắc (Story Archive sau 24h)
class StoryArchiveScreen extends StatelessWidget {
  const StoryArchiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pals = [
      (ZaloColors.primary, ZaloColors.skyAccent, '18/12'),
      (ZaloColors.pink, ZaloColors.danger, '16/12'),
      (ZaloColors.online, const Color(0xFF047857), '14/12'),
      (ZaloColors.warning, const Color(0xFFD97706), '12/12'),
      (ZaloColors.violet, const Color(0xFF6366F1), '10/12'),
      (const Color(0xFF0EA5E9), const Color(0xFF2DD4BF), '08/12'),
    ];
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Kho lưu trữ Story (Riêng tư)'),
      body: GridView.builder(
        padding: const EdgeInsets.all(14),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 8, mainAxisSpacing: 8, childAspectRatio: 0.72),
        itemCount: pals.length,
        itemBuilder: (_, i) => ZaloMediaTile(
          startColor: pals[i].$1,
          endColor: pals[i].$2,
          label: 'Story ${pals[i].$3}',
          onTap: () => Navigator.pushNamed(context, AppRoutes.storyViewer),
        ),
      ),
    );
  }
}

/// 5.16 Kỷ niệm — Ngày này năm xưa
class MemoriesScreen extends StatelessWidget {
  const MemoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Kỷ niệm — Ngày này năm xưa'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ZaloCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('1 NĂM TRƯỚC — 19/12/2025', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, color: ZaloColors.primary)),
                const SizedBox(height: 6),
                const Text('Kỷ niệm ngày bảo vệ đồ án đầu tiên cùng nhóm 5 thành viên!', style: TextStyle(fontSize: 14)),
                const SizedBox(height: 10),
                const ZaloMediaTile(startColor: ZaloColors.warning, endColor: ZaloColors.pink, label: '38 lượt thích • 11 bình luận', height: 210),
                const SizedBox(height: 14),
                ZaloButton(label: 'Chia sẻ lại lên Nhật ký', onPressed: () => Navigator.pushNamed(context, AppRoutes.createPost)),
                const SizedBox(height: 8),
                ZaloButton(label: 'Gửi vào nhóm chat bạn bè', secondary: true, onPressed: () => Navigator.pushNamed(context, AppRoutes.groupChat)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 5.17 Trang Nhật ký cá nhân (Profile Timeline)
class ProfileTimelineScreen extends StatelessWidget {
  const ProfileTimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ZaloAppBar(title: 'Trang Nhật ký cá nhân'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ZaloMediaTile(startColor: ZaloColors.primary, endColor: ZaloColors.skyAccent, label: 'Ảnh bìa Thái Hồng Hiệp', height: 130),
          const SizedBox(height: 12),
          const Row(
            children: [
              ZaloAvatar(initials: 'TH', color: ZaloColors.primary, size: 60, online: true),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Thái Hồng Hiệp', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                  Text('UX/UI Designer • 248 bạn bè • 42 ảnh', style: TextStyle(fontSize: 12, color: ZaloColors.textSecondary)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          const ZaloMediaTile(startColor: ZaloColors.violet, endColor: ZaloColors.pink, label: 'Bài đăng 19/12 • Hoàn tất 50 Screens Flutter', height: 170),
          const SizedBox(height: 14),
          ZaloButton(label: '+ Đăng trạng thái mới', onPressed: () => Navigator.pushNamed(context, AppRoutes.createPost)),
        ],
      ),
    );
  }
}
