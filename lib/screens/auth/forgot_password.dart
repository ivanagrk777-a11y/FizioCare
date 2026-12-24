
import 'package:flutter/material.dart';

import 'package:fiziocare/consts/app_colors.dart';
import 'package:fiziocare/consts/validator.dart';
import 'package:fiziocare/widgets/title_text.dart';
import 'package:fiziocare/widgets/subtitle_text.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  void _posaljiUputstva() {
    if (!_formKey.currentState!.validate()) return;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(
            Icons.mark_email_read_outlined,
            color: AppColors.lightPrimary,
            size: 45,
          ),
          title: const Text('Zahtjev evidentiran'),
          content: const Text(
            'U demonstracionoj verziji aplikacije '
            'nije omogućeno slanje email poruka.',
            textAlign: TextAlign.center,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pop(context);
              },
              child: const Text(
                'U redu',
                style: TextStyle(
                  color: AppColors.lightPrimary,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TitlesTextWidget(
          label: 'Zaboravljena lozinka',
          fontSize: 21,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 45),

                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.lightCardColor,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Icon(
                    Icons.lock_reset_rounded,
                    size: 55,
                    color: AppColors.lightPrimary,
                  ),
                ),

                const SizedBox(height: 30),

                const TitlesTextWidget(
                  label: 'Resetujte lozinku',
                  fontSize: 24,
                ),

                const SizedBox(height: 12),

                const SubtitleTextWidget(
                  label: 'Unesite e-mail adresu povezanu sa vašim nalogom. Poslaćemo vam uputstva za promjenu lozinke.',
                  fontSize: 15,
                  color: AppColors.lightTextColor,
                ),

                const SizedBox(height: 35),

                const Align(
                  alignment: Alignment.centerLeft,
                  child: TitlesTextWidget(
                    label: 'E-mail adresa',
                    fontSize: 15,
                  ),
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

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _posaljiUputstva,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.lightPrimary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      'Pošalji uputstva',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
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
