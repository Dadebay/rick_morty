import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tz/presentation/controllers/character_controller.dart';
import 'package:tz/presentation/widgets/cyber_character_card.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FavoriteController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          'FAVORITE SPECIMENS',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
            fontSize: 14,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          PopupMenuButton<String>(
            icon: Icon(Icons.tune_rounded, color: isDark ? Colors.white70 : Colors.black54),
            onSelected: (value) {
              if (value == 'name') {
                controller.favorites.sort((a, b) => a.name.compareTo(b.name));
              } else if (value == 'status') {
                controller.favorites.sort((a, b) => a.status.compareTo(b.status));
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'name', child: Text('Sort by Name')),
              const PopupMenuItem(value: 'status', child: Text('Sort by Status')),
            ],
          ),
        ],
      ),
      body: Obx(() {
        if (controller.favorites.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFF97ce4c).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.auto_fix_high_rounded, size: 64, color: Color(0xFF97ce4c)),
                ),
                const SizedBox(height: 24),
                Text(
                  'NO SPECIMENS FOUND',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                    color: isDark ? Colors.white38 : Colors.black38,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: controller.favorites.length,
          padding: const EdgeInsets.only(top: kToolbarHeight + 40, bottom: 100),
          physics: const BouncingScrollPhysics(),
          itemBuilder: (context, index) {
            return TweenAnimationBuilder<double>(
              duration: const Duration(milliseconds: 500),
              tween: Tween(begin: 0.0, end: 1.0),
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.scale(
                    scale: 0.9 + (0.1 * value),
                    child: child,
                  ),
                );
              },
              child: CyberCharacterCard(character: controller.favorites[index]),
            );
          },
        );
      }),
    );
  }
}

