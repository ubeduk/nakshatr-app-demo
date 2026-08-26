import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/app_top_bar.dart';
import '../../../widgets/checklist_row.dart';
import '../../../widgets/photo_banner.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/status_pill.dart';
import '../controllers/alumni_work_detail_controller.dart';

class AlumniWorkDetailView extends GetView<AlumniWorkDetailController> {
  const AlumniWorkDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final work = controller.work;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(title: 'Alumni Work', showTrailing: false),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            const PhotoBanner(icon: Icons.agriculture_rounded, height: 150),
            const SizedBox(height: 16),
            const StatusPill(
              label: 'Alumni work — moderated',
              foreground: AppColors.secondary,
              background: AppColors.lightBlue,
              icon: Icons.shield_outlined,
            ),
            const SizedBox(height: 14),
            Text(
              work.title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 4),
            Text(
              '${DemoRepository.mira.name} · ${work.role} · ${work.dateLabel}',
              style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: [
                for (final tag in work.tags)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.lockedBackground,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(tag, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              work.summary,
              style: const TextStyle(fontSize: 13.5, color: AppColors.textPrimary, height: 1.6),
            ),
            if (work.highlights.isNotEmpty) ...[
              const SizedBox(height: 20),
              const SectionHeader(title: 'Highlights'),
              const SizedBox(height: 8),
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
                  children: [for (final h in work.highlights) ChecklistRow(text: h)],
                ),
              ),
            ],
            if (work.mediaCount > 0) ...[
              const SizedBox(height: 20),
              SectionHeader(title: 'Media (${work.mediaCount})'),
              const SizedBox(height: 10),
              Row(
                children: [
                  for (var i = 0; i < work.mediaCount; i++) ...[
                    if (i > 0) const SizedBox(width: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        width: 72,
                        height: 72,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(colors: [AppColors.lightBlueSecondary, AppColors.lightBlue]),
                        ),
                        child: const Icon(Icons.photo_camera_rounded, color: AppColors.secondary),
                      ),
                    ),
                  ],
                ],
              ),
            ],
            const SizedBox(height: 20),
            const SectionHeader(title: 'Outcome'),
            const SizedBox(height: 8),
            Text(
              work.outcome,
              style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.5),
            ),
            if (work.relatedCompetencyIds.isNotEmpty) ...[
              const SizedBox(height: 20),
              const SectionHeader(title: 'Related course competencies'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final id in work.relatedCompetencyIds)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.lightBlue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        DemoRepository.competencyById(id).name,
                        style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.secondary),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
