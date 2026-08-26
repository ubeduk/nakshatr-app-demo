import 'package:get/get.dart';

import '../../../app/state/demo_state_controller.dart';
import '../../../data/models/opportunity.dart';
import '../../../data/models/organization.dart';
import '../../../data/repositories/demo_repository.dart';

class OpportunityDetailController extends GetxController {
  final DemoStateController demoState = Get.find<DemoStateController>();
  late final Opportunity opportunity;
  late final Organization organization;

  @override
  void onInit() {
    super.onInit();
    final id = Get.parameters['id'] ?? DemoRepository.opportunities.first.id;
    opportunity = DemoRepository.opportunityById(id);
    organization = DemoRepository.organizationById(opportunity.orgId);
  }

  InterestState get interestState => demoState.interestFor(opportunity.id);

  void expressInterest() => demoState.expressInterest(opportunity.id);
}
