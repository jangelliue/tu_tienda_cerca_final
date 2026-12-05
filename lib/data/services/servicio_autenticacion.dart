import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class ServicioAutenticacion {
  ServicioAutenticacion({FirebaseAuth? auth})
      : _auth = auth ?? FirebaseAuth.instance;

  final FirebaseAuth _auth;

  Future<User?> iniciarConGoogle() async {
    if (!kIsWeb) {
      throw UnsupportedError(
        'El acceso con Google está disponible por ahora solo en web.',
      );
    }
    final credencial = await _auth.signInWithPopup(GoogleAuthProvider());
    return credencial.user;
  }
}