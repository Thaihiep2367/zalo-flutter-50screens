import 'package:flutter/material.dart';
import 'package:zalo_redesign/features/auth/auth_screens.dart';
import 'package:zalo_redesign/features/calls_contacts/calls_contacts_screens.dart';
import 'package:zalo_redesign/features/chat/chat_screens.dart';
import 'package:zalo_redesign/features/cloud_profile/cloud_profile_screens.dart';
import 'package:zalo_redesign/features/shell/main_shell_screen.dart';
import 'package:zalo_redesign/features/shell/screen_directory_screen.dart';
import 'package:zalo_redesign/features/timeline/timeline_screens.dart';

class ScreenMeta {
  final int module;
  final String code;
  final String title;
  final String route;

  const ScreenMeta(this.module, this.code, this.title, this.route);
}

class AppRoutes {
  AppRoutes._();

  // Shell & Grading Showcase
  static const String shell = '/shell';
  static const String directory = '/directory';

  // Part 1: Auth & Security (10 screens)
  static const String onboarding = '/';
  static const String login = '/auth/login';
  static const String otpVerify = '/auth/otp';
  static const String qrLoginConfirm = '/auth/qr-confirm';
  static const String passwordRecovery = '/auth/recovery';
  static const String deviceSecurity = '/auth/devices';
  static const String registerName = '/auth/register-name';
  static const String registerPhone = '/auth/register-phone';
  static const String registerProfile = '/auth/register-profile';
  static const String appLock = '/auth/app-lock';

  // Part 2: Messaging & Group (10 screens)
  static const String chatList = '/chat/list';
  static const String chatDetail = '/chat/detail';
  static const String groupChat = '/chat/group';
  static const String messageActions = '/chat/actions';
  static const String createGroup = '/chat/create-group';
  static const String groupSettings = '/chat/group-settings';
  static const String createPoll = '/chat/create-poll';
  static const String hiddenPin = '/chat/hidden-pin';
  static const String mediaVault = '/chat/media-vault';
  static const String groupTodo = '/chat/todo';

  // Part 3: Calls, Contacts & OA (10 screens)
  static const String incomingAudioCall = '/call/incoming-audio';
  static const String incomingVideoCall = '/call/incoming-video';
  static const String activeAudioCall = '/call/active-audio';
  static const String activeVideoCall = '/call/active-video';
  static const String groupCall = '/call/group';
  static const String callHistory = '/call/history';
  static const String contacts = '/contacts/list';
  static const String addFriend = '/contacts/add-friend';
  static const String friendRequests = '/contacts/requests';
  static const String officialAccount = '/contacts/oa';

  // Part 4: Cloud, Search, Backup & Privacy (10 screens)
  static const String meHub = '/me/hub';
  static const String myCloud = '/me/cloud';
  static const String globalSearch = '/me/search';
  static const String backupRestore = '/me/backup';
  static const String restoreProgress = '/me/restore-progress';
  static const String editProfile = '/me/edit-profile';
  static const String privacySettings = '/me/privacy';
  static const String storageManager = '/me/storage';
  static const String themeSettings = '/me/theme';
  static const String explore = '/me/explore';

  // Part 5: Timeline & Story 24h (10 screens)
  static const String timelineFeed = '/timeline/feed';
  static const String createPost = '/timeline/create-post';
  static const String postDetail = '/timeline/post-detail';
  static const String storyViewer = '/timeline/story-viewer';
  static const String createStory = '/timeline/create-story';
  static const String feedNotifications = '/timeline/notifications';
  static const String photoEditor = '/timeline/photo-editor';
  static const String storyArchive = '/timeline/story-archive';
  static const String memories = '/timeline/memories';
  static const String profileTimeline = '/timeline/profile';

  /// Complete registry of all 50 coded screens (5 Modules x 10 Screens)
  static const List<ScreenMeta> allScreens = [
    // Part 1 (10)
    ScreenMeta(1, '1.1', 'Onboarding / Chào mừng', onboarding),
    ScreenMeta(1, '1.2', 'Đăng nhập SĐT & Mật khẩu', login),
    ScreenMeta(1, '1.3', 'Xác thực OTP (6 chữ số)', otpVerify),
    ScreenMeta(1, '1.4', 'Quét QR & Xác nhận PC', qrLoginConfirm),
    ScreenMeta(1, '1.5', 'Khôi phục mật khẩu & 3 bạn', passwordRecovery),
    ScreenMeta(1, '1.6', 'Quản lý thiết bị & 2FA', deviceSecurity),
    ScreenMeta(1, '1.7', 'Đăng ký — Tên hiển thị', registerName),
    ScreenMeta(1, '1.8', 'Đăng ký — Số điện thoại', registerPhone),
    ScreenMeta(1, '1.9', 'Đăng ký — Hồ sơ & Giới tính', registerProfile),
    ScreenMeta(1, '1.18', 'Khóa ứng dụng (FaceID/PIN)', appLock),

    // Part 2 (10)
    ScreenMeta(2, '2.1', 'Danh sách Tin nhắn', chatList),
    ScreenMeta(2, '2.2', 'Khung Chat 1-1', chatDetail),
    ScreenMeta(2, '2.3', 'Khung Chat Nhóm + Poll', groupChat),
    ScreenMeta(2, '2.4', 'Tương tác tin & Thu hồi', messageActions),
    ScreenMeta(2, '2.5', 'Tạo nhóm mới', createGroup),
    ScreenMeta(2, '2.6', 'Tùy chọn & Phân quyền nhóm', groupSettings),
    ScreenMeta(2, '2.7', 'Tạo Bình chọn (Poll)', createPoll),
    ScreenMeta(2, '2.8', 'Ẩn trò chuyện (Mã PIN 4 số)', hiddenPin),
    ScreenMeta(2, '2.18', 'Kho Ảnh, File & Link', mediaVault),
    ScreenMeta(2, '2.20', 'Giao việc nhóm (Zalo To-Do)', groupTodo),

    // Part 3 (10)
    ScreenMeta(3, '3.1', 'Cuộc gọi thoại đến', incomingAudioCall),
    ScreenMeta(3, '3.2', 'Cuộc gọi video đến', incomingVideoCall),
    ScreenMeta(3, '3.4', 'Cuộc gọi thoại đang diễn ra', activeAudioCall),
    ScreenMeta(3, '3.5', 'Cuộc gọi Video HD (PiP)', activeVideoCall),
    ScreenMeta(3, '3.8', 'Cuộc gọi nhóm 2×2 (SFU)', groupCall),
    ScreenMeta(3, '3.10', 'Lịch sử & Cuộc gọi nhỡ', callHistory),
    ScreenMeta(3, '3.11', 'Danh bạ (Bạn bè/Nhóm/OA)', contacts),
    ScreenMeta(3, '3.12', 'Thêm bạn & Mã QR cá nhân', addFriend),
    ScreenMeta(3, '3.14', 'Lời mời kết bạn đã nhận', friendRequests),
    ScreenMeta(3, '3.17', 'Trang Official Account (OA)', officialAccount),

    // Part 4 (10)
    ScreenMeta(4, '4.1', 'Tab Cá nhân (Me Hub)', meHub),
    ScreenMeta(4, '4.2', 'Cloud của tôi (My Cloud)', myCloud),
    ScreenMeta(4, '4.5', 'Tìm kiếm toàn cục', globalSearch),
    ScreenMeta(4, '4.7', 'Sao lưu & Khôi phục E2E', backupRestore),
    ScreenMeta(4, '4.9', 'Tiến trình Khôi phục', restoreProgress),
    ScreenMeta(4, '4.11', 'Chỉnh sửa Hồ sơ cá nhân', editProfile),
    ScreenMeta(4, '4.12', 'Cài đặt Quyền riêng tư', privacySettings),
    ScreenMeta(4, '4.15', 'Quản lý Dung lượng & Cache', storageManager),
    ScreenMeta(4, '4.18', 'Giao diện Light / Dark Mode', themeSettings),
    ScreenMeta(4, '4.19', 'Tab Khám phá (Tiện ích)', explore),

    // Part 5 (10)
    ScreenMeta(5, '5.1', 'Nhật ký (Timeline Feed)', timelineFeed),
    ScreenMeta(5, '5.2', 'Đăng bài & 4 mức quyền xem', createPost),
    ScreenMeta(5, '5.3', 'Chi tiết bài & Bình luận kín', postDetail),
    ScreenMeta(5, '5.4', 'Xem Khoảnh khắc (Story 24h)', storyViewer),
    ScreenMeta(5, '5.5', 'Đăng Khoảnh khắc mới', createStory),
    ScreenMeta(5, '5.6', 'Thông báo & Quyền Nhật ký', feedNotifications),
    ScreenMeta(5, '5.9', 'Chỉnh sửa ảnh Nhật ký', photoEditor),
    ScreenMeta(5, '5.15', 'Kho lưu trữ Story (Archive)', storyArchive),
    ScreenMeta(5, '5.16', 'Kỷ niệm — Ngày này năm xưa', memories),
    ScreenMeta(5, '5.17', 'Trang Nhật ký cá nhân', profileTimeline),
  ];

  static Map<String, WidgetBuilder> get builders => {
        shell: (_) => const MainShellScreen(),
        directory: (_) => const ScreenDirectoryScreen(),

        // Part 1
        onboarding: (_) => const OnboardingScreen(),
        login: (_) => const LoginScreen(),
        otpVerify: (_) => const OtpVerifyScreen(),
        qrLoginConfirm: (_) => const QrLoginConfirmScreen(),
        passwordRecovery: (_) => const PasswordRecoveryScreen(),
        deviceSecurity: (_) => const DeviceSecurityScreen(),
        registerName: (_) => const RegisterNameScreen(),
        registerPhone: (_) => const RegisterPhoneScreen(),
        registerProfile: (_) => const RegisterProfileScreen(),
        appLock: (_) => const AppLockScreen(),

        // Part 2
        chatList: (_) => const ChatListScreen(),
        chatDetail: (_) => const ChatDetailScreen(),
        groupChat: (_) => const GroupChatScreen(),
        messageActions: (_) => const MessageActionsScreen(),
        createGroup: (_) => const CreateGroupScreen(),
        groupSettings: (_) => const GroupSettingsScreen(),
        createPoll: (_) => const CreatePollScreen(),
        hiddenPin: (_) => const HiddenPinScreen(),
        mediaVault: (_) => const MediaVaultScreen(),
        groupTodo: (_) => const GroupTodoScreen(),

        // Part 3
        incomingAudioCall: (_) => const IncomingAudioCallScreen(),
        incomingVideoCall: (_) => const IncomingVideoCallScreen(),
        activeAudioCall: (_) => const ActiveAudioCallScreen(),
        activeVideoCall: (_) => const ActiveVideoCallScreen(),
        groupCall: (_) => const GroupCallScreen(),
        callHistory: (_) => const CallHistoryScreen(),
        contacts: (_) => const ContactsScreen(),
        addFriend: (_) => const AddFriendScreen(),
        friendRequests: (_) => const FriendRequestsScreen(),
        officialAccount: (_) => const OfficialAccountScreen(),

        // Part 4
        meHub: (_) => const MeHubScreen(),
        myCloud: (_) => const MyCloudScreen(),
        globalSearch: (_) => const GlobalSearchScreen(),
        backupRestore: (_) => const BackupRestoreScreen(),
        restoreProgress: (_) => const RestoreProgressScreen(),
        editProfile: (_) => const EditProfileScreen(),
        privacySettings: (_) => const PrivacySettingsScreen(),
        storageManager: (_) => const StorageManagerScreen(),
        themeSettings: (_) => const ThemeSettingsScreen(),
        explore: (_) => const ExploreScreen(),

        // Part 5
        timelineFeed: (_) => const TimelineFeedScreen(),
        createPost: (_) => const CreatePostScreen(),
        postDetail: (_) => const PostDetailScreen(),
        storyViewer: (_) => const StoryViewerScreen(),
        createStory: (_) => const CreateStoryScreen(),
        feedNotifications: (_) => const FeedNotificationsScreen(),
        photoEditor: (_) => const PhotoEditorScreen(),
        storyArchive: (_) => const StoryArchiveScreen(),
        memories: (_) => const MemoriesScreen(),
        profileTimeline: (_) => const ProfileTimelineScreen(),
      };
}
