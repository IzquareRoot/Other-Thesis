import 'package:flutter/material.dart';
//import 'dashboard_screen.dart';

class AuthScreen extends StatefulWidget {
  final VoidCallback onLogin; // Add this callback

  const AuthScreen({required this.onLogin, super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = true;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final createEmailController = TextEditingController();
  final createPasswordController = TextEditingController();
  bool agreedToTerms = false;

  final List<Map<String, String>> accounts = [];

  void createAccount() {
    final email = createEmailController.text.trim();
    final password = createPasswordController.text;
    if (email.isNotEmpty && password.isNotEmpty && agreedToTerms) {
      accounts.add({'email': email, 'password': password});
      createEmailController.clear();
      createPasswordController.clear();
      setState(() {
        isLogin = true;
        agreedToTerms = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account created! Please login')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter all fields and agree to terms')),
      );
    }
  }

  void login() {
    final email = emailController.text.trim();
    final password = passwordController.text;
    final match = accounts.any(
      (acc) => acc['email'] == email && acc['password'] == password,
    );
    if (match) {
      widget.onLogin(); // Call the login callback here
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Invalid credentials')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 40),
            SizedBox(
              height: 150,
              child: Image.asset('assets/logo.png', fit: BoxFit.contain),
            ),
            isLogin ? _buildLogin() : _buildSignUp(),
          ],
        ),
      ),
    );
  }

  Widget _buildLogin() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          const Text(
            "Welcome back!",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 26,
            ),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: emailController,
            decoration: InputDecoration(
              hintText: "Email or username",
              filled: true,
              fillColor: Colors.grey[900],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              hintStyle: const TextStyle(color: Colors.white70),
            ),
            style: const TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: passwordController,
            obscureText: true,
            decoration: InputDecoration(
              hintText: "Enter your password",
              filled: true,
              fillColor: Colors.grey[900],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              hintStyle: const TextStyle(color: Colors.white70),
            ),
            style: const TextStyle(color: Colors.white),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              child: const Text(
                "Forgot password?",
                style: TextStyle(color: Colors.white70),
              ),
            ),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.cyan,
              minimumSize: const Size.fromHeight(45),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: login,
            child: const Text("Log in", style: TextStyle(fontSize: 18)),
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () => setState(() => isLogin = false),
            child: const Text(
              "Don't have an account? Sign up",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSignUp() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          const Text(
            "Create an account",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Join us and explore new possibilities!",
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: createEmailController,
            decoration: InputDecoration(
              hintText: "Sample@gmail.com",
              filled: true,
              fillColor: Colors.grey[900],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              hintStyle: const TextStyle(color: Colors.white70),
            ),
            style: const TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: createPasswordController,
            obscureText: true,
            decoration: InputDecoration(
              hintText: "Enter your password",
              filled: true,
              fillColor: Colors.grey[900],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              hintStyle: const TextStyle(color: Colors.white70),
            ),
            style: const TextStyle(color: Colors.white),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              child: const Text(
                "Forgot Password?",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ),
          ),
          Row(
            children: [
              Checkbox(
                value: agreedToTerms,
                onChanged: (val) {
                  setState(() {
                    agreedToTerms = val ?? false;
                  });
                },
              ),
              const Expanded(
                child: Text.rich(
                  TextSpan(
                    text: "I agree to the ",
                    style: TextStyle(color: Colors.white70),
                    children: [
                      TextSpan(
                        text: "Privacy Policy",
                        style: TextStyle(decoration: TextDecoration.underline),
                      ),
                      TextSpan(text: " and "),
                      TextSpan(
                        text: "Terms of Service",
                        style: TextStyle(decoration: TextDecoration.underline),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: agreedToTerms ? Colors.cyan : Colors.grey,
              minimumSize: const Size.fromHeight(45),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: agreedToTerms ? createAccount : null,
            child: const Text("Create Account", style: TextStyle(fontSize: 18)),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () => setState(() => isLogin = true),
            child: const Text(
              "Already have an account? Log in",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
