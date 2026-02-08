import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tz/data/models/character.dart';
import 'package:tz/presentation/controllers/character_controller.dart';
import 'package:tz/presentation/pages/character_detail_page.dart';

class CyberCharacterCard extends StatelessWidget {
  final Character character;

  const CyberCharacterCard({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    final favoriteController = Get.find<FavoriteController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: GestureDetector(
        onTap: () => Get.to(
          () => CharacterDetailPage(character: character),
          transition: Transition.circularReveal,
          duration: const Duration(milliseconds: 600),
        ),
        child: Stack(
          children: [
            // Premium Outer Shadow for Light Mode
            if (!isDark)
              Positioned.fill(
                child: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                      BoxShadow(
                        color:
                            _getStatusColor(character.status).withOpacity(0.05),
                        blurRadius: 15,
                        spreadRadius: -2,
                      ),
                    ],
                  ),
                ),
              ),
            // Outer Glow for Dark Mode
            if (isDark)
              Positioned.fill(
                child: Container(
                  margin: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(
                        color:
                            _getStatusColor(character.status).withOpacity(0.15),
                        blurRadius: 20,
                        spreadRadius: -5,
                      ),
                    ],
                  ),
                ),
              ),
            // Glassmorphic Body
            ClipRRect(
              borderRadius: BorderRadius.circular(32),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: Container(
                  height: 160,
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withOpacity(0.05)
                        : Colors.white.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(
                      color: isDark
                          ? Colors.white.withOpacity(0.1)
                          : Colors.white.withOpacity(0.8),
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    children: [
                      // Image Section with Portal Border
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Hero(
                          tag: 'char_img_${character.id}',
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: _getStatusColor(character.status)
                                    .withOpacity(0.5),
                                width: 3,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: _getStatusColor(character.status)
                                      .withOpacity(0.2),
                                  blurRadius: 12,
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: CachedNetworkImage(
                                imageUrl: character.image,
                                width: 110,
                                height: 110,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Container(
                                  width: 110,
                                  height: 110,
                                  color:
                                      isDark ? Colors.white10 : Colors.black12,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Info Section
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 20, horizontal: 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                character.name,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -0.8,
                                  color: isDark
                                      ? Colors.white
                                      : Colors.black.withOpacity(0.85),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 8),
                              _buildStatusBadge(character.status, isDark),
                              const SizedBox(height: 14),
                              Row(
                                children: [
                                  Icon(Icons.radar_rounded,
                                      size: 14,
                                      color: _getStatusColor(character.status)
                                          .withOpacity(0.8)),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      character.species.toUpperCase(),
                                      style: TextStyle(
                                        fontSize: 10,
                                        letterSpacing: 1,
                                        color: isDark
                                            ? Colors.white54
                                            : Colors.black54,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Favorite Button floating
                      Padding(
                        padding: const EdgeInsets.only(right: 16),
                        child: Obx(() {
                          final isFav =
                              favoriteController.isFavorite(character.id);
                          return GestureDetector(
                            onTap: () =>
                                favoriteController.toggleFavorite(character),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isFav
                                    ? _getPortalGreen()
                                        .withOpacity(isDark ? 0.2 : 1.0)
                                    : (isDark
                                        ? Colors.white.withOpacity(0.05)
                                        : Colors.black.withOpacity(0.05)),
                                border: Border.all(
                                  color: isFav
                                      ? _getPortalGreen()
                                      : (isDark
                                          ? Colors.white24
                                          : Colors.black12),
                                  width: 1.5,
                                ),
                                boxShadow: isFav && !isDark
                                    ? [
                                        BoxShadow(
                                          color: _getPortalGreen()
                                              .withOpacity(0.4),
                                          blurRadius: 10,
                                          offset: const Offset(0, 4),
                                        )
                                      ]
                                    : null,
                              ),
                              child: Icon(
                                isFav
                                    ? Icons.star_rounded
                                    : Icons.star_outline_rounded,
                                color: isFav
                                    ? (isDark
                                        ? _getPortalGreen()
                                        : Colors.white)
                                    : (isDark
                                        ? Colors.white38
                                        : Colors.black38),
                                size: 22,
                              ),
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status, bool isDark) {
    Color color = _getStatusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(isDark ? 0.1 : 0.15),
        borderRadius: BorderRadius.circular(10),
        border:
            Border.all(color: color.withOpacity(isDark ? 0.3 : 0.5), width: 1),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          color: color.withOpacity(0.9),
          fontSize: 9,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'alive':
        return const Color(0xFF97ce4c);
      case 'dead':
        return const Color(0xFFFF4848);
      default:
        return const Color(0xFFFFB800);
    }
  }

  Color _getPortalGreen() => const Color(0xFF97ce4c);
}
