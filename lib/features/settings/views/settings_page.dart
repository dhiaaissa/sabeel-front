import 'package:flutter/material.dart';
import 'package:sabeel/features/settings/views/logout_page.dart';
import 'package:sabeel/routes/route_manager.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const SettingsSection(
            title: 'GÉNÉRALE',
            tiles: [
              SettingsTile(title: 'Profil', routeName: RouteManager.profile),
              SettingsTile(title: 'Pointes', routeName: RouteManager.points),
              SettingsTile(title: 'Notifications', routeName: RouteManager.notifications),
              SettingsTile(title: 'Langue', routeName: RouteManager.language),
            ],
          ),
          const SizedBox(height: 20),
          const SettingsSection(
            title: 'SOUTIEN',
            tiles: [
              SettingsTile(title: 'Contactez-nous', routeName: RouteManager.contact),
              SettingsTile(title: 'FAQ', routeName: RouteManager.faq),
              SettingsTile(title: 'Aide', routeName: RouteManager.help),
            ],
          ),
          const SizedBox(height: 20),
          ListTile(
            title: const Text(
              'Se déconnecter',
              style: TextStyle(color: Colors.red),
            ),
             onTap: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return const LogoutDialog();
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class SettingsSection extends StatelessWidget {
  final String title;
  final List<SettingsTile> tiles;

  const SettingsSection({
    Key? key,
    required this.title,
    required this.tiles,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xff667085),
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        ...tiles,
      ],
    );
  }
}

class SettingsTile extends StatelessWidget {
  final String title;
  final String routeName;

  const SettingsTile({
    Key? key,
    required this.title,
    required this.routeName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        Navigator.pushNamed(context, routeName);
      },
    );
  }
}
