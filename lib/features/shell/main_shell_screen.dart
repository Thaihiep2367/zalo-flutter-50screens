import 'package:flutter/material.dart';
import 'package:zalo_redesign/core/theme/zalo_colors.dart';
import 'package:zalo_redesign/features/calls_contacts/calls_contacts_screens.dart';
import 'package:zalo_redesign/features/chat/chat_screens.dart';
import 'package:zalo_redesign/features/cloud_profile/cloud_profile_screens.dart';
import 'package:zalo_redesign/features/timeline/timeline_screens.dart';

/// Main 5-Tab Zalo Navigation Shell (Tin nhắn, Danh bạ, Khám phá, Nhật ký, Cá nhân)
class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _index = 0;

  final List<Widget> _tabs = const [
    ChatListScreen(),
    ContactsScreen(),
    ExploreScreen(),
    TimelineFeedScreen(),
    MeHubScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _tabs),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: ZaloColors.primary,
        unselectedItemColor: ZaloColors.textMuted,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_rounded), label: 'Tin nhắn'),
          BottomNavigationBarItem(icon: Icon(Icons.contacts_rounded), label: 'Danh bạ'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: 'Khám phá'),
          BottomNavigationBarItem(icon: Icon(Icons.access_time_filled_rounded), label: 'Nhật ký'),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Cá nhân'),
        ],
      ),
    );
  }
}
