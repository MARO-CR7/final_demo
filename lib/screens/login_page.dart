import 'package:final_demo/screens/home_page.dart';
import 'package:final_demo/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text(
              "Login",
              style: TextStyle(color: Colors.white, fontWeight: .bold),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomTextField(
                label: "Email",
                hint: "your email",
                controller: emailController,
                prefixIcon: Icons.email,
                validator: (value) {
                  if (value == null ||
                      value.isEmpty ||
                      !value.contains("@gmail.com")) {
                    return "Check Your Email";
                  }
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomTextField(
                label: "Password",
                hint: "your password",
                controller: passwordController,
                prefixIcon: Icons.lock,
                validator: (value) {
                  if (value == null || value.isEmpty || value.length < 8) {
                    return "Check Your Password";
                  }
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomePage()),
                  );
                },
                child: Text("Login"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
