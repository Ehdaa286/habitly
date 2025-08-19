
import 'package:flutter/material.dart';

Widget primaryButton({required String label, required VoidCallback onPressed}) {
  return SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed: onPressed,
      child: Text(label),
    ),
  );
}
