import '../demo_ids.dart';
import '../models/alumni_work.dart';
import '../models/batch.dart';
import '../models/competency.dart';
import '../models/evidence.dart';
import '../models/industry_update.dart';
import '../models/journey_day.dart';
import '../models/mission.dart';
import '../models/notification.dart';
import '../models/opportunity.dart';
import '../models/organization.dart';
import '../models/student.dart';
import '../models/team.dart';

/// Single source of truth for the Nakshatr demo dataset. Static, in-memory,
/// no JSON/backend — one coherent fictional dataset shared by every screen.
abstract class DemoRepository {
  DemoRepository._();

  static const instructorName = 'Prof. Rohan Mehta';

  // ==========================================================
  // STUDENT / TEAM / BATCH
  // ==========================================================

  static const aarav = Student(
    id: DemoIds.studentAarav,
    name: 'Aarav Patel',
    initials: 'AP',
    username: '@aarav.patel',
    about: 'Passionate about building reliable drone systems.',
    focusAreas: ['avionics', 'troubleshooting', 'systems'],
    teamId: DemoIds.teamVega,
    batchId: DemoIds.batchNkt01,
    currentDay: 12,
    totalDays: 30,
    currentMissionId: DemoIds.mission12,
  );

  static const teamVega = Team(
    id: DemoIds.teamVega,
    name: 'Team Vega',
    batchId: DemoIds.batchNkt01,
    missionsVerified: 11,
    totalMissions: 30,
    strengths: ['Hands-on Execution', 'Effective Communication'],
    members: [
      TeamMember(id: 'member_aarav', name: 'Aarav Patel', role: 'Systems Diagnosis', initials: 'AP'),
      TeamMember(id: 'member_diya', name: 'Diya Sharma', role: 'Documentation', initials: 'DS'),
      TeamMember(id: 'member_kabir', name: 'Kabir Nair', role: 'Bench Testing', initials: 'KN'),
      TeamMember(id: 'member_ishaan', name: 'Ishaan Verma', role: 'Build & Wiring', initials: 'IV'),
      TeamMember(id: 'member_sneha', name: 'Sneha Reddy', role: 'Team Communication', initials: 'SR'),
    ],
  );

  static const batchNkt01 = Batch(
    id: DemoIds.batchNkt01,
    name: 'Bhavnagar Pilot Batch 01',
    location: 'Bhavnagar, Gujarat',
    learnerCount: 30,
    teamCount: 6,
    courseDates: 'Started 30 days ago · Day 12 of 30',
  );

  static const batchNkt00 = Batch(
    id: DemoIds.batchNkt00,
    name: 'Bhavnagar Pilot Batch 00',
    location: 'Bhavnagar, Gujarat',
    learnerCount: 24,
    teamCount: 5,
    courseDates: 'Completed · 6 months ago',
    graduated: true,
    standoutNote:
        'Alumna Mira Shah went on to lead field testing of an agricultural drone '
        'prototype — one of several projects that carried this batch\'s work forward.',
  );

  static const teamOrion = Team(
    id: DemoIds.teamOrion,
    name: 'Team Orion',
    batchId: DemoIds.batchNkt01,
    missionsVerified: 10,
    totalMissions: 30,
    strengths: ['Fast Diagnosis', 'Clean Documentation'],
    workHighlights: [
      'Diagnosed Mission 12\'s signal fault with a continuity-test-first approach, '
          'isolating it to a single connector pin.',
      'Completed 10 of 30 missions with zero rework flagged by instructors.',
    ],
    members: [
      TeamMember(id: 'member_orion_1', name: 'Vikram Shah', role: 'Team Lead', initials: 'VS'),
      TeamMember(id: 'member_orion_2', name: 'Ananya Rao', role: 'Bench Testing', initials: 'AR'),
      TeamMember(id: 'member_orion_3', name: 'Rohan Iyer', role: 'Documentation', initials: 'RI'),
    ],
  );

  static const teamAstra = Team(
    id: DemoIds.teamAstra,
    name: 'Team Astra',
    batchId: DemoIds.batchNkt01,
    missionsVerified: 10,
    totalMissions: 30,
    strengths: ['Measurement Discipline', 'Consistent Pace'],
    workHighlights: [
      'Traced Mission 12\'s fault by measuring signal directly at the receiver output '
          'before touching the harness.',
      'Logged instrument readings against expected values for every mission this month.',
    ],
    members: [
      TeamMember(id: 'member_astra_1', name: 'Priya Menon', role: 'Team Lead', initials: 'PM'),
      TeamMember(id: 'member_astra_2', name: 'Arjun Desai', role: 'Systems Diagnosis', initials: 'AD'),
      TeamMember(id: 'member_astra_3', name: 'Kavya Pillai', role: 'Team Communication', initials: 'KP'),
    ],
  );

  static const teamNova = Team(
    id: DemoIds.teamNova,
    name: 'Team Nova',
    batchId: DemoIds.batchNkt01,
    missionsVerified: 9,
    totalMissions: 30,
    strengths: ['Sharp Visual Inspection', 'Quick Iteration'],
    workHighlights: [
      'Spotted Mission 12\'s partially seated connector by eye during a routine inspection pass.',
      'Rebuilt their bench-test rig mid-batch to catch faults earlier in the process.',
    ],
    members: [
      TeamMember(id: 'member_nova_1', name: 'Sanya Kapoor', role: 'Team Lead', initials: 'SK'),
      TeamMember(id: 'member_nova_2', name: 'Aditya Joshi', role: 'Build & Wiring', initials: 'AJ'),
      TeamMember(id: 'member_nova_3', name: 'Meera Nambiar', role: 'Bench Testing', initials: 'MN'),
    ],
  );

  static const teamLyra = Team(
    id: DemoIds.teamLyra,
    name: 'Team Lyra',
    batchId: DemoIds.batchNkt01,
    missionsVerified: 8,
    totalMissions: 30,
    strengths: ['Steady Progress', 'Strong Handoffs'],
    workHighlights: [
      'Verified 8 missions with consistent instructor sign-off on the first attempt.',
      'Maintains a shared troubleshooting log the whole team references before each mission.',
    ],
    members: [
      TeamMember(id: 'member_lyra_1', name: 'Farhan Sheikh', role: 'Team Lead', initials: 'FS'),
      TeamMember(id: 'member_lyra_2', name: 'Ritika Bose', role: 'Documentation', initials: 'RB'),
      TeamMember(id: 'member_lyra_3', name: 'Devansh Rathi', role: 'Systems Diagnosis', initials: 'DR'),
    ],
  );

  static const teamPegasus = Team(
    id: DemoIds.teamPegasus,
    name: 'Team Pegasus',
    batchId: DemoIds.batchNkt01,
    missionsVerified: 8,
    totalMissions: 30,
    strengths: ['Careful Planning', 'Calm Under Pressure'],
    workHighlights: [
      'Recovered from an early wiring setback to verify 8 missions with no repeated failures.',
      'Pairs a rotating "mission captain" role across teammates for every attempt.',
    ],
    members: [
      TeamMember(id: 'member_pegasus_1', name: 'Ishita Chawla', role: 'Team Lead', initials: 'IC'),
      TeamMember(id: 'member_pegasus_2', name: 'Yash Malhotra', role: 'Build & Wiring', initials: 'YM'),
      TeamMember(id: 'member_pegasus_3', name: 'Naina Bhatt', role: 'Bench Testing', initials: 'NB'),
    ],
  );

  static const otherTeams = [teamOrion, teamAstra, teamNova, teamLyra, teamPegasus];
  static const allBatchTeams = [teamVega, teamOrion, teamAstra, teamNova, teamLyra, teamPegasus];

  static const popularTopics = [
    ('#Signal-Loss', 24),
    ('#Telemetry', 18),
    ('#Power-Systems', 12),
    ('#Flight-Controller', 12),
  ];

  // ==========================================================
  // MISSIONS
  // ==========================================================

  static const mission1 = Mission(
    id: DemoIds.mission1,
    day: 1,
    title: 'Wake the System',
    status: MissionStatus.completed,
    summary:
        'Team Vega powered on the drone for the first time and mapped every subsystem that '
        'comes alive during boot, before touching anything else.',
    teamId: DemoIds.teamVega,
    evidenceIds: [DemoIds.evidenceBootSequence],
  );

  static const mission2 = Mission(
    id: DemoIds.mission2,
    day: 2,
    title: 'Break the Machine',
    status: MissionStatus.completed,
    summary:
        'Team Vega intentionally introduced a controlled fault to learn how the system fails '
        'before learning how to fix it.',
    teamId: DemoIds.teamVega,
    evidenceIds: [DemoIds.evidenceFaultInjection],
  );

  static const mission3 = Mission(
    id: DemoIds.mission3,
    day: 3,
    title: 'Follow the Power',
    status: MissionStatus.completed,
    summary:
        'Team Vega traced the power path from battery to every downstream component, '
        'measuring voltage at each stage along the way.',
    teamId: DemoIds.teamVega,
    evidenceIds: [DemoIds.evidencePowerPath, DemoIds.evidencePowerBoard],
  );

  static const mission4 = Mission(
    id: DemoIds.mission4,
    day: 4,
    title: 'Follow the Command',
    status: MissionStatus.completed,
    summary:
        'Team Vega mapped how a command signal travels from controller input to motor '
        'response, the same chain Mission 11 would later put under a microscope.',
    teamId: DemoIds.teamVega,
    evidenceIds: [DemoIds.evidenceCommandPath, DemoIds.evidenceCommandFlowNote],
    competencyIds: [DemoIds.competencySystemDiagnosis],
  );

  static const mission5 = Mission(
    id: DemoIds.mission5,
    day: 5,
    title: 'The Missing Link',
    status: MissionStatus.completed,
    summary:
        'Team Vega found a damaged connector that explained an intermittent fault the batch '
        'had been chasing for two days.',
    teamId: DemoIds.teamVega,
    evidenceIds: [DemoIds.evidenceConnectorInspection],
  );

  static const mission6 = Mission(
    id: DemoIds.mission6,
    day: 6,
    title: 'Read the Signal',
    status: MissionStatus.completed,
    summary:
        'Team Vega learned to read raw signal data off the bench and translate it into a '
        'plain-language diagnosis for the rest of the batch.',
    teamId: DemoIds.teamVega,
    evidenceIds: [DemoIds.evidenceSignalWaveform, DemoIds.evidenceBriefingNote],
    competencyIds: [DemoIds.competencyTeamCommunication],
  );

  static const mission7 = Mission(
    id: DemoIds.mission7,
    day: 7,
    title: 'Chase the Noise',
    status: MissionStatus.completed,
    summary:
        'Team Vega hunted down electrical interference that was quietly corrupting sensor '
        'readings during flight.',
    teamId: DemoIds.teamVega,
    evidenceIds: [DemoIds.evidenceNoiseChase],
  );

  static const mission8 = Mission(
    id: DemoIds.mission8,
    day: 8,
    title: 'Isolate the Fault',
    status: MissionStatus.completed,
    summary:
        'Team Vega narrowed a system-wide symptom down to a single faulty component using '
        'evidence, not guesswork — the turning point of the batch.',
    teamId: DemoIds.teamVega,
    evidenceIds: [DemoIds.evidenceIsolatedComponent, DemoIds.evidenceBenchTestFault],
    competencyIds: [DemoIds.competencySystemDiagnosis, DemoIds.competencyEvidenceTroubleshooting],
  );

  static const mission9 = Mission(
    id: DemoIds.mission9,
    day: 9,
    title: 'Prove the Fix',
    status: MissionStatus.completed,
    summary:
        'Team Vega repaired the fault isolated on Day 8, then had to prove — with instructor-'
        'verified evidence — that the fix actually held under load.',
    teamId: DemoIds.teamVega,
    evidenceIds: [DemoIds.evidenceFixVerification, DemoIds.evidencePostRepairPhoto],
    competencyIds: [DemoIds.competencyTransferContext],
  );

  static const mission10 = Mission(
    id: DemoIds.mission10,
    day: 10,
    title: 'Close the Loop',
    status: MissionStatus.completed,
    summary:
        'Team Vega documented the full fault-to-fix trail from the past nine days before '
        'starting the command-signal investigation in Mission 11.',
    teamId: DemoIds.teamVega,
    evidenceIds: [DemoIds.evidenceDiagnosticTrail],
  );

  static const mission11 = Mission(
    id: DemoIds.mission11,
    day: 11,
    title: 'Trace the Command',
    status: MissionStatus.completed,
    summary:
        'Team Vega traced how a command signal travels from the controller to the flight '
        'controller, verifying each link in the chain with real measurements.',
    teamId: DemoIds.teamVega,
    evidenceIds: [
      DemoIds.evidenceWiringPhoto,
      DemoIds.evidenceBenchTest,
      DemoIds.evidenceMeasurement,
      DemoIds.evidenceTeamObservation,
      DemoIds.evidenceInstructorVerification,
    ],
    competencyIds: [
      DemoIds.competencySystemDiagnosis,
      DemoIds.competencyEvidenceTroubleshooting,
      DemoIds.competencyTeamCommunication,
    ],
    approachIds: [DemoIds.approachOrionM11, DemoIds.approachAstraM11, DemoIds.approachNovaM11],
  );

  static const mission12 = Mission(
    id: DemoIds.mission12,
    day: 12,
    title: 'Signal Lost',
    status: MissionStatus.active,
    summary:
        'The drone powers on, but commands never reach the flight controller. Team Vega must '
        'diagnose why command is not reaching the flight controller.',
    teamId: DemoIds.teamVega,
    approachIds: [DemoIds.approachOrion, DemoIds.approachAstra, DemoIds.approachNova],
  );

  static const missions = [
    mission1,
    mission2,
    mission3,
    mission4,
    mission5,
    mission6,
    mission7,
    mission8,
    mission9,
    mission10,
    mission11,
    mission12,
  ];

  static const _earlyMissions = [
    mission1,
    mission2,
    mission3,
    mission4,
    mission5,
    mission6,
    mission7,
    mission8,
    mission9,
    mission10,
  ];

  static final List<JourneyDayEntry> journeyTimeline = [
    for (final m in _earlyMissions)
      JourneyDayEntry(
        day: m.day,
        title: m.title,
        status: MissionStatus.completed,
        missionId: m.id,
      ),
    JourneyDayEntry(
      day: mission11.day,
      title: mission11.title,
      status: MissionStatus.completed,
      missionId: mission11.id,
    ),
    JourneyDayEntry(
      day: mission12.day,
      title: mission12.title,
      status: MissionStatus.active,
      missionId: mission12.id,
    ),
    for (var day = 13; day <= 30; day++)
      JourneyDayEntry(day: day, title: 'Locked', status: MissionStatus.locked),
  ];

  static const evidence = [
    Evidence(
      id: DemoIds.evidenceBootSequence,
      missionId: DemoIds.mission1,
      type: EvidenceType.photo,
      caption: 'Boot sequence photo — every subsystem powering on',
    ),
    Evidence(
      id: DemoIds.evidenceFaultInjection,
      missionId: DemoIds.mission2,
      type: EvidenceType.video,
      caption: 'Fault-injection clip — controlled failure test',
    ),
    Evidence(
      id: DemoIds.evidencePowerPath,
      missionId: DemoIds.mission3,
      type: EvidenceType.measurement,
      caption: 'Multimeter reading — battery to ESC power path',
    ),
    Evidence(
      id: DemoIds.evidencePowerBoard,
      missionId: DemoIds.mission3,
      type: EvidenceType.photo,
      caption: 'Power distribution board photo',
    ),
    Evidence(
      id: DemoIds.evidenceCommandPath,
      missionId: DemoIds.mission4,
      type: EvidenceType.photo,
      caption: 'Command path photo — controller to receiver',
    ),
    Evidence(
      id: DemoIds.evidenceCommandFlowNote,
      missionId: DemoIds.mission4,
      type: EvidenceType.note,
      caption: 'Team notes — command flow diagram',
    ),
    Evidence(
      id: DemoIds.evidenceConnectorInspection,
      missionId: DemoIds.mission5,
      type: EvidenceType.photo,
      caption: 'Connector inspection photo — the missing link',
    ),
    Evidence(
      id: DemoIds.evidenceSignalWaveform,
      missionId: DemoIds.mission6,
      type: EvidenceType.measurement,
      caption: 'Oscilloscope reading — signal waveform',
    ),
    Evidence(
      id: DemoIds.evidenceBriefingNote,
      missionId: DemoIds.mission6,
      type: EvidenceType.note,
      caption: 'Briefing notes shared with the batch',
    ),
    Evidence(
      id: DemoIds.evidenceNoiseChase,
      missionId: DemoIds.mission7,
      type: EvidenceType.video,
      caption: 'Noise-chase clip — isolating the interference source',
    ),
    Evidence(
      id: DemoIds.evidenceIsolatedComponent,
      missionId: DemoIds.mission8,
      type: EvidenceType.photo,
      caption: 'Isolated component photo',
    ),
    Evidence(
      id: DemoIds.evidenceBenchTestFault,
      missionId: DemoIds.mission8,
      type: EvidenceType.measurement,
      caption: 'Bench-test reading confirming the fault',
    ),
    Evidence(
      id: DemoIds.evidenceFixVerification,
      missionId: DemoIds.mission9,
      type: EvidenceType.verification,
      caption: 'Instructor verification — fix confirmed under load',
    ),
    Evidence(
      id: DemoIds.evidencePostRepairPhoto,
      missionId: DemoIds.mission9,
      type: EvidenceType.photo,
      caption: 'Post-repair photo',
    ),
    Evidence(
      id: DemoIds.evidenceDiagnosticTrail,
      missionId: DemoIds.mission10,
      type: EvidenceType.note,
      caption: 'Full diagnostic trail — fault-to-fix documentation',
    ),
    Evidence(
      id: DemoIds.evidenceWiringPhoto,
      missionId: DemoIds.mission11,
      type: EvidenceType.photo,
      caption: 'Wiring photo — controller-to-receiver link',
    ),
    Evidence(
      id: DemoIds.evidenceBenchTest,
      missionId: DemoIds.mission11,
      type: EvidenceType.video,
      caption: 'Bench-test clip — command signal at receiver',
    ),
    Evidence(
      id: DemoIds.evidenceMeasurement,
      missionId: DemoIds.mission11,
      type: EvidenceType.measurement,
      caption: 'Multimeter reading at flight controller input',
    ),
    Evidence(
      id: DemoIds.evidenceTeamObservation,
      missionId: DemoIds.mission11,
      type: EvidenceType.note,
      caption: 'Team observation card — signal chain notes',
    ),
    Evidence(
      id: DemoIds.evidenceInstructorVerification,
      missionId: DemoIds.mission11,
      type: EvidenceType.verification,
      caption: 'Instructor verification — Mission 11 confirmed',
    ),
    Evidence(
      id: DemoIds.evidenceWiringPhotoM12,
      missionId: DemoIds.mission12,
      type: EvidenceType.photo,
      caption: 'Wiring photo — receiver connector',
    ),
    Evidence(
      id: DemoIds.evidenceBenchTestM12,
      missionId: DemoIds.mission12,
      type: EvidenceType.video,
      caption: 'Bench-test clip — restored command signal',
    ),
    Evidence(
      id: DemoIds.evidenceMeasurementM12,
      missionId: DemoIds.mission12,
      type: EvidenceType.measurement,
      caption: 'Multimeter reading — connector continuity',
    ),
  ];

  static const approaches = [
    ApproachSummary(
      id: DemoIds.approachOrionM11,
      missionId: DemoIds.mission11,
      teamName: 'Team Orion',
      title: 'Continuity test first',
      summary: 'Ran a continuity test end-to-end before tracing the command path stage by stage.',
      discovery:
          'Ruled out a full wiring break in minutes, which pointed them straight at the '
          'connector stage instead of a long harness search.',
      keySteps: [
        'Ran continuity test across the full harness',
        'Isolated the break to a single stage',
        'Confirmed with a second measurement',
        'Documented the fault location',
      ],
    ),
    ApproachSummary(
      id: DemoIds.approachAstraM11,
      missionId: DemoIds.mission11,
      teamName: 'Team Astra',
      title: 'Multimeter voltage check',
      summary: 'Measured voltage at each stage of the command path with a multimeter.',
      discovery:
          'Found a voltage drop at one specific junction, giving a precise, measured '
          'location for the fault rather than a guess.',
      keySteps: [
        'Measured voltage at each command-path stage',
        'Logged readings against expected values',
        'Flagged the junction with a voltage drop',
        'Verified the finding with a repeat reading',
      ],
    ),
    ApproachSummary(
      id: DemoIds.approachNovaM11,
      missionId: DemoIds.mission11,
      teamName: 'Team Nova',
      title: 'Signal injection test',
      summary: 'Injected a known test signal at the source and traced how far it reached.',
      discovery:
          'Confirmed the signal died before the flight controller input, isolating the '
          'fault to the final leg of the command path.',
      keySteps: [
        'Injected a known test signal at the source',
        'Traced the signal stage by stage',
        'Identified where the signal stopped',
        'Isolated the fault to the final leg',
      ],
    ),
    ApproachSummary(
      id: DemoIds.approachOrion,
      missionId: DemoIds.mission12,
      teamName: 'Team Orion',
      title: 'Continuity test first',
      summary: 'Ran a continuity test across the full harness before touching any component.',
      discovery:
          'Found the break was isolated to a single connector pin, not the wiring run — '
          'saved them from replacing the harness unnecessarily.',
      keySteps: [
        'Attached external telemetry module',
        'Checked RSSI and noise floor',
        'Repositioned antenna for stronger signal',
        'Verified a stable link',
      ],
    ),
    ApproachSummary(
      id: DemoIds.approachAstra,
      missionId: DemoIds.mission12,
      teamName: 'Team Astra',
      title: 'Receiver output test',
      summary: 'Measured signal directly at the receiver output before checking the harness.',
      discovery:
          'Confirmed the receiver itself was sending a valid command — pointing the fault '
          'downstream, toward the connector rather than the radio link.',
      keySteps: [
        'Measured signal directly at receiver output',
        'Compared against expected command waveform',
        'Confirmed receiver was transmitting correctly',
        'Pointed the fault downstream of the receiver',
      ],
    ),
    ApproachSummary(
      id: DemoIds.approachNova,
      missionId: DemoIds.mission12,
      teamName: 'Team Nova',
      title: 'Connector inspection',
      summary: 'Visually inspected every connector for seating and corrosion before testing.',
      discovery:
          'Spotted a partially seated connector by eye — a faster catch, but one that would '
          'have missed a purely electrical fault.',
      keySteps: [
        'Visually inspected every connector',
        'Checked for corrosion and loose seating',
        'Reseated the partially connected pin',
        'Confirmed communication was restored',
      ],
    ),
  ];

  // ==========================================================
  // COMPETENCIES
  // ==========================================================

  static const competencyCatalog = [
    Competency(
      id: DemoIds.competencySystemDiagnosis,
      name: 'System Diagnosis',
      definition: 'Isolates the true source of a fault within a multi-part system before acting on it.',
    ),
    Competency(
      id: DemoIds.competencyEvidenceTroubleshooting,
      name: 'Evidence-Based Troubleshooting',
      definition: 'Uses measurements and observation, not guesswork, to confirm a diagnosis.',
    ),
    Competency(
      id: DemoIds.competencyTeamCommunication,
      name: 'Team Communication',
      definition: 'Shares findings clearly enough that teammates can act on them without re-deriving them.',
    ),
    Competency(
      id: DemoIds.competencyTransferContext,
      name: 'Transfer to New Context',
      definition: 'Applies a method learned on one system to a new, unfamiliar problem.',
    ),
  ];

  static const studentCompetencies = [
    StudentCompetency(
      competencyId: DemoIds.competencySystemDiagnosis,
      level: CompetencyLevel.independent,
      evidenceMissionIds: ['Mission 4', 'Mission 8', 'Mission 11'],
    ),
    StudentCompetency(
      competencyId: DemoIds.competencyEvidenceTroubleshooting,
      level: CompetencyLevel.competent,
      evidenceMissionIds: ['Mission 8', 'Mission 11'],
    ),
    StudentCompetency(
      competencyId: DemoIds.competencyTeamCommunication,
      level: CompetencyLevel.competent,
      evidenceMissionIds: ['Mission 6', 'Mission 11'],
    ),
    StudentCompetency(
      competencyId: DemoIds.competencyTransferContext,
      level: CompetencyLevel.assisted,
      evidenceMissionIds: ['Mission 9'],
    ),
  ];

  // ==========================================================
  // ALUMNI
  // ==========================================================

  static const mira = Alumnus(
    id: DemoIds.alumnusMira,
    name: 'Mira Shah',
    initials: 'MS',
    batchId: DemoIds.batchNkt00,
    headline: 'Nakshatr Alumna · Bhavnagar Pilot Batch 00',
    alumniSince: 'Alumna since Aug 2024',
    about: 'Focused on building reliable and efficient drone systems for real-world field use.',
  );

  static const alumniWork = [
    AlumniWork(
      id: DemoIds.alumniWorkFieldTest,
      alumnusId: DemoIds.alumnusMira,
      title: 'Agricultural Drone Field-Test Prototype',
      role: 'Field Test Lead',
      dateLabel: '10 Jan 2025',
      summary:
          'Led field testing of a low-cost crop-monitoring drone prototype with a local '
          'agri-tech team, validating flight stability and camera coverage across three farm plots.',
      outcome:
          'Prototype completed 12 successful test flights with stable telemetry, informing a '
          'redesign of the mounting bracket ahead of a wider pilot.',
      highlights: ['3 payloads tested', '98% release accuracy', 'Stable performance'],
      mediaCount: 2,
      tags: ['Field Test', 'Agriculture', 'Prototype'],
      relatedCompetencyIds: [DemoIds.competencySystemDiagnosis, DemoIds.competencyTransferContext],
    ),
  ];

  // ==========================================================
  // EMPLOYER / OPPORTUNITIES
  // ==========================================================

  static const aeroField = Organization(
    id: DemoIds.orgAeroField,
    name: 'AeroField Robotics Pvt. Ltd.',
    sector: 'Drone Systems & Field Robotics',
    verified: true,
  );

  static const agnityDrones = Organization(
    id: DemoIds.orgAgnity,
    name: 'Agnity Drones',
    sector: 'Agricultural Field Testing',
    verified: true,
  );

  static const opportunities = [
    Opportunity(
      id: DemoIds.oppInternship,
      orgId: DemoIds.orgAeroField,
      title: 'Drone Systems Internship',
      type: OpportunityType.internship,
      location: 'Bhavnagar, Gujarat (on-site)',
      duration: '8 weeks',
      eligibility: 'Open to learners with a verified System Diagnosis competency.',
      deadlineLabel: 'Apply by 30 Jun 2025',
      about:
          'Work on real-world drone projects including flight testing, telemetry data '
          'analysis, and system optimization alongside AeroField\'s field engineering team.',
      relatedCompetencyIds: [DemoIds.competencySystemDiagnosis],
    ),
    Opportunity(
      id: DemoIds.oppChallenge,
      orgId: DemoIds.orgAeroField,
      title: 'State Drone Challenge 2025',
      type: OpportunityType.competition,
      location: 'Gujarat, state-wide',
      duration: 'Single-day event',
      eligibility: 'Open to all verified Nakshatr learners and alumni.',
      deadlineLabel: 'Apply by 15 Jul 2025',
      about:
          'A single-day, state-wide competition testing diagnostic speed and accuracy '
          'against a live fault scenario, judged by industry engineers.',
      relatedCompetencyIds: [DemoIds.competencyEvidenceTroubleshooting],
    ),
    Opportunity(
      id: DemoIds.oppFieldTest,
      orgId: DemoIds.orgAgnity,
      title: 'Field Testing Opportunity',
      type: OpportunityType.fieldTest,
      location: 'Bhavnagar, Gujarat',
      duration: '2 weeks',
      eligibility: 'Open to learners who have completed at least 10 missions.',
      deadlineLabel: 'Apply by 10 Jul 2025',
      about:
          'Support Agnity Drones\' field team in testing an agricultural monitoring '
          'prototype across live farm sites, capturing flight and coverage data.',
      relatedCompetencyIds: [DemoIds.competencyTransferContext],
    ),
  ];

  static const notifications = [
    AppNotification(
      id: 'notif_mission11_verified',
      title: 'Mission 11 verified',
      body: 'Team Vega\'s "Trace the Command" was instructor-verified. 3 approaches unlocked.',
      read: false,
    ),
    AppNotification(
      id: 'notif_opportunity_match',
      title: 'New opportunity match',
      body: 'Drone Systems Intern at AeroField Robotics matches your System Diagnosis competency.',
      read: false,
    ),
    AppNotification(
      id: 'notif_dgca_update',
      title: 'DGCA guidance update',
      body: 'New remote pilot certificate guidance was published for micro-category drones.',
      read: true,
    ),
  ];

  static const industryUpdates = [
    IndustryUpdate(
      id: DemoIds.updateDgca,
      title: 'DGCA updates remote pilot certificate guidance for micro drones',
      category: UpdateCategory.dgca,
      dateLabel: 'Effective this month',
      summary:
          'The Directorate General of Civil Aviation clarified certification requirements '
          'for operators of micro-category drones used in agricultural and field-testing contexts.',
      relevance:
          'Learners aiming for field-test or agricultural drone roles should understand this '
          'certificate tier before their first paid deployment.',
      source: 'DGCA (sample summary for demo purposes)',
    ),
    IndustryUpdate(
      id: DemoIds.updateIndustry,
      title: 'Field-testing demand grows for agri-drone prototypes',
      category: UpdateCategory.industryNews,
      dateLabel: 'This week',
      summary:
          'Regional agri-tech teams are increasingly hiring short-term field-test contractors '
          'to validate prototype stability and coverage ahead of wider pilots.',
      relevance:
          'Directly relevant to the System Diagnosis and Transfer to New Context competencies '
          'demonstrated across Nakshatr missions.',
      source: 'Industry news (sample summary for demo purposes)',
    ),
  ];

  // ==========================================================
  // LOOKUP HELPERS
  // ==========================================================

  static IndustryUpdate industryUpdateById(String id) =>
      industryUpdates.firstWhere((u) => u.id == id);

  static Mission missionById(String id) => missions.firstWhere((m) => m.id == id);

  static Team teamById(String id) =>
      allBatchTeams.firstWhere((t) => t.id == id, orElse: () => teamVega);

  static Batch batchById(String id) => id == batchNkt00.id ? batchNkt00 : batchNkt01;

  static Competency competencyById(String id) => competencyCatalog.firstWhere((c) => c.id == id);

  static StudentCompetency studentCompetencyFor(String competencyId) =>
      studentCompetencies.firstWhere((sc) => sc.competencyId == competencyId);

  static Opportunity opportunityById(String id) => opportunities.firstWhere((o) => o.id == id);

  static ApproachSummary approachById(String id) => approaches.firstWhere((a) => a.id == id);

  static List<ApproachSummary> approachesForMission(String missionId) =>
      approaches.where((a) => a.missionId == missionId).toList();

  static List<Evidence> evidenceForMission(String missionId) =>
      evidence.where((e) => e.missionId == missionId).toList();

  static AlumniWork alumniWorkById(String id) => alumniWork.firstWhere((w) => w.id == id);

  static Organization organizationById(String id) => id == agnityDrones.id ? agnityDrones : aeroField;
}
