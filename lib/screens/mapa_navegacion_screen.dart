import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/glass_container.dart';

class MapaNavegacionScreen extends StatefulWidget {
  const MapaNavegacionScreen({super.key});

  @override
  State<MapaNavegacionScreen> createState() => _MapaNavegacionScreenState();
}

class _MapaNavegacionScreenState extends State<MapaNavegacionScreen> {
  String modo = 'caminar';

  final Map<String, Map<String, String>> opciones = {
    'caminar': {'tiempo': '5 min', 'icono': '🚶', 'llegada': '1:10 p. m.', 'dist': '400 m'},
    'bici': {'tiempo': '2 min', 'icono': '🚲', 'llegada': '1:07 p. m.', 'dist': '400 m'},
  };

  @override
  Widget build(BuildContext context) {
    final info = opciones[modo]!;

    return Scaffold(
      body: Stack(
        children: [
          // Mapa de fondo simulado - Dark map
          Positioned.fill(
            child: ColorFiltered(
              colorFilter: const ColorFilter.mode(AppColors.slate950, BlendMode.saturation),
              child: Image.network(
                'https://images.unsplash.com/photo-1524661135-423995f22d0b?q=80&w=1000',
                fit: BoxFit.cover,
                color: AppColors.slate950.withValues(alpha: 0.5),
                colorBlendMode: BlendMode.darken,
              ),
            ),
          ),
          
          // Pines visuales
          Positioned.fill(
            child: Stack(
              children: [
                Positioned(
                  top: MediaQuery.of(context).size.height * 0.4,
                  left: MediaQuery.of(context).size.width * 0.7,
                  child: Column(
                    children: [
                      GlassContainer(
                        opacity: 0.8,
                        color: AppColors.primaryRed.withValues(alpha: 0.2),
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        borderRadius: 8,
                        border: Border.all(color: AppColors.primaryRed),
                        child: const Text(
                          'PABELLÓN C',
                          style: TextStyle(color: AppColors.primaryRed, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.0),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text('📍', style: TextStyle(fontSize: 32)),
                    ],
                  ),
                ),
                Positioned(
                  top: MediaQuery.of(context).size.height * 0.6,
                  left: MediaQuery.of(context).size.width * 0.4,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: AppColors.primaryRed,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.white, width: 3),
                      boxShadow: [BoxShadow(color: AppColors.primaryRed.withValues(alpha: 0.8), blurRadius: 20)],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Botón volver
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back, size: 16),
                label: const Text('VOLVER'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.slate900.withValues(alpha: 0.9),
                  foregroundColor: AppColors.white,
                  textStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.0),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
            ),
          ),

          // Panel Inferior Glass
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.slate900.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(32),
                border: Border.all(color: AppColors.white.withValues(alpha: 0.1)),
                boxShadow: [
                  BoxShadow(color: AppColors.black.withValues(alpha: 0.5), blurRadius: 20, offset: const Offset(0, 10)),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Modos de transporte
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: opciones.keys.map((key) {
                            final isSelected = modo == key;
                            return GestureDetector(
                              onTap: () => setState(() => modo = key),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                margin: const EdgeInsets.symmetric(horizontal: 8),
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                decoration: BoxDecoration(
                                  color: isSelected ? AppColors.primaryRed.withValues(alpha: 0.2) : AppColors.slate800.withValues(alpha: 0.5),
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(color: isSelected ? AppColors.primaryRed : Colors.transparent),
                                ),
                                child: Row(
                                  children: [
                                    Text(opciones[key]!['icono']!, style: const TextStyle(fontSize: 20)),
                                    if (isSelected) ...[
                                      const SizedBox(width: 8),
                                      Text(
                                        opciones[key]!['tiempo']!,
                                        style: const TextStyle(
                                          color: AppColors.primaryRed,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                    ]
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      const Divider(height: 1, color: AppColors.slate800),
                      
                      // Detalles
                      Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              info['tiempo']!,
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.w900,
                                color: AppColors.primaryRed,
                                height: 1.0,
                              ),
                            ),
                            const SizedBox(height: 8),
                            RichText(
                              text: TextSpan(
                                style: const TextStyle(color: AppColors.slate400, fontSize: 14, fontFamily: 'Inter'),
                                children: [
                                  TextSpan(text: 'Llegada: ${info['llegada']}', style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.white)),
                                  const TextSpan(text: '  •  La ruta más rápida'),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Distancia: ${info['dist']!}',
                              style: const TextStyle(color: AppColors.slate500, fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 24),
                            
                            // Botones
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.navigation, size: 16),
                                label: const Text('INICIAR RUTA'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primaryRed,
                                  foregroundColor: AppColors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 1.0),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                  shadowColor: AppColors.primaryRed,
                                  elevation: 10,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
