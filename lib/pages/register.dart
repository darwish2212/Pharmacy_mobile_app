import 'package:flutter/material.dart';
import 'package:pharmacy_project/pages/home.dart'; // تأكد من استيراد صفحة الـ HOME
import 'package:pharmacy_project/pages/login.dart';
import 'package:pharmacy_project/shared/colors.dart';
import 'package:pharmacy_project/shared/custom_textfield.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController usernameController = TextEditingController();
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();

    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Create your account',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 40),

                  MyTextfield(
                    controller: usernameController,
                    textInputTypee: TextInputType.text,
                    ispassword: false,
                    hinttext: "Enter your username :",
                  ),
                  const SizedBox(height: 30),
                  MyTextfield(
                    controller: emailController,
                    textInputTypee: TextInputType.emailAddress,
                    ispassword: false,
                    hinttext: "Enter your Email :",
                  ),
                  const SizedBox(height: 30),
                  MyTextfield(
                    controller: passwordController,
                    textInputTypee: TextInputType.text,
                    ispassword: true,
                    hinttext: "Enter your Password :",
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {
                     
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const HOME()), 
                      );
                    },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(BTNgreen),
                      padding: MaterialStateProperty.all(EdgeInsets.all(12)),
                      shape: MaterialStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                    ),
                    child: Text("Register", style: TextStyle(fontSize: 19)),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Do you have an account?", style: TextStyle(fontSize: 18)),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const Login()),
                          );
                        },
                        child: Text('sign in', style: TextStyle(color: Colors.black, fontSize: 18)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
