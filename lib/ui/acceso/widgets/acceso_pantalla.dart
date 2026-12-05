import 'package:flutter/material.dart';

import '../view_models/acceso_view_model.dart';

class AccesoPantalla extends StatefulWidget {
  const AccesoPantalla({super.key});

  @override
  State<AccesoPantalla> createState() => _AccesoPantallaState();
}

class _AccesoPantallaState extends State<AccesoPantalla> {
  final AccesoViewModel _viewModel = AccesoViewModel();

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFCF7),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: ListenableBuilder(
                listenable: _viewModel,
                builder: (context, child) {
                  final mensaje = _viewModel.mensaje;

                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Icon(
                        Icons.storefront_outlined,
                        size: 64,
                        color: Color(0xFF167A5A),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Tu Tienda Cerca',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Encuentra productos en las tiendas de tu barrio.',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        height: 48,
                        child: FilledButton(
                          onPressed: _viewModel.cargando ? null : _viewModel.continuarConGoogle,
                          child: _viewModel.cargando
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : const Text('Continuar con Google'),
                        ),
                      ),
                      if (mensaje != null) ...[
                        const SizedBox(height: 12),
                        Text(mensaje, textAlign: TextAlign.center),
                      ],
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}