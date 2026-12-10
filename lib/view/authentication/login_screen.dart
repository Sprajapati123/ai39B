import 'dart:math';

import 'package:ai39b/view/authentication/forget_password_screen.dart';
import 'package:ai39b/view/authentication/registration_screen.dart';
import 'package:ai39b/view/dashboard/dashboard_screen.dart';
import 'package:ai39b/viewmodel/user_view_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool visibility = true;

  saveUserToLocal(String? uid) async {

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    //?? -> if null
    await prefs.setString('userId', uid ?? "");
  }

  @override
  Widget build(BuildContext context) {
    final viewmodel = context.watch<UserViewModel>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 100),

          // Text("Email"),
          TextFormField(
            controller: emailController,
            decoration: InputDecoration(
              hint: Text("abc@gmail.com"),
              filled: true,
              fillColor: Colors.blue.shade50,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent, width: 1),
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue, width: 1),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          SizedBox(height: 20),
          TextFormField(
            controller: passwordController,
            obscureText: visibility,
            decoration: InputDecoration(
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    visibility = !visibility;
                  });
                },
                icon: Icon(
                  visibility == true ? Icons.visibility : Icons.visibility_off,
                ),
              ),
              hint: Text("********"),
              filled: true,
              fillColor: Colors.blue.shade50,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent, width: 1),
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue, width: 1),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ForgetPasswordScreen(),
                      ),
                    );
                  },
                  child: Text(
                    "Forget Password?",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: viewmodel.loading
                ? CircularProgressIndicator()
                : SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () async {
                        final response = await viewmodel.login(
                          emailController.text,
                          passwordController.text,
                        );
                        if (response == true) {
                          saveUserToLocal(viewmodel.userId);
                          Fluttertoast.showToast(msg: "Login successful");
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DashboardScreen(),
                            ),
                          );
                          //navigate
                        } else {
                          //error message
                          Fluttertoast.showToast(
                            msg: viewmodel.error.toString(),
                          );
                        }
                      },
                      child: Text("Log In"),
                    ),
                  ),
          ),

          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => RegistrationScreen()),
              );
            },
            child: Text("Dont have an account? Sign up"),
          ),
        ],
      ),
    );
  }
}
