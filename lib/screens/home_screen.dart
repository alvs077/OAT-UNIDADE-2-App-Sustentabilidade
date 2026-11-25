// =============================================================================
// Tela Principal (HomeScreen) - Lista de Hábitos Sustentáveis
// =============================================================================
// Esta é a tela principal do aplicativo. Ela exibe a lista de hábitos
// cadastrados pelo usuário, permite adicionar novos hábitos, marcar como
// concluídos e removê-los. No topo, mostra um resumo do impacto ambiental
// acumulado (diferencial criativo: cálculo de CO₂ economizado).
//
// A tela carrega os hábitos salvos ao iniciar (persistência) e salva
// automaticamente toda vez que a lista é modificada.
// =============================================================================

import 'package:flutter/material.dart';
import '../models/habito.dart';
import '../services/persistencia_service.dart';
import 'estatisticas_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Lista de hábitos que é exibida na tela. Começa vazia e é preenchida
  // quando os dados salvos são carregados do SharedPreferences.
  List<Habito> _habitos = [];

  // Flag que indica se os dados ainda estão sendo carregados.
  // Enquanto true, mostramos um indicador de carregamento na tela.
  bool _carregando = true;

  // Dicas sustentáveis que aparecem no topo da tela como motivação.
  // O diferencial criativo do app: uma "dica do dia" que muda conforme o dia.
  final List<String> _dicas = [
    '🌱 Reduza o consumo de plástico descartável no dia a dia!',
    '💡 Apague as luzes ao sair de um cômodo e economize energia.',
    '🚿 Banhos de 5 minutos economizam até 90 litros de água.',
    '🚶 Caminhar ou pedalar reduz a emissão de CO₂ no transporte.',
    '♻️ Separe o lixo reciclável e contribua com a coleta seletiva.',
    '🛒 Leve sua própria sacola ao fazer compras no mercado.',
    '🌳 Plante uma árvore! Uma árvore absorve cerca de 22kg de CO₂ por ano.',
  ];

  // Mapa de ícones por categoria para tornar a interface mais visual.
  final Map<String, IconData> _iconesCategorias = {
    'Energia': Icons.bolt,
    'Água': Icons.water_drop,
    'Resíduos': Icons.recycling,
    'Transporte': Icons.directions_bike,
    'Consumo': Icons.shopping_bag,
    'Alimentação': Icons.eco,
  };

  // Mapa de cores por categoria para diferenciar visualmente cada tipo.
  final Map<String, Color> _coresCategorias = {
    'Energia': Colors.amber,
    'Água': Colors.blue,
    'Resíduos': Colors.green,
    'Transporte': Colors.orange,
    'Consumo': Colors.purple,
    'Alimentação': Colors.teal,
  };

  // Mapa de impacto estimado de CO₂ por categoria (kg por prática).
  // Valores aproximados para fins educativos.
  final Map<String, double> _impactoPorCategoria = {
    'Energia': 0.8,
    'Água': 0.3,
    'Resíduos': 0.5,
    'Transporte': 1.2,
    'Consumo': 0.6,
    'Alimentação': 0.9,
  };

  @override
  void initState() {
    super.initState();
    // Ao iniciar a tela, carregamos os hábitos salvos no dispositivo.
    // Isso faz parte da persistência: quando o app abre, buscamos os dados
    // que foram salvos anteriormente pelo SharedPreferences.
    _carregarHabitos();
  }

  // ---------------------------------------------------------------------------
  // CARREGAR HÁBITOS (parte da persistência)
  // ---------------------------------------------------------------------------
  // Chama o serviço de persistência para buscar os dados salvos.
  // Quando os dados chegam, atualizamos o estado da tela com setState()
  // para que a lista seja exibida na interface.
  Future<void> _carregarHabitos() async {
    final habitosSalvos = await PersistenciaService.carregarHabitos();
    setState(() {
      _habitos = habitosSalvos;
      _carregando = false;
    });
  }

  // ---------------------------------------------------------------------------
  // SALVAR HÁBITOS (parte da persistência)
  // ---------------------------------------------------------------------------
  // Chama o serviço de persistência para gravar a lista atual no dispositivo.
  // Este método é chamado sempre que a lista é modificada (adicionar, concluir,
  // remover), garantindo que os dados estejam sempre atualizados no armazenamento.
  Future<void> _salvarHabitos() async {
    await PersistenciaService.salvarHabitos(_habitos);
  }

  // ---------------------------------------------------------------------------
  // ADICIONAR HÁBITO
  // ---------------------------------------------------------------------------
  // Abre um diálogo para o usuário digitar o nome do novo hábito e escolher
  // a categoria. Depois de adicionar, salva a lista atualizada.
  void _mostrarDialogoAdicionar() {
    final nomeController = TextEditingController();
    String categoriaSelecionada = 'Resíduos';

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Row(
                children: [
                  Icon(Icons.add_circle, color: Color(0xFF2E7D32)),
                  SizedBox(width: 8),
                  Text('Novo Hábito'),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Campo de texto para o nome do hábito
                  TextField(
                    controller: nomeController,
                    decoration: const InputDecoration(
                      labelText: 'Descreva o hábito sustentável',
                      hintText: 'Ex: Usar garrafa reutilizável',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.eco),
                    ),
                    autofocus: true,
                    textCapitalization: TextCapitalization.sentences,
                  ),
                  const SizedBox(height: 16),
                  // Dropdown para escolher a categoria do hábito
                  DropdownButtonFormField<String>(
                    initialValue: categoriaSelecionada,
                    decoration: const InputDecoration(
                      labelText: 'Categoria',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.category),
                    ),
                    items: _iconesCategorias.keys.map((cat) {
                      return DropdownMenuItem(
                        value: cat,
                        child: Row(
                          children: [
                            Icon(_iconesCategorias[cat], size: 20,
                                color: _coresCategorias[cat]),
                            const SizedBox(width: 8),
                            Text(cat),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (valor) {
                      setDialogState(() {
                        categoriaSelecionada = valor!;
                      });
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancelar'),
                ),
                FilledButton.icon(
                  onPressed: () {
                    final nome = nomeController.text.trim();
                    if (nome.isNotEmpty) {
                      _adicionarHabito(nome, categoriaSelecionada);
                      Navigator.pop(context);
                    }
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Adicionar'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // Cria o objeto Habito e adiciona na lista. Depois salva no dispositivo.
  void _adicionarHabito(String nome, String categoria) {
    final novoHabito = Habito(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      nome: nome,
      categoria: categoria,
      criadoEm: DateTime.now(),
      // O impacto de CO₂ é definido automaticamente pela categoria escolhida
      impactoKgCO2: _impactoPorCategoria[categoria] ?? 0.5,
    );

    setState(() {
      _habitos.add(novoHabito);
    });

    // Após adicionar, salvamos a lista atualizada no SharedPreferences
    _salvarHabitos();
  }

  // ---------------------------------------------------------------------------
  // CONCLUIR HÁBITO (marcar/desmarcar como feito)
  // ---------------------------------------------------------------------------
  // Alterna o estado do hábito entre concluído e não concluído.
  // Salva a lista atualizada após a mudança.
  void _alternarConclusao(int index) {
    setState(() {
      _habitos[index].concluido = !_habitos[index].concluido;
    });
    // Salva o estado atualizado no SharedPreferences
    _salvarHabitos();
  }

  // ---------------------------------------------------------------------------
  // REMOVER HÁBITO
  // ---------------------------------------------------------------------------
  // Remove o hábito da lista com confirmação e salva a lista atualizada.
  void _removerHabito(int index) {
    final habitoRemovido = _habitos[index];

    setState(() {
      _habitos.removeAt(index);
    });

    // Salva a lista sem o hábito removido no SharedPreferences
    _salvarHabitos();

    // Mostra uma mensagem (SnackBar) informando que o hábito foi removido,
    // com opção de desfazer a remoção
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${habitoRemovido.nome} removido'),
        action: SnackBarAction(
          label: 'Desfazer',
          onPressed: () {
            setState(() {
              _habitos.insert(index, habitoRemovido);
            });
            _salvarHabitos();
          },
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // CÁLCULO DO IMPACTO AMBIENTAL (diferencial criativo)
  // ---------------------------------------------------------------------------
  // Calcula o total de CO₂ economizado somando o impacto de todos os
  // hábitos que foram marcados como concluídos.
  double get _impactoTotal {
    return _habitos
        .where((h) => h.concluido)
        .fold(0.0, (soma, h) => soma + h.impactoKgCO2);
  }

  // Retorna a dica do dia baseada no dia atual.
  // Cada dia da semana mostra uma dica diferente.
  String get _dicaDoDia {
    final indiceDia = DateTime.now().weekday % _dicas.length;
    return _dicas[indiceDia];
  }

  @override
  Widget build(BuildContext context) {
    // Conta quantos hábitos estão concluídos para mostrar no resumo
    final concluidos = _habitos.where((h) => h.concluido).length;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.eco, color: Colors.white),
            SizedBox(width: 8),
            Text('EcoHábitos', style: TextStyle(
              fontWeight: FontWeight.bold, color: Colors.white)),
          ],
        ),
        backgroundColor: const Color(0xFF2E7D32),
        // Botão para navegar à segunda tela (Estatísticas)
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart, color: Colors.white),
            tooltip: 'Ver estatísticas',
            onPressed: () {
              // Navegação para a segunda tela usando Navigator.push
              // Passamos a lista de hábitos para que a tela de estatísticas
              // possa calcular e exibir os dados de impacto.
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EstatisticasScreen(habitos: _habitos),
                ),
              );
            },
          ),
        ],
      ),
      body: _carregando
          // Enquanto os dados estão sendo carregados, mostra um spinner
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // ---------------------------------------------------------
                // CARD DE IMPACTO AMBIENTAL (diferencial criativo)
                // ---------------------------------------------------------
                // Mostra o total de CO₂ economizado e a dica do dia.
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withAlpha(80),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.public, color: Colors.white, size: 36),
                      const SizedBox(height: 8),
                      const Text(
                        'Seu Impacto Ambiental',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Mostra o total de kg de CO₂ economizados
                      Text(
                        '${_impactoTotal.toStringAsFixed(1)} kg CO₂ economizados',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$concluidos de ${_habitos.length} hábitos praticados hoje',
                        style: TextStyle(
                          color: Colors.white.withAlpha(200),
                          fontSize: 14,
                        ),
                      ),
                      const Divider(color: Colors.white38, height: 24),
                      // Dica do dia - muda a cada dia da semana
                      Text(
                        _dicaDoDia,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white.withAlpha(230),
                          fontSize: 13,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),

                // Título da seção de hábitos
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      const Icon(Icons.checklist, color: Color(0xFF2E7D32)),
                      const SizedBox(width: 8),
                      Text(
                        'Meus Hábitos (${_habitos.length})',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2E7D32),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),

                // ---------------------------------------------------------
                // LISTA DE HÁBITOS
                // ---------------------------------------------------------
                // Se a lista estiver vazia, mostra uma mensagem motivadora.
                // Se tiver hábitos, mostra cada um como um card deslizável.
                Expanded(
                  child: _habitos.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.nature_people, size: 80,
                                  color: Colors.green.withAlpha(100)),
                              const SizedBox(height: 16),
                              Text(
                                'Nenhum hábito cadastrado ainda.',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Toque no + para começar sua jornada\nsustentável!',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[500],
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          itemCount: _habitos.length,
                          itemBuilder: (context, index) {
                            final habito = _habitos[index];
                            return _buildHabitoCard(habito, index);
                          },
                        ),
                ),
              ],
            ),
      // Botão flutuante para adicionar novos hábitos
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _mostrarDialogoAdicionar,
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Novo Hábito'),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // WIDGET DO CARD DE HÁBITO
  // ---------------------------------------------------------------------------
  // Cada hábito é exibido como um card com visual diferenciado por categoria.
  // O card pode ser deslizado para a esquerda (Dismissible) para remover.
  Widget _buildHabitoCard(Habito habito, int index) {
    final cor = _coresCategorias[habito.categoria] ?? Colors.green;
    final icone = _iconesCategorias[habito.categoria] ?? Icons.eco;

    return Dismissible(
      // O Dismissible permite remover o item deslizando para o lado
      key: Key(habito.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => _removerHabito(index),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: Colors.red[400],
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 4),
        elevation: habito.concluido ? 1 : 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          // Ícone da categoria à esquerda do card
          leading: CircleAvatar(
            backgroundColor: cor.withAlpha(40),
            child: Icon(icone, color: cor),
          ),
          // Nome do hábito (riscado se já foi concluído)
          title: Text(
            habito.nome,
            style: TextStyle(
              decoration: habito.concluido
                  ? TextDecoration.lineThrough
                  : TextDecoration.none,
              color: habito.concluido ? Colors.grey : Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
          // Categoria e impacto de CO₂ abaixo do nome
          subtitle: Text(
            '${habito.categoria} • ${habito.impactoKgCO2} kg CO₂',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 12,
            ),
          ),
          // Checkbox para marcar como concluído
          trailing: Checkbox(
            value: habito.concluido,
            activeColor: const Color(0xFF2E7D32),
            onChanged: (_) => _alternarConclusao(index),
          ),
          onTap: () => _alternarConclusao(index),
        ),
      ),
    );
  }
}
