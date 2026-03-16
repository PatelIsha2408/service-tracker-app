// lib/screens/dashboard/dashboard_screen.dart
// Main dashboard with stats, recent services, and quick actions

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/app_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/widgets.dart';
import '../services/services_screen.dart';
import '../service_detail/service_detail_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final serviceProvider = context.watch<ServiceProvider>();
    final authProvider = context.watch<AuthProvider>();
    final formatter = NumberFormat('#,##,###', 'en_IN');
    final now = DateFormat('EEEE, d MMMM yyyy').format(DateTime.now());

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome back, ${authProvider.userName}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            Text(
              now,
              style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary, fontWeight: FontWeight.w400),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: InitialsAvatar(name: authProvider.userName),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => await Future.delayed(const Duration(milliseconds: 500)),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Stats Grid ──────────────────────────────────────
              _StatsGrid(serviceProvider: serviceProvider, formatter: formatter),
              const SizedBox(height: 24),

              // ── Quick Actions ────────────────────────────────────
              const SectionHeader(title: 'Quick Actions'),
              const SizedBox(height: 12),
              const _QuickActions(),
              const SizedBox(height: 24),

              // ── Recent Services ──────────────────────────────────
              SectionHeader(
                title: 'Recent Services',
                actionLabel: 'View All',
                onAction: () {
                  // Navigate to services tab
                },
              ),
              const SizedBox(height: 12),
              ...serviceProvider.recentServices.map((service) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ServiceListTile(
                  service: service,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ServiceDetailScreen(service: service)),
                  ),
                ),
              )),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Stats Grid ──────────────────────────────────────────────────────────────
class _StatsGrid extends StatelessWidget {
  final ServiceProvider serviceProvider;
  final NumberFormat formatter;

  const _StatsGrid({required this.serviceProvider, required this.formatter});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 600 ? 4 : 2;
        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: crossAxisCount,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: constraints.maxWidth > 600 ? 1.4 : 1.3,
          children: [
            StatCard(
              label: 'Total Services',
              value: serviceProvider.totalCount.toString(),
              icon: Icons.build_outlined,
              iconColor: AppTheme.primary,
              iconBg: AppTheme.primaryLight,
              subtitle: '+3 this week',
            ),
            StatCard(
              label: 'Active Services',
              value: serviceProvider.activeCount.toString(),
              icon: Icons.pending_outlined,
              iconColor: AppTheme.warning,
              iconBg: AppTheme.warningLight,
            ),
            StatCard(
              label: 'Completed',
              value: serviceProvider.completedCount.toString(),
              icon: Icons.check_circle_outline,
              iconColor: AppTheme.success,
              iconBg: AppTheme.successLight,
            ),
            StatCard(
              label: 'Total Revenue',
              value: '₹${formatter.format(serviceProvider.totalRevenue)}',
              icon: Icons.currency_rupee,
              iconColor: const Color(0xFF7C3AED),
              iconBg: const Color(0xFFF3F0FF),
              subtitle: 'This month',
            ),
          ],
        );
      },
    );
  }
}

// ── Quick Actions ────────────────────────────────────────────────────────────
class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    final actions = [
      _Action(icon: Icons.add_circle_outline, label: 'New Service', color: AppTheme.primary),
      _Action(icon: Icons.person_add_outlined, label: 'Add Owner', color: AppTheme.success),
      _Action(icon: Icons.directions_car_outlined, label: 'Add Car', color: const Color(0xFFF59E0B)),
      _Action(icon: Icons.receipt_long_outlined, label: 'Invoice', color: const Color(0xFF7C3AED)),
    ];

    return Row(
      children: actions.map((action) => Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: AppCard(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${action.label} — coming soon'),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              );
            },
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: action.color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(action.icon, color: action.color, size: 22),
                ),
                const SizedBox(height: 8),
                Text(
                  action.label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.textPrimary),
                ),
              ],
            ),
          ),
        ),
      )).toList(),
    );
  }
}

class _Action {
  final IconData icon;
  final String label;
  final Color color;
  const _Action({required this.icon, required this.label, required this.color});
}
