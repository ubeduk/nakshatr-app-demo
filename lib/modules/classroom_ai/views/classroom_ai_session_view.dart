import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../widgets/chat_bubble.dart';
import '../../../widgets/tag_chip.dart';
import '../controllers/classroom_ai_controller.dart';

class ClassroomAiSessionView extends GetView<ClassroomAiController> {
  const ClassroomAiSessionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Classroom AI (Demo)', style: TextStyle(color: AppColors.textPrimary, fontSize: 15)),
            Text('Guided by AI', style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                children: [
                  const ChatBubble(
                    fromAi: true,
                    text: 'What is the first system you would check when the drone doesn\'t respond to commands?',
                  ),
                  Obx(() {
                    final selected = controller.selectedObservation.value;
                    if (selected == null) {
                      return Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (var i = 0; i < ClassroomAiController.observations.length; i++)
                            TagChip(
                              label: ClassroomAiController.observations[i],
                              onTap: () => controller.selectObservation(i),
                            ),
                        ],
                      );
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ChatBubble(fromAi: false, text: ClassroomAiController.observations[selected]),
                        const ChatBubble(
                          fromAi: true,
                          text: 'Good start! Check the signal LEDs on the receiver and verify the antenna connection.',
                        ),
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.lightBlue,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: const [
                                  Icon(Icons.flag_rounded, size: 15, color: AppColors.secondary),
                                  SizedBox(width: 6),
                                  Text(
                                    'Next Step',
                                    style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.secondary),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Observe the receiver\'s LED status and share a photo.',
                                style: TextStyle(fontSize: 12.5, color: AppColors.textPrimary, height: 1.4),
                              ),
                            ],
                          ),
                        ),
                        const ChatBubble(
                          fromAi: true,
                          text: 'What evidence would tell you whether the command reaches the receiver before the flight controller?',
                        ),
                        Obx(() {
                          final evidence = controller.selectedEvidence.value;
                          if (evidence == null) {
                            return Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                for (var i = 0; i < ClassroomAiController.evidenceChoices.length; i++)
                                  TagChip(
                                    label: ClassroomAiController.evidenceChoices[i],
                                    onTap: () => controller.chooseEvidence(i),
                                  ),
                              ],
                            );
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ChatBubble(fromAi: false, text: ClassroomAiController.evidenceChoices[evidence]),
                              Obx(
                                () => ChatBubble(
                                  fromAi: true,
                                  text: controller.evidenceCorrect.value
                                      ? 'Exactly. Checking receiver output tells you if the fault is upstream or downstream of it. Nice diagnostic thinking.'
                                      : controller.showHint.value
                                          ? 'Hint: think about where in the signal chain you can measure something directly.'
                                          : 'Not quite — that wouldn\'t tell you where in the signal path the fault is. Try again.',
                                ),
                              ),
                            ],
                          );
                        }),
                      ],
                    );
                  }),
                ],
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: Obx(
                  () => Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: AppColors.indicatorInactive),
                          ),
                          child: Text(
                            controller.selectedEvidence.value != null && !controller.evidenceCorrect.value
                                ? 'Tap Hint if you\'re stuck'
                                : 'Type your observation...',
                            style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      if (controller.selectedEvidence.value != null && !controller.evidenceCorrect.value)
                        IconButton.filled(
                          onPressed: controller.toggleHint,
                          style: IconButton.styleFrom(backgroundColor: AppColors.lightBlue),
                          icon: const Icon(Icons.lightbulb_outline_rounded, color: AppColors.secondary),
                        )
                      else
                        IconButton.filled(
                          onPressed: controller.evidenceCorrect.value ? controller.finishDemo : null,
                          style: IconButton.styleFrom(backgroundColor: AppColors.secondary),
                          icon: const Icon(Icons.send_rounded, color: AppColors.white),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
