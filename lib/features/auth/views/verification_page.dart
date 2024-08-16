import 'package:flutter/material.dart';
import 'package:sabeel/features/auth/views/reset_pasword_screen.dart';

class VerificationPage extends StatefulWidget {
  const VerificationPage({Key? key}) : super(key: key);

  @override
  _VerificationPageState createState() => _VerificationPageState();
}

class _VerificationPageState extends State<VerificationPage> {
  final TextEditingController _codeController1 = TextEditingController();
  final TextEditingController _codeController2 = TextEditingController();
  final TextEditingController _codeController3 = TextEditingController();
  final TextEditingController _codeController4 = TextEditingController();
  final TextEditingController _codeController5 = TextEditingController();
  final TextEditingController _codeController6 = TextEditingController();

  @override
  void dispose() {
    _codeController1.dispose();
    _codeController2.dispose();
    _codeController3.dispose();
    _codeController4.dispose();
    _codeController5.dispose();
    _codeController6.dispose();
    super.dispose();
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20.0),
        borderSide: const BorderSide(
          color: Colors.deepPurple,
        ),
      ),
      filled: true,
      fillColor: Colors.white,
      counterText: '',
      contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
    );
  }

  void _verifyCode() {
    String code = _codeController1.text +
        _codeController2.text +
        _codeController3.text +
        _codeController4.text +
        _codeController5.text +
        _codeController6.text;

    if (code.length == 6) {
      // Directly navigate to the ResetPasswordPage with the entered code
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResetPasswordPage(verificationCode: code),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter the 6-digit code.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFF512DA8),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30.0),
                bottomRight: Radius.circular(30.0),
              ),
            ),
            padding: const EdgeInsets.all(32.0),
            child: const Column(
              children: [
                SizedBox(height: 60),
                Text(
                  'Verification',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),
                Text(
                  "Entrez le code de vérification que nous venons d'envoyer sur votre adresse e-mail.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: SizedBox(
                          width: 50,
                          height: 60,
                          child: TextField(
                            controller: _codeController1,
                            decoration: _inputDecoration(),
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            maxLength: 1,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: SizedBox(
                          width: 50,
                          height: 60,
                          child: TextField(
                            controller: _codeController2,
                            decoration: _inputDecoration(),
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            maxLength: 1,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: SizedBox(
                          width: 50,
                          height: 60,
                          child: TextField(
                            controller: _codeController3,
                            decoration: _inputDecoration(),
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            maxLength: 1,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: SizedBox(
                          width: 50,
                          height: 60,
                          child: TextField(
                            controller: _codeController4,
                            decoration: _inputDecoration(),
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            maxLength: 1,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: SizedBox(
                          width: 50,
                          height: 60,
                          child: TextField(
                            controller: _codeController5,
                            decoration: _inputDecoration(),
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            maxLength: 1,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: SizedBox(
                          width: 50,
                          height: 60,
                          child: TextField(
                            controller: _codeController6,
                            decoration: _inputDecoration(),
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            maxLength: 1,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _verifyCode,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF8A56AC),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        textStyle: const TextStyle(fontSize: 16),
                      ),
                      child: const Text('Vérifier', style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextButton(
                    onPressed: () {
                      // Handle resend code action
                    },
                    child: const Text(
                      'Vous n\'avez pas reçu le code? Renvoyer',
                      style: TextStyle(color: Colors.orange),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
