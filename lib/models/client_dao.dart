import 'client.dart';

/// Interface DAO (Data Access Object) para Cliente
/// Define o contrato de acesso a dados sem especificar a implementação
abstract class ClientDAO {
  /// Salva um cliente (POST para novo, PUT para atualização)
  Future<void> salvar(Client cliente);
  
  /// Remove um cliente pelo ID (DELETE)
  Future<Map<String, Client>> remover(dynamic id);
  
  /// Busca todos os clientes (GET)
  Future<Map<String, Client>> encontrar();
}
