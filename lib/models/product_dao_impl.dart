import 'dart:convert';
import 'package:http/http.dart' as http;
import 'product.dart';
import 'product_dao.dart';

/// Implementação do DAO para Produto usando HTTP
/// Realiza requisições REST para o backend
class ProductDAOMySQL implements ProductDAO {
  // URL base do backend - altere conforme necessário
  // Para emulador Android: 10.0.2.2:3000
  // Para dispositivo físico: IP da máquina
  static const String baseUrl = 'http://localhost:3000';

  /// GET - Busca todos os produtos do backend
  @override
  Future<Map<String, Product>> encontrar() async {
    var uri = Uri.parse('$baseUrl/produtos');
    var resposta = await http.get(uri);

    if (resposta.statusCode != 200) {
      throw Exception('Erro ao buscar produtos: ${resposta.statusCode}');
    }

    Iterable lista = json.decode(resposta.body);
    var map = <String, Product>{};

    for (var item in lista) {
      map[item['id'].toString()] = Product.fromJson(item);
    }

    return map;
  }

  /// DELETE - Remove um produto pelo ID
  @override
  Future<Map<String, Product>> remover(dynamic id) async {
    var uri = Uri.parse('$baseUrl/produtos/$id');
    var resposta = await http.delete(uri);

    if (resposta.statusCode != 200) {
      throw Exception('Erro ao remover produto: ${resposta.statusCode}');
    }

    return encontrar(); // Atualiza a lista
  }

  /// POST/PUT - Salva um produto (cria ou atualiza)
  @override
  Future<void> salvar(Product produto) async {
    var uri = Uri.parse('$baseUrl/produtos');
    final jsonText = jsonEncode(Product.toJson(produto));

    if (produto.id.trim().isEmpty) {
      // POST: Inserir novo produto
      var response = await http.post(
        uri,
        body: jsonText,
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception('Erro ao criar produto: ${response.statusCode}');
      }
    } else {
      // PUT: Atualizar produto existente
      var response = await http.put(
        uri,
        body: jsonText,
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode != 200) {
        throw Exception('Erro ao atualizar produto: ${response.statusCode}');
      }
    }
  }
}
