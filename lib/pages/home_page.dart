import 'dart:async';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:fleet_tracker/widgets/popup_widget.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final WebViewController _controller;
  StreamSubscription<InternetStatus>? _connectionSubscription;
  bool _isConnected = false;
  bool _isLoadingConnection = true;

  @override
  void initState() {
    super.initState();

    // Inicializa o WebViewController
    _controller =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..loadRequest(
            Uri.parse(
              'https://github.com/gabriel7419',
            ),
          );

    _setupConnectionListener();
  }

  Future<void> _setupConnectionListener() async {
    // Primeiro, verifica o status inicial da conexão
    bool hasInternet = await InternetConnection().hasInternetAccess;
    if (mounted) {
      setState(() {
        _isConnected = hasInternet;
        _isLoadingConnection = false; // Conexão inicial verificada
      });
    }

    // Só então, escuta por mudanças no status da conexão
    _connectionSubscription = InternetConnection().onStatusChange.listen(
      (InternetStatus status) {
        if (mounted) {
          setState(() {
            _isConnected = status == InternetStatus.connected;
          });
        }
      },
      onError: (error) {
        // Trate possíveis erros no stream, se necessário
        return('Erro no listener de conexão: $error');
      },
      cancelOnError: false,
    );
  }

  @override
  void dispose() {
    _connectionSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // A WebView deve ser exibida independentemente
          WebViewWidget(controller: _controller),

          // Exibe um CircularProgressIndicator enquanto a conexão inicial é verificada
          if (_isLoadingConnection)
            const Center(child: CircularProgressIndicator()),

          // Exibe o PopupWidget somente se a verificação inicial indicar que não há conexao
          if (!_isConnected && !_isLoadingConnection) const PopupWidget(),
        ],
      ),
    );
  }
}
