/// Modelo de Produto
/// Representa um produto com seus atributos básicos
class Product {
  String id;
  String nome;
  String descricao;
  double preco;
  DateTime? dataAtualizado;

  Product({
    this.id = '',
    required this.nome,
    required this.descricao,
    required this.preco,
    this.dataAtualizado,
  });

  /// Converte o objeto Product para um Map (JSON)
  /// Usado para enviar dados ao backend via HTTP
  static Map<String, dynamic> toJson(Product produto) {
    return {
      'id': produto.id.isEmpty ? null : produto.id,
      'nome': produto.nome,
      'descricao': produto.descricao,
      'preco': produto.preco,
      'data_atualizado': produto.dataAtualizado?.toIso8601String(),
    };
  }

  /// Cria um objeto Product a partir de um Map (JSON)
  /// Usado para receber dados do backend via HTTP
  static Product fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString() ?? '',
      nome: json['nome'] ?? '',
      descricao: json['descricao'] ?? '',
      preco: json['preco'] is double 
          ? json['preco'] 
          : double.tryParse(json['preco']?.toString() ?? '0') ?? 0.0,
      dataAtualizado: json['data_atualizado'] != null 
          ? DateTime.tryParse(json['data_atualizado'].toString())
          : null,
    );
  }

  /// Retorna o preço formatado em Real brasileiro
  String get precoFormatado => 'R\$ ${preco.toStringAsFixed(2)}';

  @override
  String toString() {
    return 'Product(id: $id, nome: $nome, descricao: $descricao, preco: $preco)';
  }
}
