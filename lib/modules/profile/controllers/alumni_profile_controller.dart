import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../data/models/alumni_work.dart';
import '../../../data/repositories/demo_repository.dart';

class AlumniProfileController extends GetxController {
  final Alumnus alumnus = DemoRepository.mira;

  void openWork(String id) => Get.toNamed(AppRoutes.alumniWorkDetailPath(id));
}
