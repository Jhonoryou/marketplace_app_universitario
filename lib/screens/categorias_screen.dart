import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CategoriasScreen extends StatelessWidget {
  const CategoriasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final textColor = isDark ? AppColors.textLight : AppColors.textDark;
    final subtitleColor = isDark ? AppColors.slate400 : AppColors.slate500;

    final List<Map<String, dynamic>> listaCategorias = [
      {
        "id": 1,
        "titulo": "SNACKS",
        "img": "https://pharmax.com.pe/cdn/shop/collections/belgian_600x600_crop_center.png?v=1620674521",
        "color": isDark ? AppColors.slate800 : AppColors.catSnacks,
      },
      {
        "id": 2,
        "titulo": "ALMUERZOS",
        "img": "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&q=80&w=400",
        "color": isDark ? AppColors.slate800 : AppColors.catAlmuerzos,
      },
      {
        "id": 3,
        "titulo": "POSTRES",
        "img": "https://images.unsplash.com/photo-1551024601-bec78aea704b?auto=format&fit=crop&q=80&w=400",
        "color": isDark ? AppColors.slate800 : AppColors.catPostres,
      },
      {
        "id": 4,
        "titulo": "BEBIDAS",
        "img": "https://mejorconsalud.as.com/wp-content/uploads/2018/01/5-aportes-del-jugo-limon-nuestra-salud.jpg",
        "color": isDark ? AppColors.slate800 : AppColors.catBebidas,
      },
      {
        "id": 5,
        "titulo": "IMPRESIONES",
        "img": "https://images.unsplash.com/photo-1562240020-ce31ccb0fa7d?q=80&w=400",
        "color": isDark ? AppColors.slate800 : AppColors.catSnacks,
      },
      {
        "id": 6,
        "titulo": "ÚTILES",
        "img": "https://images.unsplash.com/photo-1503694978374-8a2fa686963a?q=80&w=400",
        "color": isDark ? AppColors.slate800 : AppColors.catAlmuerzos,
      },
      {
        "id": 7,
        "titulo": "TECNOLOGÍA",
        "img": "https://images.unsplash.com/photo-1498049794561-7780e7231661?q=80&w=400",
        "color": isDark ? AppColors.slate800 : AppColors.catPostres,
      },
      {
        "id": 8,
        "titulo": "PAPELERÍA",
        "img": "https://images.unsplash.com/photo-1583508915901-b5f84c1dcde1?q=80&w=400",
        "color": isDark ? AppColors.slate800 : AppColors.catBebidas,
      },
    ];

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        children: [
          Text(
            'EXPLORAR',
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w900,
              color: textColor,
              letterSpacing: -1.0,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '¿QUÉ ESTÁS BUSCANDO HOY?',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: subtitleColor,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 32),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.85,
            ),
            itemCount: listaCategorias.length,
            itemBuilder: (context, index) {
              final cat = listaCategorias[index];
              final color = cat['color'] as Color;
              return Container(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(32),
                  border: isDark ? Border.all(color: AppColors.slate700) : null,
                ),
                child: Column(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Image.network(
                            cat['img'] as String,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(color: AppColors.slate400),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Center(
                        child: Text(
                          cat['titulo'] as String,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                            color: textColor,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
