import 'package:clarity_visibility_sample/root_controller.dart';
import 'package:flutter/material.dart';
import 'package:clarity_flutter/clarity_flutter.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:get/get.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final config = ClarityConfig(projectId: "s8gv03dd7c", logLevel: LogLevel.None);

  runApp(ClarityWidget(clarityConfig: config, app: const MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const GetMaterialApp(home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    Navigator(onGenerateRoute: (settings) => MaterialPageRoute(builder: (_) => const Screen1())),
    Navigator(onGenerateRoute: (settings) => MaterialPageRoute(builder: (_) => const Screen2())),
    Navigator(onGenerateRoute: (settings) => MaterialPageRoute(builder: (_) => const Screen3())),
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RootController>(
      init: RootController(),
      builder: (controller) {
        return Scaffold(
          body: IndexedStack(index: _currentIndex, children: _pages),
          bottomNavigationBar: controller.isNavBarVisible
              ? BottomNavigationBar(
                  currentIndex: _currentIndex,
                  onTap: (index) => setState(() => _currentIndex = index),
                  items: const [
                    BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
                    BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
                    BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
                  ],
                )
              : null,
        );
      },
    );
  }
}

// Sample screens
class Screen1 extends StatelessWidget {
  const Screen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        child: const Text("Go to Details"),
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => const DetailScreen()));
        },
      ),
    );
  }
}

class Screen2 extends StatelessWidget {
  const Screen2({super.key});

  @override
  Widget build(BuildContext context) => const Center(child: Text("Screen 2"));
}

class Screen3 extends StatelessWidget {
  const Screen3({super.key});

  @override
  Widget build(BuildContext context) => const Center(child: Text("Screen 3"));
}

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) => VisibilityDetector(
    key: const Key("detail-screen"),
    onVisibilityChanged: (info) {
      print("Detail Screen visibility: ${info.visibleFraction}");
      if (info.visibleFraction == 1) {
        RootController.to.navBarHide();
        return;
      }
      RootController.to.navBarShow();
    },
    child: Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(title: const Text("Details")),
      body: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => ListTile(title: Text("Item #$index")),
              childCount: 50,
            ),
          ),
        ],
      ),
    ),
  );
}