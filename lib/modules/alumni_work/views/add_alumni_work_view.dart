import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/models/alumni_work.dart';
import '../../../widgets/app_top_bar.dart';
import '../../../widgets/primary_button.dart';
import '../controllers/add_alumni_work_controller.dart';

class AddAlumniWorkView extends GetView<AddAlumniWorkController> {
  const AddAlumniWorkView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(title: 'Add Alumni Work', showTrailing: false),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            const _InputField(label: 'Title', value: 'Agricultural Drone Field-Test Prototype'),
            const _InputField(label: 'Category', value: 'Field Project', trailingIcon: Icons.expand_more_rounded),
            const _InputField(
              label: 'Description',
              value: 'Led field testing of a low-cost crop-monitoring drone prototype, '
                  'validating flight stability and camera coverage across three farm plots.',
              multiline: true,
            ),
            const _InputField(label: 'Your Role', value: 'Field Test Lead'),
            const SizedBox(height: 6),
            const Text(
              'Media',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                for (var i = 0; i < 2; i++) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      width: 68,
                      height: 68,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(colors: [AppColors.lightBlueSecondary, AppColors.lightBlue]),
                      ),
                      child: const Icon(Icons.photo_camera_rounded, color: AppColors.secondary),
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
                Container(
                  width: 68,
                  height: 68,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.indicatorInactive, width: 1.5),
                  ),
                  child: const Icon(Icons.add_rounded, color: AppColors.textSecondary),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.lightBlue,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Text(
                'All alumni work is reviewed before publication.',
                style: TextStyle(fontSize: 12.5, color: AppColors.textPrimary),
              ),
            ),
            const SizedBox(height: 24),
            Obx(
              () => controller.state == AlumniSubmissionState.pendingReview
                  ? Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.successBackground,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check_circle_rounded, color: AppColors.success),
                          SizedBox(width: 10),
                          Text(
                            'Pending Review',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.success),
                          ),
                        ],
                      ),
                    )
                  : PrimaryButton(
                      label: 'Submit for Review',
                      icon: Icons.upload_rounded,
                      onPressed: controller.submit,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  const _InputField({
    required this.label,
    required this.value,
    this.trailingIcon,
    this.multiline = false,
  });

  final String label;
  final String value;
  final IconData? trailingIcon;
  final bool multiline;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.indicatorInactive),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    value,
                    maxLines: multiline ? 4 : 1,
                    overflow: multiline ? TextOverflow.visible : TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13.5, color: AppColors.textPrimary, height: 1.45),
                  ),
                ),
                if (trailingIcon != null) Icon(trailingIcon, color: AppColors.textSecondary, size: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
