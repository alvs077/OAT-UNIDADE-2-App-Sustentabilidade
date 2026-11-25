// =============================================================================
// Serviço de Persistência - Salvamento e Carregamento dos Dados
// =============================================================================
// Este arquivo é responsável por toda a persistência do aplicativo.
// Usamos o pacote SharedPreferences, que salva dados localmente no celular
// como pares chave-valor. Os dados ficam armazenados mesmo após fechar o app.
//
// COMO FUNCIONA A PERSISTÊNCIA:
//
// 1) SALVAR: Quando o usuário adiciona, conclui ou remove um hábito,
//    a lista inteira de hábitos é convertida em JSON (texto) e salva
//    no SharedPreferences sob a chave 'habitos'. Cada hábito é transformado
//    em um Map pelo método toJson(), e a lista de Maps é codificada como
//    uma string JSON usando jsonEncode().
//
// 2) CARREGAR: Quando o app abre, buscamos a string JSON salva na chave
//    'habitos' do SharedPreferences. Se existir, decodificamos essa string
//    de volta para uma lista de Maps usando jsonDecode(), e cada Map é
//    transformado de volta em um objeto Habito pelo factory Habito.fromJson().
//    Se não existir nenhum dado salvo (primeira vez que o app abre), retornamos
//    uma lista vazia.
//
// 3) REMOVER: Quando um hábito é removido da lista, salvamos a lista
//    atualizada (sem o hábito removido) novamente no SharedPreferences,
//    sobrescrevendo o dado anterior.
// =============================================================================

import 'dart:convert'; // Para usar jsonEncode() e jsonDecode()
import 'package:shared_preferences/shared_preferences.dart';
import '../models/habito.dart';

class PersistenciaService {
  // Chave usada para salvar e buscar os dados no SharedPreferences.
  // É como o "nome do arquivo" onde os hábitos ficam guardados.
  static const String _chaveHabitos = 'habitos';

  // ---------------------------------------------------------------------------
  // SALVAR HÁBITOS
  // ---------------------------------------------------------------------------
  // Recebe a lista de hábitos atual e salva no dispositivo.
  // Passo a passo:
  //   1. Obtém a instância do SharedPreferences (acesso ao armazenamento local)
  //   2. Converte cada Habito da lista em um Map usando toJson()
  //   3. Codifica a lista de Maps em uma string JSON com jsonEncode()
  //   4. Salva essa string no SharedPreferences com a chave 'habitos'
  static Future<void> salvarHabitos(List<Habito> habitos) async {
    final prefs = await SharedPreferences.getInstance();

    // Converte cada hábito para Map e depois toda a lista para JSON (texto)
    final listaJson = habitos.map((h) => h.toJson()).toList();
    final jsonString = jsonEncode(listaJson);

    // Salva a string JSON no armazenamento local do celular
    await prefs.setString(_chaveHabitos, jsonString);
  }

  // ---------------------------------------------------------------------------
  // CARREGAR HÁBITOS
  // ---------------------------------------------------------------------------
  // Busca os hábitos salvos no dispositivo e retorna como lista.
  // Passo a passo:
  //   1. Obtém a instância do SharedPreferences
  //   2. Busca a string JSON salva na chave 'habitos'
  //   3. Se não existir nada salvo (null), retorna lista vazia
  //   4. Se existir, decodifica o JSON de volta para uma lista de Maps
  //   5. Converte cada Map de volta em um objeto Habito usando fromJson()
  static Future<List<Habito>> carregarHabitos() async {
    final prefs = await SharedPreferences.getInstance();

    // Busca a string JSON. Se for a primeira vez, não existe nada salvo.
    final jsonString = prefs.getString(_chaveHabitos);

    // Se não houver dados salvos, retorna uma lista vazia
    if (jsonString == null) {
      return [];
    }

    // Decodifica o JSON de volta para uma lista de Maps
    final listaJson = jsonDecode(jsonString) as List<dynamic>;

    // Converte cada Map de volta para um objeto Habito
    return listaJson
        .map((json) => Habito.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}

