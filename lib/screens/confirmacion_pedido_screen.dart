import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/glass_container.dart';
import 'main_wrapper.dart';

class ConfirmacionPedidoScreen extends StatelessWidget {
  const ConfirmacionPedidoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.slate950,
      body: Stack(
        children: [
          // Background Glow
          Positioned(
            top: MediaQuery.of(context).size.height * 0.2,
            left: MediaQuery.of(context).size.width * 0.2,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryRed.withValues(alpha: 0.2),
                boxShadow: [
                  BoxShadow(color: AppColors.primaryRed.withValues(alpha: 0.3), blurRadius: 150),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Animación Check (simulada)
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: AppColors.primaryRed.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primaryRed, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryRed.withValues(alpha: 0.5),
                          blurRadius: 30,
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Icon(Icons.check_rounded, size: 60, color: AppColors.primaryRed),
                    ),
                  ),
                  const SizedBox(height: 40),
                  
                  const Text(
                    '¡RESERVA\nEXITOSA!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1.0,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Ticket de Reserva
                  GlassContainer(
                    opacity: 0.05,
                    padding: const EdgeInsets.all(32),
                    borderRadius: 32,
                    child: Column(
                      children: [
                        const Text(
                          'TICKET DE RECOJO',
                          style: TextStyle(
                            color: AppColors.slate400,
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 2.0,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Burger UTP',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          decoration: BoxDecoration(
                            color: AppColors.primaryRed.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.primaryRed.withValues(alpha: 0.3)),
                          ),
                          child: const Text(
                            '#UTP-992',
                            style: TextStyle(
                              color: AppColors.primaryRed,
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 3.0,
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        const Divider(color: AppColors.slate800, thickness: 2, height: 2),
                        const SizedBox(height: 24),
                        _buildProductoItem('1x', 'Hamburguesa Clásica'),
                        const SizedBox(height: 12),
                        _buildProductoItem('1x', 'Chicha Morada'),
                        const SizedBox(height: 24),
                        const Divider(color: AppColors.slate800, thickness: 2, height: 2),
                        const SizedBox(height: 16),
                        const Text(
                          'Muestra este código al recoger tu pedido',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.slate500,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Botón volver
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => const MainWrapper()),
                          (Route<dynamic> route) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.slate800,
                        foregroundColor: AppColors.white,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'VOLVER AL INICIO',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2.0,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductoItem(String cant, String nombre) {
    return Row(
      children: [
        Text(
          cant,
          style: const TextStyle(
            color: AppColors.primaryRed,
            fontSize: 16,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          nombre,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
