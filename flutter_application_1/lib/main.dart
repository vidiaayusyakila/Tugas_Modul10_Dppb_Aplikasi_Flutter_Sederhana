import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Aplikasi Navigasi Flutter",
      initialRoute: '/',
      routes: {
        '/': (context) => const MainTabBar(),
        '/home': (context) => const HomePage(),
        '/profile': (context) => const ProfilePage(),
        '/settings': (context) => const SettingsPage(),
      },
    );
  }
}

/////////////////////////////////////////////////////////////////////////
//                     WIDGET TAB BAR (3 HALAMAN)
/////////////////////////////////////////////////////////////////////////

class MainTabBar extends StatefulWidget {
  const MainTabBar({super.key});

  @override
  State<MainTabBar> createState() => _MainTabBarState();
}

class _MainTabBarState extends State<MainTabBar>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Aplikasi dengan TabBar"),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.home), text: "Home"),
            Tab(icon: Icon(Icons.person), text: "Profile"),
            Tab(icon: Icon(Icons.settings), text: "Settings"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          HomePage(tabController: _tabController),
          ProfilePage(tabController: _tabController),
          SettingsPage(tabController: _tabController),
        ],
      ),
    );
  }
}

/////////////////////////////////////////////////////////////////////////
//                     HALAMAN HOME
/////////////////////////////////////////////////////////////////////////

class HomePage extends StatelessWidget {
  final TabController? tabController;

  const HomePage({super.key, this.tabController});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Selamat Datang di Halaman Utama",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            const Icon(Icons.home, size: 80, color: Colors.blue),
            const SizedBox(height: 30),
            const Text(
              "Gunakan tombol di bawah untuk navigasi",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                tabController?.animateTo(1);
              },
              icon: const Icon(Icons.person),
              label: const Text("Ke Halaman Profil"),
            ),
            const SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: () {
                tabController?.animateTo(2);
              },
              icon: const Icon(Icons.settings),
              label: const Text("Ke Halaman Pengaturan"),
            ),
          ],
        ),
      ),
    );
  }
}

/////////////////////////////////////////////////////////////////////////
//                     HALAMAN PROFILE
/////////////////////////////////////////////////////////////////////////

class ProfilePage extends StatelessWidget {
  final TabController? tabController;

  const ProfilePage({super.key, this.tabController});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person, size: 80, color: Colors.green),
            const SizedBox(height: 20),
            const Text(
              "Halaman Profil",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Nama: Vidia Ayu Syakila",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            const Text(
              "Email: Vidiaayusyakila@gmail.com",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            const Text(
              "Lokasi: Bandung",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                tabController?.animateTo(0);
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text("Kembali ke Home"),
            ),
          ],
        ),
      ),
    );
  }
}

/////////////////////////////////////////////////////////////////////////
//                     HALAMAN SETTINGS
/////////////////////////////////////////////////////////////////////////

class SettingsPage extends StatelessWidget {
  final TabController? tabController;

  const SettingsPage({super.key, this.tabController});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.settings, size: 80, color: Colors.orange),
            const SizedBox(height: 20),
            const Text(
              "Halaman Pengaturan",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            ListTile(
              title: const Text("Notifikasi"),
              subtitle: const Text("Aktifkan notifikasi aplikasi"),
              trailing: const Icon(Icons.notifications),
            ),
            const Divider(),
            ListTile(
              title: const Text("Mode Gelap"),
              subtitle: const Text("Gunakan mode gelap"),
              trailing: const Icon(Icons.dark_mode),
            ),
            const Divider(),
            ListTile(
              title: const Text("Bahasa"),
              subtitle: const Text("Pilih bahasa aplikasi"),
              trailing: const Icon(Icons.language),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                tabController?.animateTo(0);
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text("Kembali ke Home"),
            ),
          ],
        ),
      ),
    );
  }
}
