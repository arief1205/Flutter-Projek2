import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'package:animations/animations.dart';

// IMPORT PAGE
import 'package:myapp2/page/beranda_page.dart';
import 'package:myapp2/page/profile_page.dart';
import 'package:myapp2/page/list_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentPage = 0;

  bool isDarkMode = false;

  String nama = "";
  String alamat = "";
  String pekerjaan = "";

  void updateData(String n, String a, String p) {
    setState(() {
      nama = n;
      alamat = a;
      pekerjaan = p;
      currentPage = 2;
    });
  }

  void goToBeranda() {
    setState(() {
      currentPage = 0;
    });
  }

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      BerandaPage(onSubmit: updateData),
      ListPage(
        toggleTheme: toggleTheme,
        isDarkMode: isDarkMode,
      ),
      ProfilePage(
        nama: nama,
        alamat: alamat,
        pekerjaan: pekerjaan,
        onBack: goToBeranda,
      ),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
      ),

      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
      ),

      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,

      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.surface,
          foregroundColor: Theme.of(context).colorScheme.onSurface,

          elevation: 0,
          centerTitle: true,

          title: Text(
            currentPage == 0
                ? "Beranda"
                : currentPage == 1
                    ? "Pertemuan"
                    : "Profile",
          ),

          actions: [
            IconButton(
              icon: Icon(
                isDarkMode ? Icons.light_mode : Icons.dark_mode,
              ),
              onPressed: toggleTheme,
            ),
          ],
        ),

        body: SafeArea(
          child: PageTransitionSwitcher(
            duration: const Duration(milliseconds: 500),
            transitionBuilder: (child, animation, secondaryAnimation) {
              return FadeThroughTransition(
                animation: animation,
                secondaryAnimation: secondaryAnimation,
                fillColor: Colors.transparent,
                child: child,
              );
            },
            child: KeyedSubtree(
              key: ValueKey(currentPage),
              child: pages[currentPage],
            ),
          ),
        ),

        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentPage,
          onTap: (i) => setState(() => currentPage = i),
          items: [
            SalomonBottomBarItem(
              icon: const Icon(Icons.home),
              title: const Text("Beranda"),
              selectedColor: Colors.blue,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.list),
              title: const Text("Pertemuan"),
              selectedColor: Colors.orange,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.person),
              title: const Text("Profile"),
              selectedColor: Colors.green,
            ),
          ],
        ),
      ),
    );
  }
}