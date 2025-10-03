import 'package:flutter/material.dart';
import 'package:sistema_web_responsivel/page/analytics_page.dart';
import 'package:sistema_web_responsivel/page/configuracoes_page.dart';
import 'package:sistema_web_responsivel/page/documentos_page.dart';
import 'package:sistema_web_responsivel/page/email_page.dart';
import 'package:sistema_web_responsivel/page/feedback_page.dart';
import 'package:sistema_web_responsivel/page/pdi_page.dart';
import 'package:sistema_web_responsivel/page/perfil_page.dart';
import 'package:sistema_web_responsivel/page/ponto_page.dart';
import 'package:sistema_web_responsivel/page/recados_page.dart';
import 'login_page.dart';
import 'dashboard_page.dart';

void main() {
  runApp(const TeamLinkApp());
}

class TeamLinkApp extends StatelessWidget {
  const TeamLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Team Link',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF141414),
        useMaterial3: true,
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/dashboard': (context) => const DashboardPage(),
        '/ponto': (context) => const PontoPage(),
        '/email': (context) => const EmailPage(),
        '/feedback': (context) => const FeedbackPage(),
        '/recados': (context) => const RecadosPage(),
        '/pdi': (context) => const PdiPage(),
        '/analytics': (context) => const AnalyticsPage(),
        '/documentos': (context) => const DocumentosPage(),
        '/perfil': (context) => const PerfilPage(),
        '/configuracoes': (context) => const ConfiguracoesPage(),
      },
    );
  }
}
