import 'package:flutter/material.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({Key? key}) : super(key: key);

  @override
  _NotificationsPageState createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  // Define the state for each switch
  bool generalNotification = true;
  bool soundNotification = false;
  bool vibrationNotification = true;
  bool appUpdateNotification = true;
  bool promotionNotification = false;
  bool discountNotification = true;
  bool newServiceNotification = true;
  bool newAdviceNotification = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xff111928)),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
       title: const Center(
          child: Text(
            'Points',
            style: TextStyle(color: Color(0xff111928)),
          ),
       ),
            actions: [
          // This is a hack to center the title correctly
          Container(
            width: 56, // Same as the leading width
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const SectionHeader(title: 'Commune'),
          SwitchListTile(
            title: const Text('General Notification'),
            value: generalNotification,
            onChanged: (bool value) {
              setState(() {
                generalNotification = value;
              });
            },
          ),
          SwitchListTile(
            title: const Text('Son'),
            value: soundNotification,
            onChanged: (bool value) {
              setState(() {
                soundNotification = value;
              });
            },
          ),
          SwitchListTile(
            title: const Text('Vibration'),
            value: vibrationNotification,
            onChanged: (bool value) {
              setState(() {
                vibrationNotification = value;
              });
            },
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'System & services update'),
          SwitchListTile(
            title: const Text('Mises à jour de l\'application'),
            value: appUpdateNotification,
            onChanged: (bool value) {
              setState(() {
                appUpdateNotification = value;
              });
            },
          ),
          SwitchListTile(
            title: const Text('Promotion'),
            value: promotionNotification,
            onChanged: (bool value) {
              setState(() {
                promotionNotification = value;
              });
            },
          ),
          SwitchListTile(
            title: const Text('Remise disponible'),
            value: discountNotification,
            onChanged: (bool value) {
              setState(() {
                discountNotification = value;
              });
            },
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Autres'),
          SwitchListTile(
            title: const Text('Nouveau service disponible'),
            value: newServiceNotification,
            onChanged: (bool value) {
              setState(() {
                newServiceNotification = value;
              });
            },
          ),
          SwitchListTile(
            title: const Text('Nouveaux conseils disponibles'),
            value: newAdviceNotification,
            onChanged: (bool value) {
              setState(() {
                newAdviceNotification = value;
              });
            },
          ),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
