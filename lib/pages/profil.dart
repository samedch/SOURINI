import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sourini VF',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Roboto', scaffoldBackgroundColor: const Color(0xFFF5F5F5)),
      home: const ProfilPage(),
    );
  }
}

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});
  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  int _selectedIndex = 4;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A2E),
        leading: const Icon(Icons.menu, color: Colors.white),
        title: const Text('sourini vf', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(children: [
          _buildHeader(),
          const SizedBox(height: 16),
          _buildStatsRow(),
          const SizedBox(height: 16),
          _buildPersonalInfoCard(),
          const SizedBox(height: 16),
          _buildSettingsCard(),
          const SizedBox(height: 16),
        ]),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2E8B57), Color(0xFF1A6B3A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(children: [
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
              child: const Center(child: Text('S', style: TextStyle(color: Color(0xFF2E8B57), fontWeight: FontWeight.bold, fontSize: 20))),
            ),
            const SizedBox(width: 10),
            const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Bonjour,', style: TextStyle(color: Colors.white70, fontSize: 12)),
              Text('Mohammed Houssem', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
            ]),
            const Spacer(),
            Stack(children: [
              Container(
                width: 38, height: 38,
                decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.notifications, color: Color(0xFFFFC107), size: 22),
              ),
              Positioned(
                top: 4, right: 4,
                child: Container(
                  width: 16, height: 16,
                  decoration: const BoxDecoration(color: Color(0xFFFF5722), shape: BoxShape.circle),
                  child: const Center(child: Text('2', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))),
                ),
              ),
            ]),
            const SizedBox(width: 8),
            Container(
              width: 38, height: 38,
              decoration: BoxDecoration(color: const Color(0xFFFFC107), borderRadius: BorderRadius.circular(10)),
              child: const Center(child: Text('M', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18))),
            ),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            width: double.infinity, height: 48,
            decoration: BoxDecoration(color: const Color(0xFFE53935), borderRadius: BorderRadius.circular(10)),
child: const Center(child: Text('🚨  BOUTON D\'URGENCE',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15, letterSpacing: 1))),
          ),
        ),
        const SizedBox(height: 24),
        Container(
          width: 72, height: 72,
          decoration: BoxDecoration(color: const Color(0xFFFFC107), borderRadius: BorderRadius.circular(18)),
          child: const Center(child: Text('M', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 36))),
        ),
        const SizedBox(height: 12),
        const Text('Mohammed Houssem Eddine', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        const SizedBox(height: 4),
        const Text('mhoussem@email.com · Oran', style: TextStyle(color: Colors.white70, fontSize: 13)),
        const SizedBox(height: 24),
      ]),
    );
  }

  Widget _buildStatsRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(children: [
        _buildStatCard('2', 'Contrats'),
        const SizedBox(width: 12),
        _buildStatCard('1', 'Sinistres'),
        const SizedBox(width: 12),
        _buildStatCard('3', 'Renouvellements'),
      ]),
    );
  }

  Widget _buildStatCard(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Column(children: [
          Text(value, style: const TextStyle(color: Color(0xFF2E8B57), fontWeight: FontWeight.bold, fontSize: 22)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12), textAlign: TextAlign.center),
        ]),
      ),
    );
  }

  Widget _buildPersonalInfoCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Informations personnelles',
            style: TextStyle(color: Color(0xFF2E8B57), fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 16),
          _buildInfoRow('Nom', 'ZIDANE Mohammed Houssem'),
          const Divider(height: 24),
          _buildInfoRow('Téléphone', '+213 781014607'),
          const Divider(height: 24),
          _buildInfoRow('Wilaya', 'tlemcen'),
        ]),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
        Text(value, style: const TextStyle(color: Color(0xFF1A1A2E), fontWeight: FontWeight.w500, fontSize: 14)),
      ],
    );
  }

  Widget _buildSettingsCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Column(children: [
          _buildSettingsRow(icon: Icons.language, title: 'Langue', trailing: 'Français / عربي'),
          const Divider(height: 1, indent: 56),
          _buildSettingsRow(icon: Icons.notifications_outlined, title: 'Notifications', trailing: 'Activées'),
          const Divider(height: 1, indent: 56),
_buildSettingsRow(icon: Icons.description_outlined, title: "Conditions d'utilisation", trailing: ''),
          const Divider(height: 1, indent: 56),
          _buildSettingsRow(icon: Icons.logout, title: 'Se déconnecter', trailing: '', isDestructive: true),
        ]),
      ),
    );
  }

  Widget _buildSettingsRow({required IconData icon, required String title, required String trailing, bool isDestructive = false}) {
    return ListTile(
      leading: Icon(icon, color: isDestructive ? Colors.red : Colors.grey, size: 22),
      title: Text(title, style: TextStyle(color: isDestructive ? Colors.red : const Color(0xFF1A1A2E), fontSize: 14)),
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
        if (trailing.isNotEmpty) Text(trailing, style: const TextStyle(color: Colors.grey, fontSize: 13)),
        const SizedBox(width: 4),
        const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
      ]),
    );
  }

  Widget _buildBottomNavBar() {
    final items = [
      {'icon': Icons.grid_view, 'label': 'Accueil'},
      {'icon': Icons.business, 'label': 'Compagnies'},
      {'icon': Icons.location_on_outlined, 'label': 'Agences'},
      {'icon': Icons.chat_bubble_outline, 'label': 'Assistant'},
      {'icon': Icons.person, 'label': 'Profil'},
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, -2))],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (i) {
              final isSelected = i == _selectedIndex;
              return GestureDetector(
                onTap: () => setState(() => _selectedIndex = i),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFF2E8B57) : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(items[i]['icon'] as IconData, color: isSelected ? Colors.white : Colors.grey, size: 22),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    items[i]['label'] as String,
                    style: TextStyle(
                      fontSize: 10,
                      color: isSelected ? const Color(0xFF2E8B57) : Colors.grey,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ]),
              );
            }),
          ),
        ),
      ),
    );
  }
}