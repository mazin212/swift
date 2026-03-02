import 'package:auto_swift_1/core/components/custom_container.dart';
import 'package:auto_swift_1/core/components/custom_text_field.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustomTextField(
              controller: _email,
              hint: 'Email',
              type: TextInputType.emailAddress,
              suffix: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Icon(Icons.email_outlined),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustomTextField(
              controller: _password,
              hint: 'Password',
              type: TextInputType.text,
              suffix: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Icon(Icons.password),
              ),
            ),
          ),

          SizedBox(height: 20),

          
          //TODO do it in a custom
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: GestureDetector(
              onTap: () {},
              child: CustomContainer(
                width: double.infinity,
                height: 30,
                color: Colors.yellowAccent,
                radius: 20,
                child: Text(
                  'Login',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
