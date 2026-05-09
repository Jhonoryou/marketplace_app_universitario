import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'dashboard_screen.dart';
import 'categorias_screen.dart';
import 'populares_screen.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      initialIndex: 1, // MAPA by default, as per image 2
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.primaryRed,
          elevation: 0,
          toolbarHeight: 0, // hide standard toolbar
          bottom: const TabBar(
            indicatorColor: AppColors.white,
            indicatorWeight: 3,
            labelColor: AppColors.white,
            unselectedLabelColor: AppColors.lightRed,
            labelStyle: TextStyle(fontWeight: FontWeight.w900, fontSize: 11, letterSpacing: 1.5),
            tabs: [
              Tab(text: 'CATEGORÍAS'),
              Tab(text: 'MAPA'),
              Tab(text: 'POPULARES'),
            ],
          ),
        ),
        body: Container(
          color: AppColors.primaryRed,
          child: const TabBarView(
            children: [
              CategoriasScreen(),
              DashboardScreen(), // MAPA tab
              PopularesScreen(),
            ],
          ),
        ),
      ),
    );
  }
}
