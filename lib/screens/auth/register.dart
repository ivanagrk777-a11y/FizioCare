
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:fiziocare/consts/app_colors.dart';
import 'package:fiziocare/consts/validator.dart';
import 'package:fiziocare/providers/user_provider.dart';
import 'package:fiziocare/widgets/title_text.dart';
import 'package:fiziocare/widgets/subtitle_text.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController repeatPasswordController =
      TextEditingController();

  bool hidePassword = true;
  bool hideRepeatPassword = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    repeatPasswordController.dispose();
    super.dispose();
  }

  void _registrujSe() {
    if (!_formKey.currentState!.validate()) return;

    context.read<UserProvider>().setUser(
      userId: DateTime.now().microsecondsSinceEpoch.toString(),
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      role: 'patient',
      token: 'demo-token',
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Registracija je uspješna!'),
        backgroundColor: AppColors.lightPrimary,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TitlesTextWidget(
          label: 'Registracija',
          fontSize: 22,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 15),

                const Center(
                  child: Icon(
                    Icons.person_add_alt_1_rounded,
                    size: 65,
                    color: AppColors.lightPrimary,
                  ),
                ),

                const SizedBox(height: 20),

                const Center(
                  child: TitlesTextWidget(
                    label: 'Kreirajte svoj nalog',
                    fontSize: 23,
                  ),
                ),

                const SizedBox(height: 30),

                const TitlesTextWidget(
                  label: 'Ime i prezime',
                  fontSize: 15,
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: nameController,
                  validator: MyValidators.displayNamevalidator,
                  decoration: const InputDecoration(
                    hintText: 'Unesite ime i prezime',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                ),

                const SizedBox(height: 18),

                const TitlesTextWidget(
                  label: 'E-mail adresa',
                  fontSize: 15,
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: MyValidators.emailValidator,
                  decoration: const InputDecoration(
                    hintText: 'Unesite e-mail adresu',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                ),

                const SizedBox(height: 18),

                const TitlesTextWidget(
                  label: 'Lozinka',
                  fontSize: 15,
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: passwordController,
                  obscureText: hidePassword,
                  validator: MyValidators.passwordValidator,
                  decoration: InputDecoration(
                    hintText: 'Kreirajte lozinku',
                    prefixIcon: const Icon(Icons.lock_outline),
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

                const SizedBox(height: 18),

                const TitlesTextWidget(
                  label: 'Ponovite lozinku',
                  fontSize: 15,
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: repeatPasswordController,
                  obscureText: hideRepeatPassword,
                  validator: (value) {
                    return MyValidators.repeatPasswordValidator(
                      value: value,
                      password: passwordController.text,
                    );
                  },
                  decoration: InputDecoration(
                    hintText: 'Ponovite lozinku',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          hideRepeatPassword = !hideRepeatPassword;
                        });
                      },
                      icon: Icon(
                        hideRepeatPassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _registrujSe,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.lightPrimary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      'Registruj se',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Center(
                  child: SubtitleTextWidget(
                    label: 'Registracijom kreirate svoj FizioCare nalog.',
                    fontSize: 13,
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
