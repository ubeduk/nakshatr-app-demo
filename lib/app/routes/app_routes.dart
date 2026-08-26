abstract class AppRoutes {
  // Existing production auth flow (kept, currently unreferenced by
  // initialRoute — see main.dart).
  static const splash = '/splash';
  static const welcome = '/welcome';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const otp = '/otp';

  // Demo build
  static const personaSelector = '/persona-selector';
  static const home = '/home';

  static const classroomAi = '/classroom-ai';
  static const classroomAiSession = '/classroom-ai/session';

  static const missionDetail = '/mission/:id';
  static const missionUnlock = '/mission/:id/unlock';
  static const missionApproaches = '/mission/:id/approaches';
  static const approachDetail = '/approach/:id';
  static const team = '/team/:id';

  static const competencyPassport = '/competency-passport';
  static const competencyDetail = '/competency/:id';
  static const recruiterVisibility = '/recruiter-visibility';

  static const opportunityDetail = '/opportunity/:id';
  static const alumniWorkDetail = '/alumni-work/:id';
  // Deliberately not nested under '/alumni-work/:id' — a sibling static path
  // there (e.g. '/alumni-work/add') is ambiguous with the dynamic :id
  // segment and gets swallowed by it, throwing "Bad state: No element" when
  // DemoRepository.alumniWorkById('add') fails to find a match.
  static const addAlumniWork = '/alumni-work-add';

  static const batch = '/batch/:id';
  static const previousBatch = '/batch/:id/previous';
  static const industryUpdateDetail = '/update/:id';
  static const notifications = '/notifications';

  static const employerHome = '/employer/home';
  static const employerTalent = '/employer/talent';
  static const employerStudentProfile = '/employer/student/:id';

  // Deferred (P2) — not registered yet, reserved:
  // Search polish, saved opportunities, additional alumni profiles, multiple employers.

  static String missionDetailPath(String id) => '/mission/$id';
  static String missionUnlockPath(String id) => '/mission/$id/unlock';
  static String missionApproachesPath(String id) => '/mission/$id/approaches';
  static String approachDetailPath(String id) => '/approach/$id';
  static String teamPath(String id) => '/team/$id';
  static String competencyDetailPath(String id) => '/competency/$id';
  static String opportunityDetailPath(String id) => '/opportunity/$id';
  static String alumniWorkDetailPath(String id) => '/alumni-work/$id';
  static String employerStudentProfilePath(String id) => '/employer/student/$id';
  static String batchPath(String id) => '/batch/$id';
  static String previousBatchPath(String id) => '/batch/$id/previous';
  static String industryUpdateDetailPath(String id) => '/update/$id';
}
