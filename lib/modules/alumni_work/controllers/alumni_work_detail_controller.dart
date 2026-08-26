import 'package:get/get.dart';

import '../../../data/models/alumni_work.dart';
import '../../../data/repositories/demo_repository.dart';

class AlumniWorkDetailController extends GetxController {
  late final AlumniWork work;

  @override
  void onInit() {
    super.onInit();
    final id = Get.parameters['id'] ?? DemoRepository.alumniWork.first.id;
    work = DemoRepository.alumniWorkById(id);
  }
}
