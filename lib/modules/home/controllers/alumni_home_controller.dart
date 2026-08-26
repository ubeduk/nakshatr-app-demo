import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/state/demo_state_controller.dart';
import '../../../data/models/alumni_work.dart';
import '../../../data/models/batch.dart';
import '../../../data/repositories/demo_repository.dart';

class AlumniHomeController extends GetxController {
  final DemoStateController demoState = Get.find<DemoStateController>();
  final Alumnus alumnus = DemoRepository.mira;
  final Batch batch = DemoRepository.batchNkt00;

  // Tutorial spotlight target.
  final yourJourneyCardKey = GlobalKey();

  List<AlumniWork> get recentWork => DemoRepository.alumniWork;

  int get publishedCount => DemoRepository.alumniWork.length;

  void openWork(String id) => Get.toNamed(AppRoutes.alumniWorkDetailPath(id));
  void openOpportunity(String id) => Get.toNamed(AppRoutes.opportunityDetailPath(id));
  void addWork() => Get.toNamed(AppRoutes.addAlumniWork);
  void viewCertificate() => Get.snackbar(
        'Verified Course Record',
        '${batch.name} — ${batch.courseDates}',
      );
}
