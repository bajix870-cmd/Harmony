import 'package:material_ui/material_ui.dart';

import '../theme/colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HarmonyColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              const Text(
                'My Profile',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 35),

              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: HarmonyColors.mainGradient,
                ),
                child: const Icon(
                  Icons.person_rounded,
                  color: Colors.white,
                  size: 65,
                ),
              ),

              const SizedBox(height: 18),

              const Text(
                'Harmony User',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                'Music is part of my soul',
                style: TextStyle(color: HarmonyColors.muted, fontSize: 14),
              ),

              const SizedBox(height: 35),

              Row(
                children: [
                  _buildStat('12', 'Playlists'),
                  _buildStat('48', 'Songs'),
                  _buildStat('24', 'Favorites'),
                ],
              ),

              const SizedBox(height: 35),

              _buildSectionTitle('Account'),

              _buildOption(
                icon: Icons.person_outline_rounded,
                title: 'Edit Profile',
              ),

              _buildOption(
                icon: Icons.notifications_none_rounded,
                title: 'Notifications',
              ),

              _buildOption(icon: Icons.language_rounded, title: 'Language'),

              const SizedBox(height: 25),

              _buildSectionTitle('Application'),

              _buildOption(icon: Icons.dark_mode_outlined, title: 'Appearance'),

              _buildOption(
                icon: Icons.info_outline_rounded,
                title: 'About Harmony',
              ),

              _buildOption(
                icon: Icons.help_outline_rounded,
                title: 'Help & Support',
              ),

              const SizedBox(height: 30),

              Text(
                'Harmony v1.0.0',
                style: TextStyle(color: HarmonyColors.muted, fontSize: 12),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: HarmonyColors.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(color: HarmonyColors.muted, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildOption({required IconData icon, required String title}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: HarmonyColors.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: Icon(icon, color: HarmonyColors.accent),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 14),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios_rounded,
          color: HarmonyColors.muted,
          size: 15,
        ),
        onTap: () {},
      ),
    );
  }
}
