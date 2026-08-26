import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/app_top_bar.dart';
import '../../../widgets/avatar_stack.dart';
import '../../../widgets/checklist_row.dart';
import '../../../widgets/competency_chip.dart';
import '../../../widgets/evidence_thumbnail.dart';
import '../../../widgets/photo_banner.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/stat_number_label.dart';
import '../../../widgets/verified_badge.dart';
import '../controllers/team_controller.dart';

class TeamView extends GetView<TeamController> {
  const TeamView({super.key});

  @override
  Widget build(BuildContext context) {
    final team = controller.team;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppTopBar(title: team.name, showTrailing: false),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            const PhotoBanner(icon: Icons.groups_rounded, height: 150),
            const SizedBox(height: 18),
            Text(
              team.name,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 2),
            Text(
              DemoRepository.batchById(team.batchId).name,
              style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 18),
            const SectionHeader(title: 'Team Progress'),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.indicatorInactive),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StatNumberRow(
                    stats: [
                      StatNumberLabel(value: '${team.members.length}', label: 'Members'),
                      StatNumberLabel(
                        value: '${team.missionsVerified}/${team.totalMissions}',
                        label: 'Missions Completed',
                        color: AppColors.secondary,
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: team.missionsVerified / team.totalMissions,
                      minHeight: 7,
                      backgroundColor: AppColors.indicatorInactive,
                      valueColor: const AlwaysStoppedAnimation(AppColors.secondary),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const SectionHeader(title: 'Members'),
            const SizedBox(height: 10),
            for (final member in team.members) ...[
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.indicatorInactive),
                ),
                child: Row(
                  children: [
                    InitialsAvatar(initials: member.initials, size: 40),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            member.name,
                            style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
                          ),
                          Text(
                            member.role,
                            style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 12),
            const SectionHeader(title: 'Team Work'),
            const SizedBox(height: 10),
            if (controller.isVega) ...[
              Builder(
                builder: (context) {
                  final mission = DemoRepository.mission11;
                  final evidenceList = DemoRepository.evidenceForMission(mission.id);
                  final competencyEntries = controller.competencies
                      .map((sc) => MapEntry(DemoRepository.competencyById(sc.competencyId).name, sc.level))
                      .toList(growable: false);
                  return InkWell(
                    onTap: () => controller.openMission(mission.id),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.indicatorInactive),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  mission.title,
                                  style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700),
                                ),
                              ),
                              const VerifiedBadge(),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            mission.summary,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                          ),
                          if (evidenceList.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 118,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: evidenceList.length,
                                separatorBuilder: (context, index) => const SizedBox(width: 12),
                                itemBuilder: (context, index) => EvidenceThumbnail(evidence: evidenceList[index]),
                              ),
                            ),
                          ],
                          if (competencyEntries.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            CompetencyChipRow(entries: competencyEntries),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),
            ] else if (team.workHighlights.isNotEmpty) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.indicatorInactive),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [for (final w in team.workHighlights) ChecklistRow(text: w)],
                ),
              ),
            ],
            if (team.strengths.isNotEmpty) ...[
              const SizedBox(height: 12),
              const SectionHeader(title: 'Team Strengths'),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.indicatorInactive),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [for (final s in team.strengths) ChecklistRow(text: s)],
                ),
              ),
            ],
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'View Batch',
              icon: Icons.groups_2_outlined,
              outlined: true,
              onPressed: controller.openBatch,
            ),
          ],
        ),
      ),
    );
  }
}
