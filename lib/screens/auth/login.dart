
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:fiziocare/consts/app_colors.dart';
import 'package:fiziocare/consts/validator.dart';
import 'package:fiziocare/providers/user_provider.dart';
import 'package:fiziocare/widgets/title_text.dart';
import 'package:fiziocare/widgets/subtitle_text.dart';
import 'package:fiziocare/screens/auth/register.dart';
import 'package:fiziocare/screens/auth/forgot_password.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool hidePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _prijaviSe() {
    if (!_formKey.currentState!.validate()) return;

    final email = emailController.text.trim();

    context.read<UserProvider>().setUser(
      userId: '1',
      name: email.split('@').first,
      email: email,
      role: 'patient',
      token: 'demo-token',
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Uspješno ste prijavljeni.'),
      ),
    );

    Navigator.pop(context);
  }

  void _prijaviFizioterapeuta() {
    context.read<UserProvider>().setUser(
      userId: 'demo-admin',
      name: 'Fizioterapeut',
      email: 'fizioterapeut@fiziocare.demo',
      role: 'admin',
      token: 'demo-admin-token',
    );

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Prijavljeni ste kao fizioterapeut (demonstracija).',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 35),

                Center(
                  child: Container(
                    width: 85,
                    height: 85,
                    decoration: BoxDecoration(
                      color: AppColors.lightCardColor,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Icon(
                      Icons.health_and_safety_outlined,
                      size: 50,
                      color: AppColors.lightPrimary,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                const Center(
                  child: TitlesTextWidget(
                    label: 'Dobro došli u FizioCare',
                    fontSize: 24,
                  ),
                ),

                const SizedBox(height: 10),

                const Center(
                  child: SubtitleTextWidget(
                    label: 'Prijavite se na svoj nalog',
                    fontSize: 15,
                    color: AppColors.lightTextColor,
                  ),
                ),

                const SizedBox(height: 40),

                const TitlesTextWidget(
                  label: 'E-mail adresa',
                  fontSize: 15,
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: MyValidators.emailValidator,
                  decoration: const InputDecoration(
                    hintText: 'Unesite e-mail adresu',
                    prefixIcon: Icon(
                      Icons.email_outlined,
                      color: AppColors.lightPrimary,
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                const TitlesTextWidget(
                  label: 'Lozinka',
                  fontSize: 15,
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: passwordController,
                  obscureText: hidePassword,
                  validator: MyValidators.passwordValidator,
                  decoration: InputDecoration(
                    hintText: 'Unesite lozinku',
                    prefixIcon: const Icon(
                      Icons.lock_outline,
                      color: AppColors.lightPrimary,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          hidePassword = !hidePassword;
                        });
                      },
                      icon: Icon(
                        hidePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const ForgotPasswordScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'Zaboravili ste lozinku?',
                      style: TextStyle(
                        color: AppColors.lightPrimary,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _prijaviSe,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.lightPrimary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      'Prijavi se',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton.icon(
                    onPressed: _prijaviFizioterapeuta,
                    icon: const Icon(
                      Icons.medical_services_outlined,
                    ),
                    label: const Text(
                      'Prijava kao fizioterapeut (demo)',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.lightPrimary,
                      side: const BorderSide(
                        color: AppColors.lightPrimary,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegisterScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'Nemate nalog? Registrujte se.',
                      style: TextStyle(
                        color: AppColors.lightPrimary,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
