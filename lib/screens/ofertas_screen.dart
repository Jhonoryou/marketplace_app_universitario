import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'detalle_screen.dart';

class OfertasScreen extends StatelessWidget {
  const OfertasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final textColor = isDark ? AppColors.textLight : AppColors.textDark;
    final subtitleColor = isDark ? AppColors.slate400 : AppColors.slate500;

    final ofertas = [
      {
        "id": 1,
        "nombre": "PROMO 2X1 MAKIS",
        "vendedor": "MAKIS DE SISTEMAS",
        "precioOld": "S/ 30.00",
        "precioNew": "S/ 15.00",
        "descuento": "-50%",
        "img": "https://images.unsplash.com/photo-1579871494447-9811cf80d66c?q=80&w=400"
      },
      {
        "id": 2,
        "nombre": "COMBO GORDITO",
        "vendedor": "EL GORDITO UTP",
        "precioOld": "S/ 18.00",
        "precioNew": "S/ 14.50",
        "descuento": "-20%",
        "img": "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?q=80&w=400"
      },
      {
        "id": 3,
        "nombre": "CHICHA + EMPANADA",
        "vendedor": "CHICHA DE LA C",
        "precioOld": "S/ 8.00",
        "precioNew": "S/ 5.00",
        "descuento": "-37%",
        "img": "https://mejorconsalud.as.com/wp-content/uploads/2018/01/5-aportes-del-jugo-limon-nuestra-salud.jpg"
      },
    ];

    return Container(
      color: backgroundColor,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          children: [
            Text(
              'OFERTAS',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w900,
                color: textColor,
                letterSpacing: -1.0,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'NO DEJES PASAR ESTOS DESCUENTOS',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: subtitleColor,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 32),
            ...ofertas.map((oferta) {
              return GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const DetalleScreen()));
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                            child: Image.network(
                              oferta['img'] as String,
                              height: 160,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: 16,
                            right: 16,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppColors.primaryRed,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                oferta['descuento'] as String,
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    oferta['nombre'] as String,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w900,
                                      color: textColor,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    oferta['vendedor'] as String,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                      color: subtitleColor,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  oferta['precioOld'] as String,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: subtitleColor,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                                Text(
                                  oferta['precioNew'] as String,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w900,
                                    color: AppColors.successGreen,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 80), // bottom nav spacing
          ],
        ),
      ),
    );
  }
}
