import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../widgets/custom_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController auth = Get.find();
    final formKey = GlobalKey<FormState>();
    final TextEditingController idCtrl = TextEditingController();
    final TextEditingController passCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Obx(() {
        return Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    const SizedBox(height: 30),
                    TextFormField(
                      controller: idCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Username or Email',
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Enter username or email'
                          : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: passCtrl,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: 'Password'),
                      validator: (v) => (v == null || v.trim().length < 6)
                          ? 'Password must be at least 6 chars'
                          : null,
                    ),
                    const SizedBox(height: 20),
                    CustomButton(
                      label: 'Login',
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          auth.login(
                            usernameOrEmail: idCtrl.text.trim(),
                            password: passCtrl.text,
                          );
                        }
                      },
                    ),
                    const SizedBox(height: 20),
                    TextButton(
                      onPressed: () => Get.toNamed('/signup'),
                      child: const Text('Create an account'),
                    ),
                  ],
                ),
              ),
            ),
            if (auth.isLoading.value)
              Container(
                color: Colors.black26,
                child: const Center(child: CircularProgressIndicator()),
              ),
          ],
        );
      }),
    );
  }
}
