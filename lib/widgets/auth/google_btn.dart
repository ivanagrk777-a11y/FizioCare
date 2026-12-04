import 'package:flutter/material.dart';


class GoogleButton extends StatelessWidget {
  const GoogleButton({super.key});
  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        elevation: 1,
        padding: const EdgeInsets.all(12.0),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            12.0,
          ),
        ),
      ),
      icon: const Icon(
        Icons.g_mobiledata,
        color: Colors.red,
        size:28,
      ),
      label: const Text(
        "Prijava putem Google naloga",
        style: TextStyle(color: Colors.black),
      ),
      onPressed: () async {},
    );
  }
}