import '../models/client_dao_impl.dart';
import '../models/client.dart';
import '../models/exception.dart';

/// Camada de Serviço para Cliente
/// Aplica regras de negócio e validações antes de acessar o DAO
class ClientService {
  final _dao = ClientDAOMySQL();

  /// Salva um cliente após validar os dados
  Future<void> salvar(Client cliente) async {
    validacaoNomeSobrenome(cliente.nome);
    validacaoNomeSobrenome(cliente.sobrenome);
    validateEmail(cliente.email);
    validateIdade(cliente.idade);
    await _dao.salvar(cliente);
  }

  /// Remove um cliente pelo ID
  Future<Map<String, Client>> remover(dynamic id) async {
    return await _dao.remover(id);
  }

  /// Busca todos os clientes
  Future<Map<String, Client>> encontrar() async {
    return await _dao.encontrar();
  }

  /// Valida nome e sobrenome
  /// - Não pode ser vazio
  /// - Deve ter entre 3 e 50 caracteres
  void validacaoNomeSobrenome(String name) {
    const int min = 3;
    const int max = 50;

    if (name.isEmpty) {
      throw ExceptionLayer('O nome é obrigatório.');
    } else if (name.length < min) {
      throw ExceptionLayer('O nome deve possuir pelo menos $min caracteres.');
    } else if (name.length > max) {
      throw ExceptionLayer('O nome deve possuir no máximo $max caracteres.');
    }
  }

  /// Valida o e-mail
  /// - Não pode ser vazio
  /// - Deve conter @
  void validateEmail(String email) {
    if (email.isEmpty) {
      throw ExceptionLayer('O e-mail é obrigatório.');
    } else if (!email.contains('@')) {
      throw ExceptionLayer('O e-mail deve possuir @.');
    }
  }

  /// Valida a idade
  /// - Deve ser maior que 0
  /// - Deve ser menor que 150
  void validateIdade(int idade) {
    if (idade <= 0) {
      throw ExceptionLayer('A idade deve ser maior que 0.');
    } else if (idade > 150) {
      throw ExceptionLayer('A idade deve ser menor que 150.');
    }
  }
}
