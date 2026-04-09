import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/botao_dashboard.dart';
import 'package:flutter_application_1/widgets/rodape.dart';

class TelaDashboard extends StatelessWidget {
  const TelaDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: Row(
          children: [
            Image.asset('assets/images/logo_upe.png', height: 36),
            const SizedBox(width: 10),
            const Text(
              'SIGA UPE',
              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      drawer: const Drawer(),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    Text(
                      'Olá, João Miguel!',
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 28),
                    BotaoDashboard(
                      label: 'Notas',
                      cor: const Color(0xFF1A237E),
                      icone: Icons.school_outlined,
                      onTap: () {},
                    ),
                    const SizedBox(height: 12),
                    BotaoDashboard(
                      label: 'Horários',
                      cor: const Color(0xFF2E7D32),
                      icone: Icons.calendar_month_outlined,
                      onTap: () {},
                    ),
                    const SizedBox(height: 12),
                    BotaoDashboard(
                      label: 'Declarações',
                      cor: const Color(0xFF6A1B9A),
                      icone: Icons.file_copy_outlined,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ),
            const Rodape(),
          ],
        ),
      ),
    );
  }
}
