import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/product_service.dart';

/// Provider para gerenciamento de estado dos Produtos
/// Conecta o serviço à interface do usuário
class ProductProvider with ChangeNotifier {
  final ProductService _service = ProductService();
  Map<String, Product> _itens = {};
  bool _isLoading = false;
  String? _error;

  /// Retorna a lista de produtos
  Map<String, Product> get itens => _itens;
  
  /// Retorna se está carregando
  bool get isLoading => _isLoading;
  
  /// Retorna mensagem de erro (se houver)
  String? get error => _error;

  /// Construtor - carrega os dados ao iniciar
  ProductProvider() {
    _service.encontrar().then((value) {
      _itens = value;
      notifyListeners();
    });
  }

  /// Salva um produto e atualiza a lista
  Future<void> put(Product produto) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      await _service.salvar(produto);
      // Após salvar, busca a lista atualizada do backend
      _itens = await _service.encontrar();
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Remove um produto e atualiza a lista
  Future<void> remove(String id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _itens = await _service.remover(id);
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Recarrega a lista de produtos do backend
  Future<void> refresh() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _itens = await _service.encontrar();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
