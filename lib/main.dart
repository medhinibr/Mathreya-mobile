import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

const mathreyaWebsiteUri = 'https://mathreya-web.vercel.app/';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MathreyaApp());
}

class MathreyaApp extends StatelessWidget {
  const MathreyaApp({super.key});

  @override
  Widget build(BuildContext context) {
    const brandGreen = Color(0xFF38785C);

    return MaterialApp(
      title: 'Mathreya',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: brandGreen),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const MathreyaShell(),
    );
  }
}

class MathreyaShell extends StatefulWidget {
  const MathreyaShell({super.key});

  @override
  State<MathreyaShell> createState() => _MathreyaShellState();
}

class _MathreyaShellState extends State<MathreyaShell> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _hasError = false;
  int _loadingProgress = 0;
  bool _canGoBack = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            if (mounted) {
              setState(() => _loadingProgress = progress);
            }
          },
          onPageStarted: (_) {
            if (mounted) {
              setState(() {
                _isLoading = true;
                _hasError = false;
                _loadingProgress = 0;
              });
            }
          },
          onPageFinished: (_) {
            if (mounted) {
              setState(() {
                _isLoading = false;
                _loadingProgress = 100;
              });
            }
            _refreshBackNavigation();
          },
          onWebResourceError: (error) {
            if (error.isForMainFrame != false && mounted) {
              setState(() {
                _hasError = true;
                _isLoading = false;
              });
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(mathreyaWebsiteUri));
  }

  Future<void> _refreshBackNavigation() async {
    final canGoBack = await _controller.canGoBack();
    if (mounted) {
      setState(() => _canGoBack = canGoBack);
    }
  }

  Future<void> _goBack() async {
    if (await _controller.canGoBack()) {
      await _controller.goBack();
      await _refreshBackNavigation();
    }
  }

  Future<void> _reload() async {
    setState(() {
      _hasError = false;
      _isLoading = true;
      _loadingProgress = 0;
    });
    await _controller.reload();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_canGoBack,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _canGoBack) {
          _goBack();
        }
      },
      child: Scaffold(
        appBar: _canGoBack
            ? AppBar(
                toolbarHeight: 48,
                title: const Text('Mathreya'),
                leading: IconButton(
                  tooltip: 'Go back',
                  onPressed: _goBack,
                  icon: const Icon(Icons.arrow_back_rounded),
                ),
              )
            : null,
        body: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              if (_hasError)
                _LoadError(onRetry: _reload)
              else
                WebViewWidget(controller: _controller),
              if (_isLoading && !_hasError)
                Align(
                  alignment: Alignment.topCenter,
                  child: LinearProgressIndicator(
                    value: _loadingProgress == 0
                        ? null
                        : _loadingProgress / 100,
                    minHeight: 2,
                    color: const Color(0xFF38785C),
                    backgroundColor: const Color(0xFFE7EFEA),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoadError extends StatelessWidget {
  const _LoadError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.wifi_off_rounded,
              size: 48,
              color: Color(0xFF38785C),
            ),
            const SizedBox(height: 20),
            Text(
              'Unable to reach Mathreya',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Check your internet connection and try again.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }
}
