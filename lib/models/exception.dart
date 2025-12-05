/// Classe de exceção personalizada
/// Usada para lançar erros com mensagens específicas
class ExceptionLayer implements Exception {
  final String cause;

  ExceptionLayer(this.cause);

  @override
  String toString() {
    return cause;
  }
}
