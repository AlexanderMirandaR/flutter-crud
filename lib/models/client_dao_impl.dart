import 'dart:convert';
import 'package:http/http.dart' as http;
import 'client.dart';
import 'client_dao.dart';

/// Implementação do DAO para Cliente usando HTTP
/// Realiza requisições REST para o backend
class ClientDAOMySQL implements ClientDAO {
  // URL base do backend - altere conforme necessário
  // Para emulador Android: 10.0.2.2:3000
  // Para dispositivo físico: IP da máquina
  static const String baseUrl = 'http://localhost:3000';

  /// GET - Busca todos os clientes do backend
  @override
  Future<Map<String, Client>> encontrar() async {
    var uri = Uri.parse('$baseUrl/clientes');
    var resposta = await http.get(uri);

    if (resposta.statusCode != 200) {
      throw Exception('Erro ao buscar clientes: ${resposta.statusCode}');
    }

    Iterable lista = json.decode(resposta.body);
    var map = <String, Client>{};

    for (var item in lista) {
      map[item['id'].toString()] = Client.fromJson(item);
    }

    return map;
  }

  /// DELETE - Remove um cliente pelo ID
  @override
  Future<Map<String, Client>> remover(dynamic id) async {
    var uri = Uri.parse('$baseUrl/clientes/$id');
    var resposta = await http.delete(uri);

    if (resposta.statusCode != 200) {
      throw Exception('Erro ao remover cliente: ${resposta.statusCode}');
    }

    return encontrar(); // Atualiza a lista
  }

  /// POST/PUT - Salva um cliente (cria ou atualiza)
  @override
  Future<void> salvar(Client cliente) async {
    var uri = Uri.parse('$baseUrl/clientes');
    final jsonText = jsonEncode(Client.toJson(cliente));

    if (cliente.id.trim().isEmpty) {
      // POST: Inserir novo cliente
      var response = await http.post(
        uri,
        body: jsonText,
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception('Erro ao criar cliente: ${response.statusCode}');
      }
    } else {
      // PUT: Atualizar cliente existente
      var response = await http.put(
        uri,
        body: jsonText,
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode != 200) {
        throw Exception('Erro ao atualizar cliente: ${response.statusCode}');
      }
    }
  }
}
