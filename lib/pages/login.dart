   import 'package:flutter/material.dart';
import 'package:pharmacy_project/pages/home.dart'; 
import 'package:pharmacy_project/pages/register.dart';
import 'package:pharmacy_project/shared/colors.dart';
import 'package:pharmacy_project/shared/custom_textfield.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();

    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Welcome Back',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 40),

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
                    // مباشرة الدخول للـ HOME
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
                  child: Text("Sign in", style: TextStyle(fontSize: 19)),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Do not have an account?", style: TextStyle(fontSize: 18)),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const Register()),
                        );
                      },
                      child: Text('sign up', style: TextStyle(color: Colors.black, fontSize: 18)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

    

