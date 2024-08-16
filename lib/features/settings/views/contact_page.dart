import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({Key? key}) : super(key: key);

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
            style: TextStyle(color: Color(0xff111928),),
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
        children: const [
          ContactItem(
            icon: Icons.facebook,
            iconColor: Colors.green,
            title: 'WhatsApp',
            description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
          ),
          ContactItem(
            icon: Icons.language,
            iconColor: Colors.blue,
            title: 'Website',
            description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
          ),
          ContactItem(
            icon: Icons.facebook,
            iconColor: Colors.blueAccent,
            title: 'Facebook',
            description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
          ),
          ContactItem(
            icon: Icons.facebook,
            iconColor: Colors.purple,
            title: 'Instagram',
            description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
          ),
        ],
      ),
    );
  }
}

class ContactItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String description;

  const ContactItem({
    Key? key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.description,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      leading: Icon(icon, color: iconColor),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16.0,
          fontWeight: FontWeight.bold,
        ),
      ),
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text(
            description,
            style: const TextStyle(fontSize: 14.0, color: Color(0xff667085)),
          ),
        ),
      ],
    );
  }
}
