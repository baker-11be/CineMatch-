
import 'package:material_ui/material_ui.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() => runApp(const TscApp());

class TscApp extends StatelessWidget {
  const TscApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'True Salvation Church (TSC)',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6D3E99)), useMaterial3: true),
    home: const ChurchHome(),
  );
}

class ChurchHome extends StatefulWidget {
  const ChurchHome({super.key});
  @override
  State<ChurchHome> createState() => _ChurchHomeState();
}

class _ChurchHomeState extends State<ChurchHome> {
  static const base = 'https://www.truesalvationchurch.com';
  static const pages = <(String, String, IconData)>[
    ('Home', '/', Icons.home_outlined),
    ('Live Worship', '/worship-online', Icons.live_tv_outlined),
    ('Sermons', '/sermons', Icons.menu_book_outlined),
    ('Prayer Requests', '/prayer-request', Icons.volunteer_activism_outlined),
    ('Testimonies', '/testimonies', Icons.favorite_outline),
    ('Events', '/events', Icons.event_outlined),
    ('Giving', '/give', Icons.card_giftcard_outlined),
    ('Contact', '/contact', Icons.contact_phone_outlined),
  ];
  late final WebViewController controller;
  int selected = 0;
  int progress = 0;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onProgress: (value) { if (mounted) setState(() => progress = value); },
        onPageStarted: (_) { if (mounted) setState(() { progress = 0; hasError = false; }); },
        onPageFinished: (_) { if (mounted) setState(() => progress = 100); },
        onWebResourceError: (error) {
          if (error.isForMainFrame == true && mounted) setState(() => hasError = true);
        },
      ))
      ..loadRequest(Uri.parse('$base/'));
  }

  void openPage(int index) {
    setState(() { selected = index; hasError = false; });
    controller.loadRequest(Uri.parse('$base${pages[index].$2}'));
    Navigator.maybePop(context);
  }

  Future<void> back() async {
    if (await controller.canGoBack()) {
      await controller.goBack();
    } else if (selected != 0) {
      setState(() => selected = 0);
      await controller.loadRequest(Uri.parse('$base/'));
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (didPop, result) { if (!didPop) back(); },
    child: Scaffold(
      appBar: AppBar(
        title: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('True Salvation Church', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text('TSC • Faith • Hope • Love', style: TextStyle(fontSize: 11)),
        ]),
        actions: [
          IconButton(tooltip: 'Back', onPressed: back, icon: const Icon(Icons.arrow_back)),
          IconButton(tooltip: 'Refresh', onPressed: () => controller.reload(), icon: const Icon(Icons.refresh)),
        ],
      ),
      drawer: Drawer(child: SafeArea(child: ListView(children: [
        const DrawerHeader(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.church_outlined, size: 48),
          SizedBox(height: 10),
          Text('True Salvation Church (TSC)', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          Text('Welcome to our church family'),
        ])),
        for (var i = 0; i < pages.length; i++)
          ListTile(leading: Icon(pages[i].$3), title: Text(pages[i].$1), selected: selected == i, onTap: () => openPage(i)),
      ]))),
      body: Column(children: [
        if (progress < 100) LinearProgressIndicator(value: progress / 100),
        Expanded(child: hasError
          ? Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.wifi_off, size: 48),
              const SizedBox(height: 12),
              const Text('Unable to load this page. Check your internet connection.'),
              TextButton(onPressed: () => controller.reload(), child: const Text('Try again')),
            ]))
          : WebViewWidget(controller: controller)),
      ]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: [0, 2, 3, 5].contains(selected) ? [0, 2, 3, 5].indexOf(selected) : 0,
        onDestinationSelected: (i) => openPage([0, 2, 3, 5][i]),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: 'Sermons'),
          NavigationDestination(icon: Icon(Icons.volunteer_activism_outlined), label: 'Prayer'),
          NavigationDestination(icon: Icon(Icons.event_outlined), label: 'Events'),
        ],
      ),
    ),
  );
}
