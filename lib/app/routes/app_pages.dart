import 'package:get/get.dart';
import 'package:nakshatr/modules/alumni_work/bindings/add_alumni_work_binding.dart';
import 'package:nakshatr/modules/alumni_work/bindings/alumni_work_detail_binding.dart';
import 'package:nakshatr/modules/alumni_work/views/add_alumni_work_view.dart';
import 'package:nakshatr/modules/alumni_work/views/alumni_work_detail_view.dart';
import 'package:nakshatr/modules/batch/bindings/batch_binding.dart';
import 'package:nakshatr/modules/batch/bindings/previous_batch_binding.dart';
import 'package:nakshatr/modules/batch/views/batch_view.dart';
import 'package:nakshatr/modules/batch/views/previous_batch_view.dart';
import 'package:nakshatr/modules/classroom_ai/bindings/classroom_ai_binding.dart';
import 'package:nakshatr/modules/classroom_ai/views/classroom_ai_intro_view.dart';
import 'package:nakshatr/modules/classroom_ai/views/classroom_ai_session_view.dart';
import 'package:nakshatr/modules/employer/bindings/employer_home_binding.dart';
import 'package:nakshatr/modules/employer/bindings/employer_student_profile_binding.dart';
import 'package:nakshatr/modules/employer/bindings/employer_talent_binding.dart';
import 'package:nakshatr/modules/employer/views/employer_home_view.dart';
import 'package:nakshatr/modules/employer/views/employer_student_profile_view.dart';
import 'package:nakshatr/modules/employer/views/employer_talent_view.dart';
import 'package:nakshatr/modules/home/bindings/home_shell_binding.dart';
import 'package:nakshatr/modules/home/views/home_shell.dart';
import 'package:nakshatr/modules/journey/bindings/approach_detail_binding.dart';
import 'package:nakshatr/modules/journey/bindings/approaches_binding.dart';
import 'package:nakshatr/modules/journey/bindings/mission_detail_binding.dart';
import 'package:nakshatr/modules/journey/bindings/mission_unlock_binding.dart';
import 'package:nakshatr/modules/journey/bindings/team_binding.dart';
import 'package:nakshatr/modules/journey/views/approach_detail_view.dart';
import 'package:nakshatr/modules/journey/views/approaches_view.dart';
import 'package:nakshatr/modules/journey/views/mission_detail_view.dart';
import 'package:nakshatr/modules/journey/views/mission_unlock_view.dart';
import 'package:nakshatr/modules/journey/views/team_view.dart';
import 'package:nakshatr/modules/login/bindings/login_binding.dart';
import 'package:nakshatr/modules/login/bindings/otp_binding.dart';
import 'package:nakshatr/modules/login/views/login_view.dart';
import 'package:nakshatr/modules/login/views/otp_view.dart';
import 'package:nakshatr/modules/onboarding/%20bindings/onboarding_binding.dart';
import 'package:nakshatr/modules/onboarding/%20bindings/onboarding_binding1.dart';
import 'package:nakshatr/modules/onboarding/views/onboarding_view.dart';
import 'package:nakshatr/modules/onboarding/views/welcome_view.dart';
import 'package:nakshatr/modules/notifications/bindings/notifications_binding.dart';
import 'package:nakshatr/modules/notifications/views/notifications_view.dart';
import 'package:nakshatr/modules/opportunities/bindings/industry_update_detail_binding.dart';
import 'package:nakshatr/modules/opportunities/bindings/opportunity_detail_binding.dart';
import 'package:nakshatr/modules/opportunities/views/industry_update_detail_view.dart';
import 'package:nakshatr/modules/opportunities/views/opportunity_detail_view.dart';
import 'package:nakshatr/modules/persona_selector/bindings/persona_selector_binding.dart';
import 'package:nakshatr/modules/persona_selector/views/persona_selector_view.dart';
import 'package:nakshatr/modules/profile/bindings/competency_detail_binding.dart';
import 'package:nakshatr/modules/profile/bindings/competency_passport_binding.dart';
import 'package:nakshatr/modules/profile/bindings/recruiter_visibility_binding.dart';
import 'package:nakshatr/modules/profile/views/competency_detail_view.dart';
import 'package:nakshatr/modules/profile/views/competency_passport_view.dart';
import 'package:nakshatr/modules/profile/views/recruiter_visibility_view.dart';
import 'package:nakshatr/modules/splash/%20bindings/splash_binding.dart';

import '../../modules/splash/views/splash_view.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = <GetPage>[
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),

    GetPage(
      name: AppRoutes.welcome,
      page: () => const WelcomeView(),
      binding: WelcomeBinding(),
    ),

    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.otp,
      page: () => const OtpView(),
      binding: OtpBinding(),
    ),

    // ==========================================================
    // DEMO BUILD
    // ==========================================================

    GetPage(
      name: AppRoutes.personaSelector,
      page: () => const PersonaSelectorView(),
      binding: PersonaSelectorBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeShell(),
      binding: HomeShellBinding(),
    ),

    GetPage(
      name: AppRoutes.classroomAi,
      page: () => const ClassroomAiIntroView(),
      binding: ClassroomAiBinding(),
    ),
    GetPage(
      name: AppRoutes.classroomAiSession,
      page: () => const ClassroomAiSessionView(),
      binding: ClassroomAiBinding(),
    ),

    GetPage(
      name: AppRoutes.missionDetail,
      page: () => const MissionDetailView(),
      binding: MissionDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.missionUnlock,
      page: () => const MissionUnlockView(),
      binding: MissionUnlockBinding(),
    ),
    GetPage(
      name: AppRoutes.missionApproaches,
      page: () => const ApproachesView(),
      binding: ApproachesBinding(),
    ),
    GetPage(
      name: AppRoutes.approachDetail,
      page: () => const ApproachDetailView(),
      binding: ApproachDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.team,
      page: () => const TeamView(),
      binding: TeamBinding(),
    ),

    GetPage(
      name: AppRoutes.competencyPassport,
      page: () => const CompetencyPassportView(),
      binding: CompetencyPassportBinding(),
    ),
    GetPage(
      name: AppRoutes.competencyDetail,
      page: () => const CompetencyDetailView(),
      binding: CompetencyDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.recruiterVisibility,
      page: () => const RecruiterVisibilityView(),
      binding: RecruiterVisibilityBinding(),
    ),

    GetPage(
      name: AppRoutes.opportunityDetail,
      page: () => const OpportunityDetailView(),
      binding: OpportunityDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.industryUpdateDetail,
      page: () => const IndustryUpdateDetailView(),
      binding: IndustryUpdateDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.alumniWorkDetail,
      page: () => const AlumniWorkDetailView(),
      binding: AlumniWorkDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.addAlumniWork,
      page: () => const AddAlumniWorkView(),
      binding: AddAlumniWorkBinding(),
    ),

    GetPage(
      name: AppRoutes.batch,
      page: () => const BatchView(),
      binding: BatchBinding(),
    ),
    GetPage(
      name: AppRoutes.previousBatch,
      page: () => const PreviousBatchView(),
      binding: PreviousBatchBinding(),
    ),

    GetPage(
      name: AppRoutes.notifications,
      page: () => const NotificationsView(),
      binding: NotificationsBinding(),
    ),

    GetPage(
      name: AppRoutes.employerHome,
      page: () => const EmployerHomeView(),
      binding: EmployerHomeBinding(),
    ),
    GetPage(
      name: AppRoutes.employerTalent,
      page: () => const EmployerTalentView(),
      binding: EmployerTalentBinding(),
    ),
    GetPage(
      name: AppRoutes.employerStudentProfile,
      page: () => const EmployerStudentProfileView(),
      binding: EmployerStudentProfileBinding(),
    ),
  ];
}
