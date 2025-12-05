import '../models/product_dao_impl.dart';
import '../models/product.dart';
import '../models/exception.dart';

/// Camada de Serviço para Produto
/// Aplica regras de negócio e validações antes de acessar o DAO
class ProductService {
  final _dao = ProductDAOMySQL();

  /// Salva um produto após validar os dados
  Future<void> salvar(Product produto) async {
    validacaoNome(produto.nome);
    validacaoPreco(produto.preco);
    await _dao.salvar(produto);
  }

  /// Remove um produto pelo ID
  Future<Map<String, Product>> remover(dynamic id) async {
    return await _dao.remover(id);
  }

  /// Busca todos os produtos
  Future<Map<String, Product>> encontrar() async {
    return await _dao.encontrar();
  }

  /// Valida o nome do produto
  /// - Não pode ser vazio
  /// - Deve ter entre 2 e 100 caracteres
  void validacaoNome(String nome) {
    const int min = 2;
    const int max = 100;

    if (nome.isEmpty) {
      throw ExceptionLayer('O nome do produto é obrigatório.');
    } else if (nome.length < min) {
      throw ExceptionLayer('O nome deve possuir pelo menos $min caracteres.');
    } else if (nome.length > max) {
      throw ExceptionLayer('O nome deve possuir no máximo $max caracteres.');
    }
  }

  /// Valida o preço do produto
  /// - Deve ser maior que 0
  void validacaoPreco(double preco) {
    if (preco <= 0) {
      throw ExceptionLayer('O preço deve ser maior que 0.');
    }
  }
}
