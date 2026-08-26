import 'package:get/get.dart';

import '../../../data/models/notification.dart';
import '../../../data/repositories/demo_repository.dart';

class NotificationsController extends GetxController {
  List<AppNotification> get notifications => DemoRepository.notifications;
}
