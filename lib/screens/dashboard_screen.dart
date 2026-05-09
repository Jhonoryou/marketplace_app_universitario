import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/negocio_card.dart';
import 'detalle_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final textColor = isDark ? AppColors.textLight : AppColors.textDark;

    final negocios = [
      {
        "id": 1,
        "nombre": "BURGER UTP",
        "descripcion": "Hamburguesas, Salchipapas y más.",
        "estrellas": 4.8,
        "distancia": "250m",
        "porciones": 15,
        "img": "https://images.unsplash.com/photo-1568901346375-23c9450c58cd?q=80&w=500",
      },
      {
        "id": 2,
        "nombre": "SABOR CRIOLLO",
        "descripcion": "Menú económico y tradicional.",
        "estrellas": 4.5,
        "distancia": "800m",
        "porciones": 8,
        "img": "https://images.unsplash.com/photo-1594212699903-ec8a3eca50f5?q=80&w=500",
      },
    ];

    return Column(
      children: [
        // Red header area with Search bar
        Container(
          color: AppColors.primaryRed,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Container(
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.surfaceWhite,
              borderRadius: BorderRadius.circular(24),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Icon(Icons.search, color: Color(0xFF64748B)), // Slate 500
                const SizedBox(width: 8),
                Text(
                  '¿Qué se te antoja hoy?',
                  style: TextStyle(
                    color: AppColors.slate500,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        // Main content area with rounded top corners
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Text(
                  'PUESTOS ACTIVOS CERCA DE TI',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: textColor,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 16),
                ...negocios.map((n) => Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: NegocioCard(
                    nombre: n['nombre'] as String,
                    descripcion: n['descripcion'] as String,
                    distancia: n['distancia'] as String,
                    estrellas: n['estrellas'] as double,
                    porciones: n['porciones'] as int,
                    imagenUrl: n['img'] as String,
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const DetalleScreen()));
                    },
                  ),
                )),
                const SizedBox(height: 80), // Space for bottom nav
              ],
            ),
          ),
        ),
      ],
    );
  }
}
