import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../../../data/services/servicio_autenticacion.dart';

class AccesoViewModel extends ChangeNotifier {
  AccesoViewModel({ServicioAutenticacion? servicio})
      : _servicio = servicio ?? ServicioAutenticacion();

  final ServicioAutenticacion _servicio;

  bool _cargando = false;
  String? _mensaje;

  bool get cargando => _cargando;
  String? get mensaje => _mensaje;

  Future<void> continuarConGoogle() async {
    _cargando = true;
    _mensaje = null;
    notifyListeners();

    try {
      final usuario = await _servicio.iniciarConGoogle();
      _mensaje = 'Sesión iniciada como ${usuario?.email ?? 'usuario'}.';
    } on FirebaseAuthException catch (e) {
      _mensaje = switch (e.code) {
        'popup-closed-by-user' ||
        'cancelled-popup-request' =>
          'Cancelaste el acceso con Google.',
        'popup-blocked' =>
          'El navegador bloqueó la ventana. Permite ventanas emergentes.',
        'unauthorized-domain' =>
          'Este dominio no está autorizado en Firebase.',
        _ => 'No se pudo iniciar sesión (${e.code}).',
      };
    } on UnsupportedError catch (e) {
      _mensaje = e.message;
    } catch (_) {
      _mensaje = 'Ocurrió un error inesperado. Intenta de nuevo.';
    } finally {
      _cargando = false;
      notifyListeners();
    }
  }
}