import 'package:flutter/material.dart';

class BotaoDashboard extends StatelessWidget {
  final String label;
  final Color cor;
  final IconData icone;
  final VoidCallback onTap;

  const BotaoDashboard({
    super.key,
    required this.label,
    required this.cor,
    required this.icone,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: cor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 3,
          padding: const EdgeInsets.symmetric(horizontal: 24),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Icon(icone, size: 36),
          ],
        ),
      ),
    );
  }
}
