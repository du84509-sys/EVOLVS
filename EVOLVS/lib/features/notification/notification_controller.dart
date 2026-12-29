import 'package:get/get.dart';

enum NotificationTab {
  all('All', 'No notifications yet.'),
  requests('Requests', 'No requests yet.'),
  sent('Sent', 'No sent requests yet.');

  const NotificationTab(this.label, this.emptyMessage);

  final String label;
  final String emptyMessage;
}

class NotificationsController extends GetxController {
  final _selectedTab = NotificationTab.all.obs;

  NotificationTab get selectedTab => _selectedTab.value;

  void selectTab(NotificationTab tab) {
    _selectedTab.value = tab;
  }
}