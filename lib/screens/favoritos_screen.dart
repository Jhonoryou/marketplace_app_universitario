import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'detalle_screen.dart';

class FavoritosScreen extends StatelessWidget {
  const FavoritosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final textColor = isDark ? AppColors.textLight : AppColors.textDark;
    final subtitleColor = isDark ? AppColors.slate400 : AppColors.slate500;

    final favoritos = [
      {
        "id": 1,
        "nombre": "DONAS 8VO CICLO",
        "rubro": "POSTRES",
        "rating": 4.6,
        "ventas": 22,
        "img": "https://images.unsplash.com/photo-1551024601-bec78aea704b?q=80&w=400"
      },
      {
        "id": 2,
        "nombre": "CHICHA DE LA C",
        "rubro": "BEBIDAS",
        "rating": 4.8,
        "ventas": 38,
        "img": "https://mejorconsalud.as.com/wp-content/uploads/2018/01/5-aportes-del-jugo-limon-nuestra-salud.jpg"
      },
      {
        "id": 3,
        "nombre": "MAKIS DE SISTEMAS",
        "rubro": "INTERNACIONAL",
        "rating": 4.7,
        "ventas": 30,
        "img": "https://images.unsplash.com/photo-1579871494447-9811cf80d66c?q=80&w=400"
      },
    ];

    return Container(
      color: backgroundColor,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          children: [
            Text(
              'FAVORITOS',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w900,
                color: textColor,
                letterSpacing: -1.0,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'TUS PUESTOS PREFERIDOS GUARDADOS',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: subtitleColor,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 32),
            ...favoritos.map((fav) {
              return GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const DetalleScreen()));
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.surfaceDark : AppColors.surfaceWhite,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    border: isDark ? Border.all(color: AppColors.slate700) : null,
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          fav['img'] as String,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              fav['nombre'] as String,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                                color: textColor,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              fav['rubro'] as String,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: subtitleColor,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(Icons.star, color: Colors.amber, size: 16),
                                const SizedBox(width: 4),
                                Text(
                                  fav['rating'].toString(),
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.amber[600],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.favorite, color: AppColors.primaryRed, size: 28),
                        onPressed: () {
                          // TODO: Implement remove from favorites
                        },
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 80), // spacing for bottom nav
          ],
        ),
      ),
    );
  }
}
