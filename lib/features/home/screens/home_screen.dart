import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Öğrenci Bilgi Sistemi"),
        actions: [
          // Çıkış Yap Butonu (Geçici)
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // TODO: AuthController'a logout metodu ekleyip buradan çağıracağız.
            },
          )
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          _buildModuleCard(
            context,
            icon: Icons.assignment,
            title: "Notlar",
            color: Colors.blue,
            onTap: () {
              // Navigator.push(context, MaterialPageRoute(builder: (_) => const GradesScreen()));
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Notlar modülü henüz hazır değil")));
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.description,
            title: "Transkript",
            color: Colors.orange,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildModuleCard(BuildContext context, {required IconData icon, required String title, required Color color, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 4))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: color.withValues(alpha: 0.1),
              child: Icon(icon, size: 30, color: color),
            ),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}