/// Modelo de Cliente
/// Representa um cliente com seus atributos básicos
class Client {
  String id;
  String nome;
  String sobrenome;
  String email;
  int idade;
  String? avatarUrl; // URL da foto do cliente (opcional)

  Client({
    this.id = '',
    required this.nome,
    required this.sobrenome,
    required this.email,
    required this.idade,
    this.avatarUrl,
  });

  /// Converte o objeto Client para um Map (JSON)
  /// Usado para enviar dados ao backend via HTTP
  static Map<String, dynamic> toJson(Client cliente) {
    return {
      'id': cliente.id.isEmpty ? null : cliente.id,
      'nome': cliente.nome,
      'sobrenome': cliente.sobrenome,
      'email': cliente.email,
      'idade': cliente.idade,
      'avatarUrl': cliente.avatarUrl,
    };
  }

  /// Cria um objeto Client a partir de um Map (JSON)
  /// Usado para receber dados do backend via HTTP
  static Client fromJson(Map<String, dynamic> json) {
    return Client(
      id: json['id']?.toString() ?? '',
      nome: json['nome'] ?? '',
      sobrenome: json['sobrenome'] ?? '',
      email: json['email'] ?? '',
      idade: json['idade'] is int ? json['idade'] : int.tryParse(json['idade']?.toString() ?? '0') ?? 0,
      avatarUrl: json['avatarUrl'],
    );
  }

  /// Retorna o nome completo do cliente
  String get nomeCompleto => '$nome $sobrenome';

  @override
  String toString() {
    return 'Client(id: $id, nome: $nome, sobrenome: $sobrenome, email: $email, idade: $idade)';
  }
}
