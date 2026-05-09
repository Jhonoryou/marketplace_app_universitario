import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_button.dart';
import '../widgets/glass_container.dart';
import 'login_screen.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.slate950,
      appBar: AppBar(
        title: const Text('MI CUENTA', style: TextStyle(color: AppColors.white, fontWeight: FontWeight.w900)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Stack(
        children: [
          Positioned(
            top: -50,
            left: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryRed.withValues(alpha: 0.15),
                boxShadow: [
                  BoxShadow(color: AppColors.primaryRed.withValues(alpha: 0.2), blurRadius: 100),
                ],
              ),
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primaryRed, width: 2),
                    boxShadow: [
                      BoxShadow(color: AppColors.primaryRed.withValues(alpha: 0.3), blurRadius: 20),
                    ],
                  ),
                  child: const CircleAvatar(
                    radius: 50,
                    backgroundColor: AppColors.slate800,
                    child: Icon(Icons.person, size: 50, color: AppColors.slate400),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Estudiante UTP',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.white),
                ),
                const Text(
                  'estudiante@utp.edu.pe',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryRed),
                ),
                const SizedBox(height: 48),
                _buildOptionRow(Icons.favorite_border_rounded, 'Mis Favoritos'),
                _buildOptionRow(Icons.room_preferences_outlined, 'Preferencias de Comida'),
                _buildOptionRow(Icons.history_rounded, 'Historial de Pedidos'),
                _buildOptionRow(Icons.help_outline_rounded, 'Ayuda y Soporte'),
                const SizedBox(height: 48),
                CustomButton(
                  text: 'CERRAR SESIÓN',
                  backgroundColor: AppColors.slate900,
                  textColor: AppColors.white,
                  onPressed: () {
                    Navigator.of(context, rootNavigator: true).pushReplacement(
                      MaterialPageRoute(builder: (_) => const LoginScreen())
                    );
                  },
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionRow(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: GlassContainer(
        opacity: 0.05,
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primaryRed),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.white),
            ),
            const Spacer(),
            const Icon(Icons.chevron_right, color: AppColors.slate500),
          ],
        ),
      ),
    );
  }
}
