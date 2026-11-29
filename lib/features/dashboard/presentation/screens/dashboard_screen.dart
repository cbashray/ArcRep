import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../auth/domain/entities/user_entity.dart'
    show UserEntity;
import '../../../auth/presentation/providers/auth_providers.dart'
    show authNotifierProvider;
import '../../../workouts/presentation/providers/workout_providers.dart'
    show workoutsProvider, streakProvider;
import '../providers/dashboard_providers.dart';
import '../../../../features/shared/presentation/widgets/ui_components_export.dart';
import '../../../../features/shared/presentation/widgets/energy_widgets.dart';

/// Dashboard Screen — "the arena": hero energy ring, battle-cry greeting,
/// one-tap workout launch and punchy stat tiles.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authNotifierProvider).valueOrNull;
    final user = authState?.user;

    final firstName = (user is UserEntity && user.name.isNotEmpty)
        ? user.name.split(' ').first
        : 'Athlete';

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: AppTheme.volt,
          onRefresh: () async {
            ref.invalidate(todayWorkoutSummaryProvider);
            ref.invalidate(todayProgressProvider);
            ref.invalidate(weeklyActivityProvider);
            ref.invalidate(streakProvider);
          },
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                    AppTheme.space4, AppTheme.space3, AppTheme.space4, AppTheme.space8),
                sliver: SliverList.list(
                  children: [
                    EnergyEntrance(child: _GreetingHeader(firstName: firstName)),
                    const SizedBox(height: AppTheme.space5),

                    // ── Today's Progress hero ──────────────────────────────
                    const EnergyEntrance(
                      index: 1,
                      child: SectionHeader(title: "Today's Progress"),
                    ),
                    const SizedBox(height: AppTheme.space3),
                    const EnergyEntrance(index: 1, child: _TodayHeroCard()),
                    const SizedBox(height: AppTheme.space4),
                    EnergyEntrance(
                      index: 2,
                      child: VoltButton.fire(
                        label: 'Start Workout',
                        icon: Icons.bolt_rounded,
                        pulse: true,
                        onPressed: () => context.goNamed('workoutTemplates'),
                      ),
                    ),
                    const SizedBox(height: AppTheme.space6),

                    // ── Quick-Start Workout Buttons ────────────────────────
                    const EnergyEntrance(index: 3, child: SectionHeader(title: 'Quick Actions')),
                    const SizedBox(height: AppTheme.space3),
                    const EnergyEntrance(index: 3, child: _QuickStartWorkoutButtons()),
                    const SizedBox(height: AppTheme.space6),

                    // ── Weekly Activity Bar Chart ──────────────────────────
                    const SectionHeader(title: 'Weekly Activity'),
                    const SizedBox(height: AppTheme.space3),
                    const _WeeklyActivityChart(),
                    const SizedBox(height: AppTheme.space6),

                    // ── Inline Stats Row ───────────────────────────────────
                    SectionHeader(
                      title: 'Progress & Analytics',
                      trailing: TextButton(
                        onPressed: () => context.pushNamed('progress'),
                        child: const Text('View all'),
                      ),
                    ),
                    const SizedBox(height: AppTheme.space3),
                    _ProgressDashboardCard(onTap: () => context.pushNamed('progress')),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// GREETING HEADER — battle cry + name + streak flame
// ══════════════════════════════════════════════════════════════════════════════

class _GreetingHeader extends ConsumerWidget {
  final String firstName;
  const _GreetingHeader({required this.firstName});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final streak = ref.watch(streakProvider).valueOrNull ?? 0;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                Motivation.battleCry().toUpperCase(),
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2.4,
                  color: isDark ? AppTheme.volt : AppTheme.voltInk,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                "Let's go, $firstName",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.display(40, color: theme.colorScheme.onSurface),
              ),
            ],
          ),
        ),
        if (streak > 0) ...[
          _StreakFlame(streak: streak),
          const SizedBox(width: AppTheme.space2),
        ],
        IconButton.filledTonal(
          icon: const Icon(Icons.settings_outlined, size: 22),
          tooltip: 'Settings',
          style: IconButton.styleFrom(
            backgroundColor: theme.colorScheme.surfaceContainerHigh,
            foregroundColor: theme.colorScheme.onSurface,
          ),
          onPressed: () => context.pushNamed('settings'),
        ),
      ],
    );
  }
}

class _StreakFlame extends StatelessWidget {
  final int streak;
  const _StreakFlame({required this.streak});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$streak day streak',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          gradient: AppTheme.fireGradient,
          borderRadius: BorderRadius.circular(AppTheme.radiusFull),
          boxShadow: AppTheme.glow(AppTheme.blaze, strength: 0.35, blur: 14),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.local_fire_department_rounded, size: 18, color: Colors.white),
            const SizedBox(width: 2),
            Text('$streak', style: AppTheme.stat(16, color: Colors.white)),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// TODAY HERO CARD — energy ring + quote + stat tiles
// ══════════════════════════════════════════════════════════════════════════════

class _TodayHeroCard extends ConsumerWidget {
  const _TodayHeroCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final progress = ref.watch(todayProgressProvider).valueOrNull ?? 0.0;
    final workout = ref.watch(todayWorkoutSummaryProvider).valueOrNull;
    final streak = ref.watch(streakProvider).valueOrNull ?? 0;

    final workoutCount = workout?.workoutCount ?? 0;
    final workoutMinutes = workout?.totalDurationMinutes ?? 0.0;
    final workoutCalories = workout?.totalCaloriesBurned ?? 0.0;
    final calories = workoutCalories > 0 ? workoutCalories : (workoutCount > 0 ? 45.0 : 0.0);

    final fg = isDark ? AppTheme.darkOnSurface : theme.colorScheme.onSurface;
    final fgMuted = isDark ? AppTheme.darkOnSurfaceVariant : theme.colorScheme.onSurfaceVariant;

    return Container(
      decoration: BoxDecoration(
        gradient: isDark
            ? AppTheme.arenaGradient
            : const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFF7FFE0), Colors.white],
              ),
        borderRadius: BorderRadius.circular(AppTheme.radiusXl),
        border: Border.all(
          color: isDark ? AppTheme.volt.withValues(alpha: 0.22) : theme.colorScheme.outlineVariant,
        ),
      ),
      padding: const EdgeInsets.all(AppTheme.space5),
      child: Column(
        children: [
          Row(
            children: [
              EnergyRing(
                progress: progress,
                size: 132,
                stroke: 13,
                trackColor: isDark ? Colors.white.withValues(alpha: 0.07) : null,
                center: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedCount(
                      value: progress * 100,
                      suffix: '%',
                      style: AppTheme.stat(32, color: fg),
                    ),
                    Text(
                      'COMPLETE',
                      style: GoogleFonts.inter(
                        fontSize: 9,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.6,
                        color: fgMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppTheme.space4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.format_quote_rounded,
                        color: isDark ? AppTheme.volt : AppTheme.voltInk, size: 26),
                    Text(
                      Motivation.ofTheDay(),
                      style: AppTheme.display(26, color: fg, letterSpacing: 0.6)
                          .copyWith(height: 1.05),
                    ),
                    const SizedBox(height: AppTheme.space2),
                    Text(
                      progress >= 1
                          ? 'Goal crushed. Beast mode.'
                          : progress > 0
                              ? 'Keep the momentum going.'
                              : 'Your session is waiting.',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: fgMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.space5),
          Row(
            children: [
              Expanded(
                child: _HeroStat(
                  icon: Icons.timer_rounded,
                  label: 'Workout',
                  value: workoutCount > 0 ? workoutMinutes : null,
                  suffix: ' min',
                  emptyLabel: workoutCount > 0 ? '< 1 min' : '—',
                  color: AppTheme.volt,
                ),
              ),
              const SizedBox(width: AppTheme.space2),
              Expanded(
                child: _HeroStat(
                  icon: Icons.local_fire_department_rounded,
                  label: 'Calories',
                  value: calories > 0 ? calories : null,
                  suffix: ' kcal',
                  color: AppTheme.blaze,
                ),
              ),
              const SizedBox(width: AppTheme.space2),
              Expanded(
                child: _HeroStat(
                  icon: Icons.bolt_rounded,
                  label: 'Streak',
                  value: streak > 0 ? streak.toDouble() : null,
                  suffix: streak == 1 ? ' day' : ' days',
                  color: AppTheme.ember,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  final IconData icon;
  final String label;
  final double? value;
  final String suffix;
  final String emptyLabel;
  final Color color;

  const _HeroStat({
    required this.icon,
    required this.label,
    required this.value,
    required this.suffix,
    required this.color,
    this.emptyLabel = '—',
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final fg = isDark ? AppTheme.darkOnSurface : theme.colorScheme.onSurface;
    final v = value;
    final showValue = v != null && v >= 1;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? Colors.black.withValues(alpha: 0.35) : color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: color.withValues(alpha: isDark ? 0.28 : 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: isDark ? color : Color.lerp(color, Colors.black, 0.35)),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: showValue
                ? AnimatedCount(value: v, suffix: suffix, style: AppTheme.stat(18, color: fg))
                : Text(emptyLabel, style: AppTheme.stat(18, color: fg)),
          ),
          const SizedBox(height: 2),
          Text(
            label.toUpperCase(),
            style: GoogleFonts.inter(
              fontSize: 9,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
              color: isDark ? AppTheme.darkOnSurfaceVariant : theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// QUICK START WORKOUT BUTTONS - Push, Pull, Legs, Custom
// ══════════════════════════════════════════════════════════════════════════════

class _QuickStartWorkoutButtons extends StatelessWidget {
  const _QuickStartWorkoutButtons();

  @override
  Widget build(BuildContext context) {
    const workouts = [
      _QuickWorkoutData(
        name: 'Push',
        icon: Icons.fitness_center_rounded,
        gradient: AppTheme.fireGradient,
        query: {'template': 'push'},
      ),
      _QuickWorkoutData(
        name: 'Pull',
        icon: Icons.vertical_align_bottom_rounded,
        gradient: LinearGradient(colors: [AppTheme.surge, Color(0xFF2979FF)]),
        query: {'template': 'pull'},
      ),
      _QuickWorkoutData(
        name: 'Legs',
        icon: Icons.directions_run_rounded,
        gradient: AppTheme.voltGradient,
        query: {'template': 'legs'},
      ),
      _QuickWorkoutData(
        name: 'Custom',
        icon: Icons.add_rounded,
        gradient: LinearGradient(colors: [Color(0xFFB388FF), Color(0xFF7C4DFF)]),
        query: {'template': 'custom'},
      ),
    ];

    return Row(
      children: [
        for (var i = 0; i < workouts.length; i++) ...[
          if (i > 0) const SizedBox(width: AppTheme.space2),
          Expanded(child: _QuickWorkoutButton(data: workouts[i])),
        ],
      ],
    );
  }
}

class _QuickWorkoutData {
  final String name;
  final IconData icon;
  final Gradient gradient;
  final Map<String, String> query;

  const _QuickWorkoutData({
    required this.name,
    required this.icon,
    required this.gradient,
    required this.query,
  });
}

class _QuickWorkoutButton extends StatelessWidget {
  final _QuickWorkoutData data;

  const _QuickWorkoutButton({required this.data});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final glowColor = data.gradient.colors.first;
    return PressableScale(
      onTap: () => context.pushNamed('workoutLogging', queryParameters: data.query),
      child: Semantics(
        button: true,
        label: 'Start ${data.name} workout',
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: AppTheme.space4),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(AppTheme.radiusLg),
            border: Border.all(color: glowColor.withValues(alpha: 0.35)),
          ),
          child: Column(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  gradient: data.gradient,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  boxShadow: AppTheme.glow(glowColor, strength: 0.4, blur: 16),
                ),
                child: Icon(data.icon, size: 24, color: AppTheme.darkBackground),
              ),
              const SizedBox(height: AppTheme.space2),
              Text(
                data.name,
                maxLines: 1,
                style: AppTheme.display(20, color: theme.colorScheme.onSurface, letterSpacing: 1.4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════════════
// WEEKLY ACTIVITY BAR CHART
// ══════════════════════════════════════════════════════════════════════════════════════

class _WeeklyActivityChart extends ConsumerWidget {
  const _WeeklyActivityChart();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activityAsync = ref.watch(weeklyActivityProvider);
    final theme = Theme.of(context);

    return DataCard(
      child: SizedBox(
        height: 200,
        child: activityAsync.when(
          loading: () => Center(
            child: CircularProgressIndicator(strokeWidth: 2, color: theme.colorScheme.primary),
          ),
          error: (e, _) => Center(
            child: Text('Error: $e', style: GoogleFonts.inter(color: theme.colorScheme.error, fontSize: 12)),
          ),
          data: (days) {
            final maxDuration = days.map((d) => d.durationMinutes).fold<double>(0.0, (a, b) => math.max(a, b));
            final chartMax = maxDuration > 0 ? maxDuration * 1.3 : 60.0;
            final chartInterval = (chartMax / 4) > 0 ? (chartMax / 4) : 15.0;

            return BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: chartMax,
                minY: 0,
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: chartInterval,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
                    strokeWidth: 1,
                    dashArray: [4, 4],
                  ),
                ),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 36,
                      interval: chartInterval,
                      getTitlesWidget: (value, _) {
                        if (value == 0) return const SizedBox.shrink();
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: Text(
                            '${value.round()}',
                            style: GoogleFonts.oswald(
                              fontSize: 9,
                              fontWeight: FontWeight.w500,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 28,
                      getTitlesWidget: (value, _) {
                        final idx = value.toInt();
                        if (idx < 0 || idx >= days.length) return const SizedBox.shrink();
                        final isToday = idx == days.length - 1;
                        return Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            days[idx].dayLabel,
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
                              color: isToday
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.onSurfaceVariant,
                              letterSpacing: 0.3,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    tooltipRoundedRadius: AppTheme.radiusSm,
                    getTooltipItem: (group, groupIdx, rod, rodIdx) {
                      return BarTooltipItem(
                        '${rod.toY.round()} min',
                        GoogleFonts.inter(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 11,
                        ),
                      );
                    },
                  ),
                ),
                barGroups: [
                  for (var i = 0; i < days.length; i++)
                    BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: days[i].durationMinutes > 0 ? days[i].durationMinutes : 0,
                          width: 18,
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                          // Today = fire, other days = volt energy
                          gradient: i == days.length - 1
                              ? const LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [AppTheme.blaze, AppTheme.ember],
                                )
                              : LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [
                                    AppTheme.voltDeep.withValues(alpha: 0.55),
                                    AppTheme.volt,
                                  ],
                                ),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            toY: chartMax,
                            color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════════════
// PROGRESS DASHBOARD CARD - Inline stats row
// ═══════════════════════════════════════════════════════════════════════════════════════

class _ProgressDashboardCard extends ConsumerWidget {
  final VoidCallback onTap;

  const _ProgressDashboardCard({required this.onTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workoutsAsync = ref.watch(workoutsProvider);
    final theme = Theme.of(context);

    final workouts = workoutsAsync.valueOrNull ?? [];
    final totalWorkouts = workouts.length;
    final totalVolume = workouts.fold<double>(
      0,
      (sum, w) =>
          sum +
          w.exercises.fold<double>(
            0,
            (eSum, e) => eSum + ((e.weight ?? 0) * e.reps * e.sets),
          ),
    );
    final totalDuration = workouts.fold<int>(0, (sum, w) => sum + w.durationMinutes.round());
    final thisWeekWorkouts = workouts.where((w) {
      final diff = DateTime.now().difference(w.date).inDays;
      return diff < 7;
    }).length;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        child: DataCard(
          dense: true,
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                    ),
                    child: Icon(Icons.analytics_rounded, color: Colors.deepPurple, size: 20),
                  ),
                  const SizedBox(width: AppTheme.space3),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Performance Analytics',
                          style: GoogleFonts.bebasNeue(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Volume, strength gains & PR history',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, color: theme.colorScheme.onSurfaceVariant, size: 20),
                ],
              ),
              const SizedBox(height: AppTheme.space3),
              Divider(height: 1, color: theme.colorScheme.outlineVariant),
              const SizedBox(height: AppTheme.space3),
              Row(
                children: [
                  Expanded(
                    child: _ProgressStatPill(
                      label: 'Total Volume',
                      value: totalVolume >= 1000
                          ? '${(totalVolume / 1000).toStringAsFixed(1)}k kg'
                          : '${totalVolume.round()} kg',
                      icon: Icons.fitness_center_rounded,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: AppTheme.space3),
                  Expanded(
                    child: _ProgressStatPill(
                      label: 'Logged Sessions',
                      value: '$totalWorkouts',
                      icon: Icons.history_rounded,
                      color: theme.colorScheme.tertiary,
                    ),
                  ),
                  const SizedBox(width: AppTheme.space3),
                  Expanded(
                    child: _ProgressStatPill(
                      label: 'This Week',
                      value: '$thisWeekWorkouts',
                      icon: Icons.calendar_today_rounded,
                      color: theme.colorScheme.secondary,
                    ),
                  ),
                  const SizedBox(width: AppTheme.space3),
                  Expanded(
                    child: _ProgressStatPill(
                      label: 'Total Time',
                      value: totalDuration >= 60
                          ? '${(totalDuration / 60).toStringAsFixed(1)}h'
                          : '${totalDuration}m',
                      icon: Icons.timer_outlined,
                      color: Colors.deepPurple,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProgressStatPill extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _ProgressStatPill({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.space3, vertical: AppTheme.space2),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
        border: Border.all(color: theme.colorScheme.outlineVariant, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: color),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                    color: theme.colorScheme.onSurfaceVariant,
                    height: 1.2,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: context.dataTextTheme.displayMedium?.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurface,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}