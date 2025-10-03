import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Barra lateral completa
          Container(
            width: 250,
            color: const Color(0xFF0F0F0F),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                // Logo no canto superior esquerdo
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.0),
                  child: Text('Team Link', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ),
                const Divider(color: Colors.white10),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  child: Text('MENU PRINCIPAL', style: TextStyle(color: Colors.white60, fontSize: 12)),
                ),
                // Itens de navegação com ícones
                ListTile(
                  leading: const Icon(Icons.dashboard, color: Colors.white),
                  title: const Text('Dashboard', style: TextStyle(color: Colors.white)),
                  selected: true,
                  selectedTileColor: const Color(0xFF1E1E1E),
                ),
                ListTile(
                  leading: const Icon(Icons.access_time_filled, color: Colors.white60),
                  title: const Text('Ponto Eletrônico', style: TextStyle(color: Colors.white60)),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.email, color: Colors.white60),
                  title: const Text('Email', style: TextStyle(color: Colors.white60)),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.feedback, color: Colors.white60),
                  title: const Text('Feedback', style: TextStyle(color: Colors.white60)),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.notifications, color: Colors.white60),
                  title: const Text('Recados', style: TextStyle(color: Colors.white60)),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.assignment, color: Colors.white60),
                  title: const Text('PDI', style: TextStyle(color: Colors.white60)),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.analytics, color: Colors.white60),
                  title: const Text('Analytics', style: TextStyle(color: Colors.white60)),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.description, color: Colors.white60),
                  title: const Text('Documentos', style: TextStyle(color: Colors.white60)),
                  onTap: () {},
                ),
                const Divider(color: Colors.white10),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  child: Text('CONTA', style: TextStyle(color: Colors.white60, fontSize: 12)),
                ),
                ListTile(
                  leading: const Icon(Icons.person, color: Colors.white60),
                  title: const Text('Perfil', style: TextStyle(color: Colors.white60)),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.settings, color: Colors.white60),
                  title: const Text('Configurações', style: TextStyle(color: Colors.white60)),
                  onTap: () {},
                ),
                const Spacer(),
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(
                      'Team Link © 2023\nGerenciamento Empresarial\n\nGerenciar cookies ou desativar',
                      style: TextStyle(color: Colors.white38, fontSize: 10)),
                ),
              ],
            ),
          ),

          // Conteúdo principal do dashboard
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Cabeçalho
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Dashboard do Gestor', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                          SizedBox(height: 4),
                          Text('Visão geral da Team Link - Conectando Equipes, Construindo Resultados',
                              style: TextStyle(color: Colors.white70)),
                        ],
                      ),
                      // Ícones no topo
                      Row(
                        children: const [
                          Icon(Icons.email_outlined, color: Colors.white54),
                          SizedBox(width: 8),
                          Icon(Icons.notifications_outlined, color: Colors.white54),
                          SizedBox(width: 16),
                          Text('GTL', style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Cards de estatísticas
                  const StatCardsRow(),
                  const SizedBox(height: 24),

                  // Abas (Visão Geral, Setores, etc.)
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E1E1E),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [
                        TabButton(label: 'Visão Geral', isSelected: true),
                        TabButton(label: 'Setores', isSelected: false),
                        TabButton(label: 'Atividades', isSelected: false),
                        TabButton(label: 'Tarefas', isSelected: false),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Seções de gráficos e listas
                  const DashboardContent(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StatCardsRow extends StatelessWidget {
  const StatCardsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(child: StatCard(title: 'Total de Funcionários', value: '56', subtitle: 'Distribuídos em 6 setores')),
        SizedBox(width: 16),
        Expanded(child: StatCard(title: 'Satisfação Média', value: '4.2', subtitle: 'de 5', showStars: true)),
        SizedBox(width: 16),
        Expanded(child: StatCard(title: 'Crescimento Médio', value: '+10.8%', subtitle: 'Crescimento mensal')),
        SizedBox(width: 16),
        Expanded(child: StatCard(title: 'Setores Ativos', value: '6', subtitle: 'Todos operacionais')),
      ],
    );
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final bool showStars;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
    this.showStars = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              const Icon(Icons.more_horiz, color: Colors.white54),
            ],
          ),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          if (showStars)
            Row(
              children: [
                Icon(Icons.star, color: Colors.yellow[700], size: 16),
                Icon(Icons.star, color: Colors.yellow[700], size: 16),
                Icon(Icons.star, color: Colors.yellow[700], size: 16),
                Icon(Icons.star, color: Colors.yellow[700], size: 16),
                Icon(Icons.star_half, color: Colors.yellow[700], size: 16),
              ],
            )
          else
            const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(color: Colors.white54)),
        ],
      ),
    );
  }
}

class TabButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  const TabButton({super.key, required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: isSelected
          ? BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(8),
      )
          : null,
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.white54,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}

class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Performance por Setor
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Performance por Setor', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Divider(color: Colors.white10),
                SectorPerformance(sector: 'TJ', score: 4.2),
                SectorPerformance(sector: 'ADM', score: 3.8),
                SectorPerformance(sector: 'FINANC', score: 4.5),
                SectorPerformance(sector: 'MARKET', score: 4.1),
                SectorPerformance(sector: 'RH', score: 3.9),
                SectorPerformance(sector: 'VENDAS', score: 4.7),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),

        // Distribuição de Funcionários
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Distribuição de Funcionários', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const Divider(color: Colors.white10),
                EmployeeDistribution(sector: 'TJ', count: 12, color: Colors.blue),
                EmployeeDistribution(sector: 'ADM', count: 8, color: Colors.green),
                EmployeeDistribution(sector: 'FINANC', count: 6, color: Colors.orange),
                EmployeeDistribution(sector: 'MARKET', count: 10, color: Colors.red),
                EmployeeDistribution(sector: 'RH', count: 5, color: Colors.purple),
                EmployeeDistribution(sector: 'VENDAS', count: 15, color: Colors.cyan),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class SectorPerformance extends StatelessWidget {
  final String sector;
  final double score;

  const SectorPerformance({super.key, required this.sector, required this.score});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(sector),
          Row(
            children: [
              Text('$score/5', style: const TextStyle(color: Colors.white60)),
              const SizedBox(width: 8),
              Row(
                children: List.generate(
                  5,
                      (index) => Icon(
                    index < score.floor()
                        ? Icons.star
                        : index < score ? Icons.star_half : Icons.star_border,
                    color: Colors.yellow[700],
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class EmployeeDistribution extends StatelessWidget {
  final String sector;
  final int count;
  final Color color;

  const EmployeeDistribution({
    super.key,
    required this.sector,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(sector),
            ],
          ),
          Text('$count funcionários', style: const TextStyle(color: Colors.white60)),
        ],
      ),
    );
  }
}