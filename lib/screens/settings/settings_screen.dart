// lib/screens/settings/settings_screen.dart
// Settings with Cars & Owners management tabs

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/widgets.dart';
import '../login/login_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppTheme.background,
        appBar: AppBar(
          title: const Text('Settings'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'General'),
              Tab(text: 'Owners'),
              Tab(text: 'Cars'),
            ],
            labelColor: AppTheme.primary,
            unselectedLabelColor: AppTheme.textSecondary,
            indicatorColor: AppTheme.primary,
            indicatorWeight: 2.5,
          ),
        ),
        body: const TabBarView(
          children: [
            _GeneralTab(),
            _OwnersTab(),
            _CarsTab(),
          ],
        ),
      ),
    );
  }
}

// ── General Settings Tab ─────────────────────────────────────────────────────
class _GeneralTab extends StatelessWidget {
  const _GeneralTab();

  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthProvider>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Card
          AppCard(
            child: Row(
              children: [
                InitialsAvatar(name: auth.userName, size: 52),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(auth.userName, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                      const SizedBox(height: 3),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryLight,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(auth.userRole, style: const TextStyle(fontSize: 12, color: AppTheme.primary, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit_outlined, color: AppTheme.textSecondary),
                  onPressed: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          const Text('Service Center', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.textMuted, letterSpacing: 0.5)),
          const SizedBox(height: 10),

          _SettingItem(icon: Icons.store_outlined, title: 'Business Name', subtitle: 'AutoService Pro'),
          _SettingItem(icon: Icons.location_on_outlined, title: 'Address', subtitle: '123, Industrial Area, Bangalore'),
          _SettingItem(icon: Icons.phone_outlined, title: 'Contact Number', subtitle: '+91 98765 43210'),
          _SettingItem(icon: Icons.language_outlined, title: 'GST Number', subtitle: '29XXXXX1234Z5'),

          const SizedBox(height: 20),
          const Text('App Settings', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.textMuted, letterSpacing: 0.5)),
          const SizedBox(height: 10),

          _SettingItem(icon: Icons.notifications_outlined, title: 'Notifications', trailing: Switch(value: true, onChanged: (_) {}, activeColor: AppTheme.primary)),
          _SettingItem(icon: Icons.dark_mode_outlined, title: 'Dark Mode', trailing: Switch(value: false, onChanged: (_) {}, activeColor: AppTheme.primary)),
          _SettingItem(icon: Icons.currency_rupee, title: 'Currency', subtitle: 'Indian Rupee (₹)'),

          const SizedBox(height: 20),
          const Text('About', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.textMuted, letterSpacing: 0.5)),
          const SizedBox(height: 10),

          _SettingItem(icon: Icons.info_outline, title: 'App Version', subtitle: 'v1.0.0'),
          _SettingItem(icon: Icons.policy_outlined, title: 'Privacy Policy'),
          _SettingItem(icon: Icons.help_outline, title: 'Help & Support'),

          const SizedBox(height: 20),

          // Logout Button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton.icon(
              onPressed: () {
                context.read<AuthProvider>().logout();
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (_) => false,
                );
              },
              icon: const Icon(Icons.logout, color: AppTheme.error),
              label: const Text('Sign Out', style: TextStyle(color: AppTheme.error)),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppTheme.error),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _SettingItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  const _SettingItem({required this.icon, required this.title, this.subtitle, this.trailing});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      onTap: () {},
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.background,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 18, color: AppTheme.textSecondary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
                if (subtitle != null) Text(subtitle!, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
              ],
            ),
          ),
          trailing ?? const Icon(Icons.chevron_right, color: AppTheme.textMuted, size: 18),
        ],
      ),
    );
  }
}

// ── Owners Tab ───────────────────────────────────────────────────────────────
class _OwnersTab extends StatelessWidget {
  const _OwnersTab();

  @override
  Widget build(BuildContext context) {
    final owners = context.watch<SettingsProvider>().owners;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: owners.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final owner = owners[index];
          final cars = context.read<SettingsProvider>().carsForOwner(owner.id);
          return AppCard(
            child: Row(
              children: [
                InitialsAvatar(name: owner.name, size: 46),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(owner.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          const Icon(Icons.phone_outlined, size: 13, color: AppTheme.textMuted),
                          const SizedBox(width: 4),
                          Text(owner.phone, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                          const SizedBox(width: 10),
                          const Icon(Icons.directions_car_outlined, size: 13, color: AppTheme.textMuted),
                          const SizedBox(width: 4),
                          Text('${cars.length} car${cars.length != 1 ? 's' : ''}', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                        ],
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, color: AppTheme.textMuted),
                  onSelected: (_) {},
                  itemBuilder: (_) => const [
                    PopupMenuItem(value: 'edit', child: Text('Edit')),
                    PopupMenuItem(value: 'delete', child: Text('Delete')),
                  ],
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddOwnerDialog(context),
        backgroundColor: AppTheme.primary,
        icon: const Icon(Icons.person_add_outlined, color: Colors.white),
        label: const Text('Add Owner', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  void _showAddOwnerDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add New Owner'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(decoration: const InputDecoration(labelText: 'Full Name', prefixIcon: Icon(Icons.person_outline))),
            const SizedBox(height: 12),
            TextField(decoration: const InputDecoration(labelText: 'Phone Number', prefixIcon: Icon(Icons.phone_outlined)), keyboardType: TextInputType.phone),
            const SizedBox(height: 12),
            TextField(decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email_outlined)), keyboardType: TextInputType.emailAddress),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Add')),
        ],
      ),
    );
  }
}

// ── Cars Tab ─────────────────────────────────────────────────────────────────
class _CarsTab extends StatelessWidget {
  const _CarsTab();

  @override
  Widget build(BuildContext context) {
    final cars = context.watch<SettingsProvider>().cars;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: cars.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final car = cars[index];
          final owner = context.read<SettingsProvider>().owners
              .firstWhere((o) => o.id == car.ownerId, orElse: () => throw Exception('Owner not found'));
          return AppCard(
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryLight,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.directions_car_outlined, color: AppTheme.primary, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(car.displayName, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          _CarTag(car.regNumber),
                          const SizedBox(width: 6),
                          _CarTag(car.fuelType),
                          const SizedBox(width: 6),
                          _CarTag(car.color),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.person_outline, size: 13, color: AppTheme.textMuted),
                          const SizedBox(width: 4),
                          Text(owner.name, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                        ],
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, color: AppTheme.textMuted),
                  onSelected: (_) {},
                  itemBuilder: (_) => const [
                    PopupMenuItem(value: 'edit', child: Text('Edit')),
                    PopupMenuItem(value: 'delete', child: Text('Delete')),
                  ],
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: AppTheme.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Add Car', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}

class _CarTag extends StatelessWidget {
  final String label;
  const _CarTag(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: AppTheme.background,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppTheme.cardBorder),
      ),
      child: Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: AppTheme.textSecondary)),
    );
  }
}
