// =============================================================================
// Segunda Tela - Estatísticas de Impacto Ambiental
// =============================================================================
// Esta é a segunda tela do aplicativo, acessível pelo ícone de gráfico
// na AppBar da tela principal. Ela recebe a lista de hábitos por parâmetro
// e calcula estatísticas detalhadas sobre o impacto ambiental do usuário.
//
// A navegação até aqui é feita usando Navigator.push(), que empilha esta
// tela sobre a tela principal. O botão de voltar (seta) aparece
// automaticamente na AppBar por causa do push.
//
// DIFERENCIAL CRIATIVO: Esta tela mostra o impacto de CO₂ economizado
// por categoria, equivalências ambientais (quantas árvores, km de carro),
// e uma meta semanal que incentiva o usuário a praticar mais hábitos.
// =============================================================================

import 'package:flutter/material.dart';
import '../models/habito.dart';

class EstatisticasScreen extends StatelessWidget {
  // Recebe a lista de hábitos da tela principal para calcular estatísticas
  final List<Habito> habitos;

  const EstatisticasScreen({super.key, required this.habitos});

  @override
  Widget build(BuildContext context) {
    // --- Cálculos de estatísticas ---

    // Total de hábitos concluídos
    final concluidos = habitos.where((h) => h.concluido).toList();
    final totalConcluidos = concluidos.length;

    // Total de CO₂ economizado (soma do impacto de cada hábito concluído)
    final totalCO2 = concluidos.fold(0.0, (soma, h) => soma + h.impactoKgCO2);

    // Porcentagem de conclusão dos hábitos
    final porcentagem = habitos.isEmpty
        ? 0.0
        : (totalConcluidos / habitos.length) * 100;

    // Contagem de hábitos por categoria (para mostrar distribuição)
    final Map<String, int> porCategoria = {};
    final Map<String, double> co2PorCategoria = {};
    for (final h in habitos) {
      porCategoria[h.categoria] = (porCategoria[h.categoria] ?? 0) + 1;
      if (h.concluido) {
        co2PorCategoria[h.categoria] =
            (co2PorCategoria[h.categoria] ?? 0) + h.impactoKgCO2;
      }
    }

    // --- Equivalências ambientais (diferencial criativo) ---
    // Converte o CO₂ economizado em equivalências visuais e educativas
    // para que o usuário entenda o impacto real dos seus hábitos.
    final arvoresEquivalentes = totalCO2 / 22.0; // 1 árvore absorve ~22kg CO₂/ano
    final kmCarroEvitados = totalCO2 / 0.12;     // 1 km de carro emite ~0.12kg CO₂
    final litrosAguaSalvos = totalCO2 * 50;       // Estimativa simbólica

    // Meta semanal: objetivo de praticar pelo menos 7 hábitos por semana
    final metaSemanal = 7;
    final progressoMeta = totalConcluidos.clamp(0, metaSemanal);

    // Mapa de cores por categoria
    final Map<String, Color> coresCategorias = {
      'Energia': Colors.amber,
      'Água': Colors.blue,
      'Resíduos': Colors.green,
      'Transporte': Colors.orange,
      'Consumo': Colors.purple,
      'Alimentação': Colors.teal,
    };

    // Mapa de ícones por categoria
    final Map<String, IconData> iconesCategorias = {
      'Energia': Icons.bolt,
      'Água': Icons.water_drop,
      'Resíduos': Icons.recycling,
      'Transporte': Icons.directions_bike,
      'Consumo': Icons.shopping_bag,
      'Alimentação': Icons.eco,
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('Estatísticas', style: TextStyle(
          fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF2E7D32),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------------------------------------------------------------
            // CARD DE RESUMO GERAL
            // ---------------------------------------------------------------
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1B5E20), Color(0xFF43A047)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.emoji_nature, color: Colors.white, size: 40),
                    const SizedBox(height: 12),
                    const Text(
                      'Impacto Total',
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                    Text(
                      '${totalCO2.toStringAsFixed(1)} kg CO₂',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'economizados',
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    // Resumo em linha: total, concluídos e porcentagem
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildMiniStat('Total', '${habitos.length}', Icons.list),
                        _buildMiniStat('Feitos', '$totalConcluidos', Icons.check_circle),
                        _buildMiniStat('Taxa', '${porcentagem.toStringAsFixed(0)}%', Icons.trending_up),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ---------------------------------------------------------------
            // META SEMANAL (diferencial criativo)
            // ---------------------------------------------------------------
            const Text(
              '🎯 Meta Semanal',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'Pratique pelo menos $metaSemanal hábitos esta semana!',
                      style: const TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 12),
                    // Barra de progresso da meta semanal
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: progressoMeta / metaSemanal,
                        minHeight: 16,
                        backgroundColor: Colors.grey[200],
                        valueColor: AlwaysStoppedAnimation<Color>(
                          progressoMeta >= metaSemanal
                              ? Colors.green
                              : Colors.orange,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$progressoMeta / $metaSemanal hábitos',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: progressoMeta >= metaSemanal
                            ? Colors.green
                            : Colors.orange,
                      ),
                    ),
                    if (progressoMeta >= metaSemanal)
                      const Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text(
                          '🏆 Parabéns! Meta alcançada!',
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ---------------------------------------------------------------
            // EQUIVALÊNCIAS AMBIENTAIS (diferencial criativo)
            // ---------------------------------------------------------------
            const Text(
              '🌍 Equivalências Ambientais',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // Mostra o impacto em termos que fazem sentido para o usuário
            Row(
              children: [
                Expanded(
                  child: _buildEquivalenciaCard(
                    '🌳',
                    arvoresEquivalentes.toStringAsFixed(2),
                    'árvores\nplantadas',
                    Colors.green,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildEquivalenciaCard(
                    '🚗',
                    kmCarroEvitados.toStringAsFixed(1),
                    'km de carro\nevitados',
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildEquivalenciaCard(
                    '💧',
                    litrosAguaSalvos.toStringAsFixed(0),
                    'litros de\nágua salvos',
                    Colors.cyan,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // ---------------------------------------------------------------
            // IMPACTO POR CATEGORIA
            // ---------------------------------------------------------------
            const Text(
              '📊 Impacto por Categoria',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (porCategoria.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: Text(
                      'Adicione hábitos para ver as estatísticas por categoria.',
                      style: TextStyle(color: Colors.grey[600]),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              )
            else
              ...porCategoria.entries.map((entry) {
                final categoria = entry.key;
                final total = entry.value;
                final co2 = co2PorCategoria[categoria] ?? 0.0;
                final cor = coresCategorias[categoria] ?? Colors.green;
                final icone = iconesCategorias[categoria] ?? Icons.eco;

                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: cor.withAlpha(40),
                      child: Icon(icone, color: cor),
                    ),
                    title: Text(
                      categoria,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('$total hábito(s) cadastrado(s)'),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${co2.toStringAsFixed(1)} kg',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: cor,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          'CO₂ eco.',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            const SizedBox(height: 24),

            // ---------------------------------------------------------------
            // MENSAGEM MOTIVACIONAL
            // ---------------------------------------------------------------
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF81C784)),
              ),
              child: Column(
                children: [
                  const Text(
                    '💚',
                    style: TextStyle(fontSize: 32),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    totalConcluidos == 0
                        ? 'Comece praticando seus hábitos sustentáveis hoje!'
                        : totalConcluidos < 3
                            ? 'Bom começo! Continue praticando seus hábitos.'
                            : totalConcluidos < 5
                                ? 'Muito bem! Você está fazendo a diferença!'
                                : 'Incrível! Você é um exemplo de sustentabilidade! 🌟',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF2E7D32),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  // Widget auxiliar para os mini-stats no card de resumo
  Widget _buildMiniStat(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }

  // Widget auxiliar para os cards de equivalência ambiental
  Widget _buildEquivalenciaCard(
      String emoji, String valor, String descricao, Color cor) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 4),
            Text(
              valor,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: cor,
              ),
            ),
            Text(
              descricao,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

