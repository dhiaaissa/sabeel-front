import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _userIdController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _degreeController = TextEditingController(text: 'Électricien de Bâtiment.pdf');
  final TextEditingController _experienceController = TextEditingController();
  String _gender = 'Femme';

  InputDecoration _inputDecoration(String labelText, {Widget? suffixIcon}) {
    return InputDecoration(
      labelText: labelText,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.0),
        borderSide: BorderSide.none,
      ),
      filled: true,
      fillColor: Colors.grey.shade200,
      contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0),
      labelStyle: TextStyle(color: Colors.grey.shade700),
      suffixIcon: suffixIcon,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
       title: const Center(
          child: Text(
            'Points',
            style: TextStyle(color: Colors.black),
          ),
       ),
            actions: [
          // This is a hack to center the title correctly
          Container(
            width: 56, // Same as the leading width
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 40.0,
                      backgroundImage: NetworkImage('https://via.placeholder.com/150'),
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () {
                        // Handle change profile picture action
                      },
                      child: const Text(
                        'Modifier la photo de profil',
                        style: TextStyle(color: Color(0xFF6C33DB),fontSize: 12.0,),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _nameController,
                decoration: _inputDecoration('Nom et prénom'),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _usernameController,
                decoration: _inputDecoration("Nom d'utilisateur"),
              ),
              const SizedBox(height: 20),
              const Text(
                        'INFORMATIONS PROFESSIONNELLE',
                        style: TextStyle(color: Color(0xFF6C33DB)),
                      ),
              TextFormField(
                controller: _userIdController,
                decoration: _inputDecoration('ID de l\'utilisateur', suffixIcon: const Icon(Icons.lock)),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _dobController,
                decoration: _inputDecoration('Date de naissance'),
                onTap: () async {
                  FocusScope.of(context).requestFocus(FocusNode());
                  DateTime? date = await showDatePicker(
                    context: context,
                    initialDate: DateTime(1994, 6, 12),
                    firstDate: DateTime(1900),
                    lastDate: DateTime(2100),
                  );
                  if (date != null) {
                    _dobController.text = "${date.day} ${date.month} ${date.year}";
                  }
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _phoneController,
                decoration: _inputDecoration('Numéro de téléphone'),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _emailController,
                decoration: _inputDecoration('Email'),
              ),
              const SizedBox(height: 20),
              const Text(
                'Genre',
                style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _gender = 'Homme';
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30.0),
                          color: _gender == 'Homme' ? Colors.deepPurple.shade100 : Colors.grey.shade200,
                          border: Border.all(
                            color: _gender == 'Homme' ? Colors.deepPurple : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Radio(
                              value: 'Homme',
                              groupValue: _gender,
                              onChanged: (value) {
                                setState(() {
                                  _gender = value.toString();
                                });
                              },
                              activeColor: Colors.deepPurple,
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            const Text('Homme', style: TextStyle(fontSize: 16.0)),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _gender = 'Femme';
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30.0),
                          color: _gender == 'Femme' ? Colors.deepPurple.shade100 : Colors.grey.shade200,
                          border: Border.all(
                            color: _gender == 'Femme' ? Colors.deepPurple : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Radio(
                              value: 'Femme',
                              groupValue: _gender,
                              onChanged: (value) {
                                setState(() {
                                  _gender = value.toString();
                                });
                              },
                              activeColor: Colors.deepPurple,
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            const Text('Femme', style: TextStyle(fontSize: 16.0)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                        'INFORMATIONS PROFESSIONNELLE',
                        style: TextStyle(color: Color(0xffa0a4b0),fontSize: 15.0),
                      ),
              TextFormField(
                controller: _degreeController,
                decoration: _inputDecoration(
                  'Diplôme',
                  suffixIcon: GestureDetector(
                    onTap: () {
                      setState(() {
                        _degreeController.clear();
                      });
                    },
                    child: const Icon(Icons.clear),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30.0),
                    color: Colors.grey.shade200,
                  ),
                  padding: const EdgeInsets.all(16.0),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.upload_file,
                        color: Colors.deepPurple,
                        size: 40.0,
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Cliquez pour télécharger',
                        style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Fichiers PDF, Png ou Jpg, chacun jusqu\'à 5 Mo',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _experienceController,
                maxLines: 5,
                decoration: _inputDecoration('Parlez nous de votre expérience'),
              ),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // Handle save action
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 15.0),
                  ),
                  child: const Text('Sauvegarder'),
                ),
              ),
            ],
          ),
        ),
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
          fontSize: 16.0,
          fontWeight: FontWeight.bold,
          color: Colors.deepPurple,
        ),
      ),
    );
  }
}
