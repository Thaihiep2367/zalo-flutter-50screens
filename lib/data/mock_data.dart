import 'package:flutter/material.dart';
import 'package:zalo_redesign/core/theme/zalo_colors.dart';

class MockConversation {
  final String id;
  final String name;
  final String initials;
  final Color color;
  final String preview;
  final String time;
  final int unread;
  final bool online;
  final bool pinned;
  final bool isGroup;
  final bool isCloud;

  const MockConversation({
    required this.id,
    required this.name,
    required this.initials,
    required this.color,
    required this.preview,
    required this.time,
    this.unread = 0,
    this.online = false,
    this.pinned = false,
    this.isGroup = false,
    this.isCloud = false,
  });
}

class MockMessage {
  final String sender;
  final String initials;
  final Color color;
  final String text;
  final String time;
  final bool isMe;
  final String? replyQuote;
  final bool isFile;

  const MockMessage({
    required this.sender,
    required this.initials,
    required this.color,
    required this.text,
    required this.time,
    required this.isMe,
    this.replyQuote,
    this.isFile = false,
  });
}

class MockData {
  MockData._();

  static const List<MockConversation> conversations = [
    MockConversation(
      id: 'cloud',
      name: 'Cloud của tôi',
      initials: 'CL',
      color: ZaloColors.primary,
      preview: 'File: Zalo_HighFi_100Screens.fig',
      time: '14:28',
      online: true,
      pinned: true,
      isCloud: true,
    ),
    MockConversation(
      id: 'group',
      name: 'Dự án Zalo UX/UI (5)',
      initials: 'DA',
      color: ZaloColors.violet,
      preview: 'Hiệp: @All xem bản Flutter 50 screens nhé!',
      time: '2 phút',
      unread: 5,
      online: true,
      pinned: true,
      isGroup: true,
    ),
    MockConversation(
      id: 'lan',
      name: 'Lan Nguyễn',
      initials: 'LN',
      color: ZaloColors.online,
      preview: 'Đã gửi 3 ảnh HD • Đã xem ✓✓',
      time: '15 phút',
      online: true,
    ),
    MockConversation(
      id: 'hung',
      name: 'Trần Hùng (Dev Lead)',
      initials: 'TH',
      color: ZaloColors.warning,
      preview: 'Cuộc gọi video • 14 phút',
      time: '11:45',
      online: true,
    ),
    MockConversation(
      id: 'oa',
      name: 'Đại học Đồng Tháp (OA)',
      initials: 'OA',
      color: ZaloColors.skyAccent,
      preview: 'Nhắc lịch nộp đồ án UX/UI trước 21/12',
      time: 'Hôm qua',
    ),
    MockConversation(
      id: 'family',
      name: 'Gia đình thân yêu (6)',
      initials: 'GĐ',
      color: ZaloColors.pink,
      preview: 'Mẹ: Cuối tuần về ăn cơm nha con',
      time: 'T6',
      isGroup: true,
    ),
    MockConversation(
      id: 'thu',
      name: 'Minh Thư (QA)',
      initials: 'MT',
      color: Color(0xFF6366F1),
      preview: 'Checklist kiểm thử 50 screens PASS!',
      time: 'T5',
      online: true,
    ),
  ];

  static const List<MockMessage> directMessages = [
    MockMessage(
      sender: 'Lan Nguyễn',
      initials: 'LN',
      color: ZaloColors.online,
      text: 'Mình vừa chốt xong bộ 100 screens High-Fi trên Figma rồi nè!',
      time: '14:22',
      isMe: false,
    ),
    MockMessage(
      sender: 'Lan Nguyễn',
      initials: 'LN',
      color: ZaloColors.online,
      text: 'Zalo_HighFi_Kit_v1.fig • 18.4 MB',
      time: '14:23',
      isMe: false,
      isFile: true,
    ),
    MockMessage(
      sender: 'Bạn',
      initials: 'TH',
      color: ZaloColors.primary,
      text: 'Đẹp chuẩn màu Zalo #0068FF luôn! Mình đang xuất 50 screens Flutter để đạt trần 10 điểm.',
      time: '14:25 • Đã xem ✓✓',
      isMe: true,
      replyQuote: 'Lan Nguyễn: Mình vừa chốt xong bộ 100 screens High-Fi...',
    ),
  ];

  static const List<Map<String, dynamic>> friends = [
    {'name': 'Lan Nguyễn', 'init': 'LN', 'color': ZaloColors.online, 'role': 'UI/UX Designer', 'online': true},
    {'name': 'Trần Hùng', 'init': 'TH', 'color': ZaloColors.warning, 'role': 'Dev Lead', 'online': true},
    {'name': 'Minh Thư', 'init': 'MT', 'color': ZaloColors.violet, 'role': 'QA Engineer', 'online': true},
    {'name': 'Phạm Quang Huy', 'init': 'QH', 'color': Color(0xFFF97316), 'role': 'Business Analyst', 'online': false},
    {'name': 'Anh Tuấn', 'init': 'AT', 'color': ZaloColors.skyAccent, 'role': 'Project Manager', 'online': false},
  ];
}
