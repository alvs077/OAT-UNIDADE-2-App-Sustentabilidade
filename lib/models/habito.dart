// =============================================================================
// Modelo de dados: Habito
// =============================================================================
// Esta classe representa um único hábito sustentável cadastrado pelo usuário.
// Cada hábito tem um nome, uma categoria, se está concluído ou não,
// a data de criação e um valor de impacto ambiental estimado.
//
// Os métodos toJson() e fromJson() são usados na persistência:
// - toJson() converte o hábito em um Map (dicionário) para poder salvar
//   como string JSON no SharedPreferences.
// - fromJson() faz o caminho inverso: recebe um Map e recria o objeto Habito.
// =============================================================================

class Habito {
  String id;          // Identificador único do hábito (baseado no timestamp)
  String nome;        // Nome descritivo do hábito (ex: "Usar sacola retornável")
  String categoria;   // Categoria do hábito (ex: "Resíduos", "Energia", "Água")
  bool concluido;     // Se o hábito foi praticado/concluído hoje
  DateTime criadoEm;  // Data em que o hábito foi cadastrado
  double impactoKgCO2; // Estimativa de kg de CO₂ economizado por prática

  Habito({
    required this.id,
    required this.nome,
    required this.categoria,
    this.concluido = false,
    required this.criadoEm,
    this.impactoKgCO2 = 0.5,
  });

  // Converte o hábito para um Map (dicionário chave-valor).
  // Esse Map será transformado em JSON (texto) para salvar no SharedPreferences.
  // Salvamos cada campo individualmente: nome, categoria, status, data e impacto.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'categoria': categoria,
      'concluido': concluido,
      'criadoEm': criadoEm.toIso8601String(), // Data convertida para texto ISO
      'impactoKgCO2': impactoKgCO2,
    };
  }

  // Cria um Habito a partir de um Map (dicionário) que veio do JSON salvo.
  // Cada campo é lido do Map e convertido para o tipo correto.
  // A data é parseada de volta do formato ISO para DateTime.
  factory Habito.fromJson(Map<String, dynamic> json) {
    return Habito(
      id: json['id'] as String,
      nome: json['nome'] as String,
      categoria: json['categoria'] as String,
      concluido: json['concluido'] as bool,
      criadoEm: DateTime.parse(json['criadoEm'] as String),
      impactoKgCO2: (json['impactoKgCO2'] as num).toDouble(),
    );
  }
}

