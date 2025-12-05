import 'package:flutter/material.dart';
import '../models/client.dart';
import '../services/client_service.dart';

/// Provider para gerenciamento de estado dos Clientes
/// Conecta o serviço à interface do usuário
class ClientProvider with ChangeNotifier {
  final ClientService _service = ClientService();
  Map<String, Client> _itens = {};
  bool _isLoading = false;
  String? _error;

  /// Retorna a lista de clientes
  Map<String, Client> get itens => _itens;
  
  /// Retorna se está carregando
  bool get isLoading => _isLoading;
  
  /// Retorna mensagem de erro (se houver)
  String? get error => _error;

  /// Construtor - carrega os dados ao iniciar
  ClientProvider() {
    _service.encontrar().then((value) {
      _itens = value;
      notifyListeners();
    });
  }

  /// Salva um cliente e atualiza a lista
  Future<void> put(Client cliente) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      await _service.salvar(cliente);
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

  /// Remove um cliente e atualiza a lista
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

  /// Recarrega a lista de clientes do backend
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
