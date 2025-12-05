import 'product.dart';

/// Interface DAO (Data Access Object) para Produto
/// Define o contrato de acesso a dados sem especificar a implementação
abstract class ProductDAO {
  /// Salva um produto (POST para novo, PUT para atualização)
  Future<void> salvar(Product produto);
  
  /// Remove um produto pelo ID (DELETE)
  Future<Map<String, Product>> remover(dynamic id);
  
  /// Busca todos os produtos (GET)
  Future<Map<String, Product>> encontrar();
}
