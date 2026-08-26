import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/models/team.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/avatar_stack.dart';
import '../../../widgets/empty_state_card.dart';
import '../controllers/explore_controller.dart';

/// Explore, restructured as a filterable browse screen rather than a long
/// stack of sections: a fixed search bar + filter tabs up top, and a single
/// switchable content viewport (grids for teams/topics, lists for the more
/// text-heavy approaches/alumni content) below.
class ExploreView extends GetView<ExploreController> {
  const ExploreView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Explore',
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Browse teams, approaches, and alumni work.',
                  style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 14),
                _SearchField(onChanged: controller.updateSearch),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Obx(
            () => _FilterTabs(
              selected: controller.selectedFilter.value,
              onSelected: controller.selectFilter,
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: Obx(() {
              final query = controller.searchQuery.value.trim().toLowerCase();
              final filter = controller.selectedFilter.value;
              // Keyed only by `filter` (not `query`) so the fade transition
              // plays on tab switches but not on every keystroke while
              // searching within the current tab.
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: KeyedSubtree(
                  key: ValueKey(filter),
                  child: switch (filter) {
                    ExploreFilter.forYou => _ForYouGrid(controller: controller),
                    ExploreFilter.teams => _TeamsGrid(query: query, controller: controller),
                    ExploreFilter.approaches => _ApproachesContent(query: query, controller: controller),
                    ExploreFilter.alumni => _AlumniList(query: query, controller: controller),
                    ExploreFilter.topics => _TopicsGrid(query: query),
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.indicatorInactive),
      ),
      child: TextField(
        onChanged: onChanged,
        style: const TextStyle(fontSize: 13.5, color: AppColors.textPrimary),
        decoration: const InputDecoration(
          hintText: 'Search teams, topics, alumni work…',
          hintStyle: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          prefixIcon: Icon(Icons.search_rounded, size: 20, color: AppColors.textSecondary),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 13),
        ),
      ),
    );
  }
}

class _FilterTabs extends StatelessWidget {
  const _FilterTabs({required this.selected, required this.onSelected});

  final ExploreFilter selected;
  final ValueChanged<ExploreFilter> onSelected;

  static const _labels = {
    ExploreFilter.forYou: 'For You',
    ExploreFilter.teams: 'Teams',
    ExploreFilter.approaches: 'Approaches',
    ExploreFilter.alumni: 'Alumni',
    ExploreFilter.topics: 'Topics',
  };

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _labels.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = _labels.keys.elementAt(index);
          final isSelected = filter == selected;
          return InkWell(
            onTap: () => onSelected(filter),
            borderRadius: BorderRadius.circular(20),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.navy : AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: isSelected ? AppColors.navy : AppColors.indicatorInactive),
              ),
              child: Text(
                _labels[filter]!,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: isSelected ? AppColors.white : AppColors.textSecondary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Default landing tab: a launcher grid into every other category, plus the
/// two one-off actions (Previous Batches, Discussions) that aren't lists.
class _ForYouGrid extends StatelessWidget {
  const _ForYouGrid({required this.controller});

  final ExploreController controller;

  @override
  Widget build(BuildContext context) {
    final tiles = <_QuickTile>[
      _QuickTile(
        icon: Icons.history_rounded,
        color: AppColors.secondary,
        title: 'Previous Batches',
        subtitle: 'Learn from past teams',
        onTap: controller.openPreviousBatches,
      ),
      _QuickTile(
        icon: Icons.forum_outlined,
        color: AppColors.navy,
        title: 'Discussions',
        subtitle: 'Ask, share, and learn',
        onTap: controller.openDiscussions,
      ),
      _QuickTile(
        icon: Icons.groups_rounded,
        color: AppColors.success,
        title: 'All Teams',
        subtitle: '${DemoRepository.otherTeams.length + 1} teams to browse',
        onTap: () => controller.selectFilter(ExploreFilter.teams),
      ),
      _QuickTile(
        icon: Icons.compare_arrows_rounded,
        color: AppColors.warning,
        title: 'Compare Approaches',
        subtitle: 'See Mission 12 methods',
        onTap: () => controller.selectFilter(ExploreFilter.approaches),
      ),
      _QuickTile(
        icon: Icons.school_outlined,
        color: AppColors.locked,
        title: 'Alumni Work',
        subtitle: '${DemoRepository.alumniWork.length} verified stories',
        onTap: () => controller.selectFilter(ExploreFilter.alumni),
      ),
      _QuickTile(
        icon: Icons.local_fire_department_rounded,
        color: AppColors.secondary,
        title: 'Trending Topics',
        subtitle: '${DemoRepository.popularTopics.length} topics this week',
        onTap: () => controller.selectFilter(ExploreFilter.topics),
      ),
    ];

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.05,
      ),
      itemCount: tiles.length,
      itemBuilder: (context, index) => tiles[index],
    );
  }
}

class _QuickTile extends StatelessWidget {
  const _QuickTile({required this.icon, required this.color, required this.title, required this.subtitle, required this.onTap});

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.indicatorInactive),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(13)),
              child: Icon(icon, color: color, size: 21),
            ),
            const Spacer(),
            Text(title, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 2),
            Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10.5, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}

class _TeamsGrid extends StatelessWidget {
  const _TeamsGrid({required this.query, required this.controller});

  final String query;
  final ExploreController controller;

  @override
  Widget build(BuildContext context) {
    final teams = [DemoRepository.teamVega, ...DemoRepository.otherTeams]
        .where((t) => query.isEmpty || t.name.toLowerCase().contains(query))
        .toList();

    if (teams.isEmpty) return const _NoResults(label: 'No teams match your search.');

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.86,
      ),
      itemCount: teams.length,
      itemBuilder: (context, index) {
        final team = teams[index];
        return _TeamGridCard(team: team, onTap: () => controller.openTeam(team.id));
      },
    );
  }
}

class _TeamGridCard extends StatelessWidget {
  const _TeamGridCard({required this.team, required this.onTap});

  final Team team;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final progress = team.missionsVerified / team.totalMissions;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.indicatorInactive),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AvatarStack(initialsList: team.members.take(3).map((m) => m.initials).toList(), size: 28),
            const Spacer(),
            Text(team.name, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 2),
            Text('${team.missionsVerified}/${team.totalMissions} missions', style: const TextStyle(fontSize: 10.5, color: AppColors.textSecondary)),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: SizedBox(
                height: 5,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: progress),
                  duration: const Duration(milliseconds: 900),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, _) => LinearProgressIndicator(
                    value: value,
                    backgroundColor: AppColors.indicatorInactive,
                    valueColor: const AlwaysStoppedAnimation(AppColors.secondary),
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

class _ApproachesContent extends StatelessWidget {
  const _ApproachesContent({required this.query, required this.controller});

  final String query;
  final ExploreController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (!controller.sameMissionUnlocked) {
        return const Padding(
          padding: EdgeInsets.fromLTRB(20, 4, 20, 24),
          child: EmptyStateCard(
            icon: Icons.lock_rounded,
            title: 'Locked',
            message: 'Complete Mission 12 to unlock how other teams approached it.',
          ),
        );
      }

      final approaches = controller.sameMissionApproaches
          .where((a) => query.isEmpty || a.teamName.toLowerCase().contains(query) || a.title.toLowerCase().contains(query))
          .toList();

      if (approaches.isEmpty) return const _NoResults(label: 'No approaches match your search.');

      return ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        itemCount: approaches.length,
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final approach = approaches[index];
          return InkWell(
            onTap: () => controller.openApproach(approach.id),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.indicatorInactive),
              ),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: AppColors.lightBlueSecondary, borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.compare_arrows_rounded, size: 19, color: AppColors.navy),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(approach.teamName, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700)),
                        Text(approach.title, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}

class _AlumniList extends StatelessWidget {
  const _AlumniList({required this.query, required this.controller});

  final String query;
  final ExploreController controller;

  @override
  Widget build(BuildContext context) {
    final items = DemoRepository.alumniWork
        .where((w) => query.isEmpty || w.title.toLowerCase().contains(query) || w.role.toLowerCase().contains(query))
        .toList();

    if (items.isEmpty) return const _NoResults(label: 'No alumni work matches your search.');

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      itemCount: items.length,
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final work = items[index];
        return InkWell(
          onTap: () => controller.openAlumniWork(work.id),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.indicatorInactive),
            ),
            child: Row(
              children: [
                InitialsAvatar(initials: DemoRepository.mira.initials, size: 38, background: AppColors.navy),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(work.title, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text(work.role, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.event_outlined, size: 11, color: AppColors.textSecondary),
                          const SizedBox(width: 3),
                          Text(work.dateLabel, style: const TextStyle(fontSize: 10.5, color: AppColors.textSecondary)),
                          const SizedBox(width: 10),
                          const Icon(Icons.photo_library_outlined, size: 11, color: AppColors.textSecondary),
                          const SizedBox(width: 3),
                          Text('${work.mediaCount} media', style: const TextStyle(fontSize: 10.5, color: AppColors.textSecondary)),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TopicsGrid extends StatelessWidget {
  const _TopicsGrid({required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    final topics = DemoRepository.popularTopics.where((t) => query.isEmpty || t.$1.toLowerCase().contains(query)).toList();

    if (topics.isEmpty) return const _NoResults(label: 'No topics match your search.');

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.6,
      ),
      itemCount: topics.length,
      itemBuilder: (context, index) {
        final topic = topics[index];
        return Container(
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
                  Container(
                    width: 26,
                    height: 26,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: AppColors.lightBlue, borderRadius: BorderRadius.circular(8)),
                    child: Text('#${index + 1}', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: AppColors.secondary)),
                  ),
                  const Spacer(),
                  const Icon(Icons.trending_up_rounded, size: 16, color: AppColors.success),
                ],
              ),
              const Spacer(),
              Text(
                topic.$1,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 2),
              Text('${topic.$2} mentions', style: const TextStyle(fontSize: 10.5, color: AppColors.textSecondary)),
            ],
          ),
        );
      },
    );
  }
}

class _NoResults extends StatelessWidget {
  const _NoResults({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off_rounded, size: 34, color: AppColors.locked),
            const SizedBox(height: 10),
            Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}
