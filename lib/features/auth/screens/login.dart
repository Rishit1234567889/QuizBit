import 'package:flutter/material.dart';
import 'package:quizbit/features/auth/auth_controller.dart';
import 'package:quizbit/features/auth/screens/signup.dart';
import 'package:quizbit/features/core/utils/snackbar_helper.dart';
import 'package:quizbit/features/home/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final setPasswordController = TextEditingController();

  final AuthController _authController = AuthController();
  bool isLoading = false;
  String? err;

  Future<void> _login() async {
    SnackbarHelper.showInfo(context, "Login is in process...");
    setState(() {
      isLoading = true;
      err = null;
    });
    bool success = await _authController.login(
      emailController.text,
      setPasswordController.text,
    );
    await _authController.handleUserProfile();

    setState(() {
      isLoading = false;
      err = success ? null : _authController.errorMessage;
    });
    if (success) {
      SnackbarHelper.showSuccess(context, "Login successful");

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    } else {
      debugPrint("LOGIN FAILED: $err");
      SnackbarHelper.showError(context, "Login Failed with err: ${err}");
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      SnackbarHelper.showInfo(context, "LOGIN IS REQUIRED TO CONTINUE");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 36),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Welcome Back To", style: TextStyle(fontSize: 18)),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "QuizBit",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Learning Made Easy!",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  SizedBox(height: 40),
                  Text("Login to your account", style: TextStyle(fontSize: 16)),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                      hintText: "Enter Your Email",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Email cannot be empty";
                      }
                      final emailRegex = RegExp(
                        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                      );
                      if (!emailRegex.hasMatch(value)) {
                        return "Provide valid address";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: setPasswordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Enter Your Password",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Password cannot be empty";
                      }
                      if (value.length < 6) {
                        return "Password must be atleast 6 character";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignupScreen(),
                            ),
                          );
                        },
                        child: Text("New User"),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        child: Text("Forgot Password"),
                      ),
                    ],
                  ),
                  SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: isLoading ? null: () async {
                        if (_formKey.currentState!.validate()) {
                          print("VALIDATION PASSED");
                          await _login();
                        } else {
                          print("VALIDATION FAILED");
                        }
                      },
                      child: isLoading? CircularProgressIndicator(): Text("Login"),
                    ),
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
