import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../data/models/industry_update.dart';
import '../../../data/models/opportunity.dart';
import '../../../data/repositories/demo_repository.dart';

class OpportunitiesController extends GetxController {
  static const filterLabels = ['All', 'Internships', 'Competitions', 'Field Testing'];

  final selectedFilter = 0.obs;
  void selectFilter(int index) => selectedFilter.value = index;

  List<Opportunity> get opportunities {
    final all = DemoRepository.opportunities;
    switch (selectedFilter.value) {
      case 1:
        return all.where((o) => o.type == OpportunityType.internship).toList();
      case 2:
        return all.where((o) => o.type == OpportunityType.competition).toList();
      case 3:
        return all.where((o) => o.type == OpportunityType.fieldTest).toList();
      default:
        return all;
    }
  }

  List<IndustryUpdate> get updates => DemoRepository.industryUpdates;

  void openOpportunity(String id) => Get.toNamed(AppRoutes.opportunityDetailPath(id));
  void openUpdate(String id) => Get.toNamed(AppRoutes.industryUpdateDetailPath(id));
}
