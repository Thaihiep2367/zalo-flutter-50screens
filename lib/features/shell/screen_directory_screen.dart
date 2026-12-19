import 'package:flutter/material.dart';
import 'package:zalo_redesign/core/routes/app_routes.dart';
import 'package:zalo_redesign/core/theme/zalo_colors.dart';
import 'package:zalo_redesign/core/widgets/zalo_widgets.dart';

/// Interactive 50-Screen Directory for Lecturer Grading & Team Demo
class ScreenDirectoryScreen extends StatelessWidget {
  const ScreenDirectoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final modules = [
      ('Phần 1 — Xác thực & QR (10 Screens)', ZaloColors.primary, AppRoutes.allScreens.where((s) => s.module == 1).toList()),
      ('Phần 2 — Nhắn tin & Nhóm (10 Screens)', ZaloColors.violet, AppRoutes.allScreens.where((s) => s.module == 2).toList()),
      ('Phần 3 — Cuộc gọi, Danh bạ & OA (10 Screens)', ZaloColors.online, AppRoutes.allScreens.where((s) => s.module == 3).toList()),
      ('Phần 4 — Cloud, Tìm kiếm & Cá nhân (10 Screens)', ZaloColors.warning, AppRoutes.allScreens.where((s) => s.module == 4).toList()),
      ('Phần 5 — Nhật ký & Story 24h (10 Screens)', ZaloColors.pink, AppRoutes.allScreens.where((s) => s.module == 5).toList()),
    ];

    return Scaffold(
      appBar: ZaloAppBar(
        title: 'Danh mục 50 Screens Flutter',
        subtitle: 'Chạm vào bất kỳ màn hình nào để mở demo',
        actions: [
          TextButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(context, AppRoutes.shell, (_) => false),
            child: const Text('5-Tab App', style: TextStyle(color: ZaloColors.white, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          for (final mod in modules) ...[
            ZaloSectionTitle(mod.$1),
            ...mod.$3.map(
              (item) => ZaloNavTile(
                icon: Icons.phone_android_rounded,
                iconColor: mod.$2,
                title: '${item.code}  ${item.title}',
                trailingText: 'Mở',
                trailingColor: mod.$2,
                onTap: () => Navigator.pushNamed(context, item.route),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
