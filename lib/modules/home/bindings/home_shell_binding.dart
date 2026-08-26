import 'package:get/get.dart';

import '../../../data/models/persona.dart';
import '../../explore/controllers/explore_controller.dart';
import '../../journey/controllers/journey_controller.dart';
import '../../opportunities/controllers/opportunities_controller.dart';
import '../../profile/controllers/alumni_profile_controller.dart';
import '../../profile/controllers/student_profile_controller.dart';
import '../controllers/alumni_home_controller.dart';
import '../controllers/home_shell_controller.dart';
import '../controllers/student_home_controller.dart';

class HomeShellBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeShellController>(() => HomeShellController());

    final args = Get.arguments;
    final persona = args is Map && args['persona'] is Persona ? args['persona'] as Persona : Persona.student;

    if (persona == Persona.alumni) {
      Get.lazyPut<AlumniHomeController>(() => AlumniHomeController());
      Get.lazyPut<AlumniProfileController>(() => AlumniProfileController());
    } else {
      Get.lazyPut<StudentHomeController>(() => StudentHomeController());
      Get.lazyPut<StudentProfileController>(() => StudentProfileController());
    }

    Get.lazyPut<JourneyController>(() => JourneyController());
    Get.lazyPut<ExploreController>(() => ExploreController());
    Get.lazyPut<OpportunitiesController>(() => OpportunitiesController());
  }
}
