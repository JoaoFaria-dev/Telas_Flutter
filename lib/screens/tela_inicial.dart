import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/tela_dashboard.dart';
import 'package:flutter_application_1/widgets/botao_inicial.dart';
import 'package:flutter_application_1/widgets/rodape.dart';

class TelaInicial extends StatelessWidget {
  const TelaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 60),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/images/logo_upe.png',
                        height: 160,
                      ),
                      const SizedBox(height: 20),
                      BotaoInicial(
                        label: 'Discente',
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TelaDashboard(),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      BotaoInicial(label: 'Docente', onTap: () {}),
                      const SizedBox(height: 12),
                      BotaoInicial(label: 'Coordenador', onTap: () {}),
                    ],
                  ),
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


