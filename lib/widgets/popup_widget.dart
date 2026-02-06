import 'dart:io';

import 'package:flutter/material.dart';

class PopupWidget extends StatefulWidget {
  const PopupWidget({super.key});

  @override
  State<PopupWidget> createState() => _PopupWidgetState();
}

class _PopupWidgetState extends State<PopupWidget> {
  @override
  void initState() {
    super.initState();

    // Inicialização da widget para exibir o popup
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          // configurações do pop up pra aparecer certo
          return AlertDialog(
            title: const Text('Erro de Conexão'),
            content: const Text(
              'Não foi possível conectar ao servidor. '
              'Verifique sua conexão com a internet e tente novamente.',
            ),
            actions: [
              TextButton(onPressed: () => exit(0), child: const Text('Fechar')),
            ],
          );
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}
