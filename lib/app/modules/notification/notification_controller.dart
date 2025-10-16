import 'package:get/get.dart';

class NotificationModel {
  final String id;
  final String title;
  final String body;
  final DateTime timestamp;
  final bool isRead;

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
    this.isRead = false,
  });
}

class NotificationsController extends GetxController {
  final RxList<NotificationModel> notifications = <NotificationModel>[].obs;
  final RxInt unreadCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _loadNotifications();
  }

  void _loadNotifications() {
    // Mock notifications
    final mockNotifications = [
      NotificationModel(
        id: '1',
        title: 'Welcome to the app!',
        body: 'Thank you for joining us. Explore all the features.',
        timestamp: DateTime.now().subtract(Duration(minutes: 30)),
      ),
      NotificationModel(
        id: '2',
        title: 'Profile Updated',
        body: 'Your profile information has been successfully updated.',
        timestamp: DateTime.now().subtract(Duration(hours: 2)),
        isRead: true,
      ),
      NotificationModel(
        id: '3',
        title: 'New Feature Available',
        body: 'Check out our new feature in the settings menu.',
        timestamp: DateTime.now().subtract(Duration(hours: 5)),
      ),
      NotificationModel(
        id: '4',
        title: 'Security Alert',
        body: 'Your password was changed successfully.',
        timestamp: DateTime.now().subtract(Duration(days: 1)),
        isRead: true,
      ),
    ];

    notifications.assignAll(mockNotifications);
    _updateUnreadCount();
  }

  void markAsRead(String id) {
    final index = notifications.indexWhere((n) => n.id == id);
    if (index != -1 && !notifications[index].isRead) {
      notifications[index] = NotificationModel(
        id: notifications[index].id,
        title: notifications[index].title,
        body: notifications[index].body,
        timestamp: notifications[index].timestamp,
        isRead: true,
      );
      notifications.refresh();
      _updateUnreadCount();
    }
  }

  void markAllAsRead() {
    for (int i = 0; i < notifications.length; i++) {
      if (!notifications[i].isRead) {
        notifications[i] = NotificationModel(
          id: notifications[i].id,
          title: notifications[i].title,
          body: notifications[i].body,
          timestamp: notifications[i].timestamp,
          isRead: true,
        );
      }
    }
    notifications.refresh();
    _updateUnreadCount();
  }

  void deleteNotification(String id) {
    notifications.removeWhere((n) => n.id == id);
    _updateUnreadCount();
  }

  void _updateUnreadCount() {
    unreadCount.value = notifications.where((n) => !n.isRead).length;
  }

  String formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}