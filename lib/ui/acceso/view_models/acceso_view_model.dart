import 'package:flutter/foundation.dart';

class AccesoViewModel extends ChangeNotifier {
  String? _mensaje;

  String? get mensaje => _mensaje;

  void continuarConGoogle() {
    _mensaje = 'El acceso con Google aún no está configurado.';
    notifyListeners();
  }
}