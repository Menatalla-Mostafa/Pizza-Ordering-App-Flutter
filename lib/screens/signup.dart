import 'package:flutter/material.dart';
import 'package:fp2/service/service.auth/auth_service.dart';
import '../../navigation/AppRoutes.dart';
import '../../utiles/shared_pref.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final confirmController = TextEditingController();

  bool hidePass = true;
  bool hideConfirm = true;

  Future<void> signup() async {
    try {
      // NOTE: Changed .login to .signup to match the screen's purpose
      await AuthService.instance.signup(
          email: emailController.text.trim(),
          password: passController.text.trim());

      if (mounted) Navigator.pushReplacementNamed(context, AppRoutes.login);
    } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );

    }
  }

  Future<void> onSignup() async {
    if (!formKey.currentState!.validate()) return;
    await AuthPrefs.saveUser(
      username: usernameController.text.trim(),
      email: emailController.text.trim(),
      password: passController.text,
    );
    if (mounted) Navigator.pushReplacementNamed(context, AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
          title: const Text("Create Account"),
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              const Text("Welcome to Golden Gourmet",
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange)),
              const SizedBox(height: 20),
              TextFormField(
                controller: usernameController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                    labelText: "Username",
                    labelStyle: TextStyle(color: Colors.white70),
                    border: OutlineInputBorder()),
                validator: (v) =>
                (v == null || v.length < 3) ? "Username too short" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: emailController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                    labelText: "Email",
                    labelStyle: TextStyle(color: Colors.white70),
                    border: OutlineInputBorder()),
                validator: (v) {
                  if (v == null || !v.endsWith("@gmail.com")) {
                    return "Must be a valid @gmail.com email";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: passController,
                obscureText: hidePass,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Password",
                  labelStyle: const TextStyle(color: Colors.white70),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(hidePass ? Icons.visibility_off : Icons.visibility, color: Colors.white70),
                    onPressed: () => setState(() => hidePass = !hidePass),
                  ),
                ),
                validator: (v) {
                  if (v == null || v.length < 8) {
                    return "Password must be 8+ characters";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: confirmController,
                obscureText: hideConfirm,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Confirm Password",
                  labelStyle: const TextStyle(color: Colors.white70),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(hideConfirm ? Icons.visibility_off : Icons.visibility, color: Colors.white70),
                    onPressed: () => setState(() => hideConfirm = !hideConfirm),
                  ),
                ),
                validator: (v) {
                  if (v != passController.text) {
                    return "Passwords do not match";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.black),
                onPressed: () async {
                  await onSignup();
                  await signup();
                },
                child: const Text("Sign Up"),
              ),
              const SizedBox(height: 10), // Spacing before the login link

              // --- ADDED THIS SECTION ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Already have an account?",
                    style: TextStyle(color: Colors.white70),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, AppRoutes.login);
                    },
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              // ---------------------------
            ],
          ),
        ),
      ),
    );
  }
}