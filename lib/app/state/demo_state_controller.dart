import 'package:get/get.dart';

import '../../data/demo_ids.dart';
import '../../data/models/alumni_work.dart';
import '../../data/models/mission.dart';
import '../../data/models/opportunity.dart';
import '../../data/models/persona.dart';

/// Global, resettable demo state. Registered once as a permanent singleton
/// (see InitialBinding) so it survives every persona-switch route replace.
class DemoStateController extends GetxController {
  final Rx<Persona?> currentPersona = Rx<Persona?>(null);
  final RxBool mission12Completed = false.obs;
  final RxBool recruiterVisibility = false.obs;
  final RxMap<String, InterestState> opportunityInterest = <String, InterestState>{}.obs;
  final Rx<AlumniSubmissionState> alumniSubmissionState = AlumniSubmissionState.draft.obs;
  final RxInt invitationsSent = 0.obs;

  void selectPersona(Persona persona) => currentPersona.value = persona;

  void completeMission12() => mission12Completed.value = true;

  void setRecruiterVisibility(bool value) => recruiterVisibility.value = value;

  InterestState interestFor(String opportunityId) =>
      opportunityInterest[opportunityId] ?? InterestState.notInterested;

  void expressInterest(String opportunityId) =>
      opportunityInterest[opportunityId] = InterestState.interestSent;

  void submitAlumniWork() => alumniSubmissionState.value = AlumniSubmissionState.pendingReview;

  void sendInvitation() => invitationsSent.value++;

  /// Mission 12's real completion lives here, not on the static [Mission]
  /// object — this resolves the display status screens should render.
  ///
  /// `mission12Completed.value` is read unconditionally (not short-circuited
  /// behind the id check) so that every call — including for missions other
  /// than Mission 12 — registers an Rx dependency. Without this, wrapping
  /// Obx/GetX widgets around a call for a non-Mission-12 mission subscribes
  /// to nothing and GetX throws "improper use of GetX" at build time.
  MissionStatus effectiveStatus(Mission mission) {
    final mission12Done = mission12Completed.value;
    if (mission.id == DemoIds.mission12 && mission12Done) {
      return MissionStatus.completed;
    }
    return mission.status;
  }

  void demoReset() {
    mission12Completed.value = false;
    recruiterVisibility.value = false;
    opportunityInterest.clear();
    alumniSubmissionState.value = AlumniSubmissionState.draft;
    invitationsSent.value = 0;
  }
}
