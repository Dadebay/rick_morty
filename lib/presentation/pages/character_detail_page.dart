import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tz/data/models/character.dart';
import 'package:tz/presentation/controllers/character_controller.dart';

class CharacterDetailPage extends StatelessWidget {
  final Character character;

  const CharacterDetailPage({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    final favoriteController = Get.find<FavoriteController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          // Background Glow
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    _getStatusColor(character.status)
                        .withOpacity(isDark ? 0.15 : 0.05),
                    isDark ? Colors.black : const Color(0xFFF1F4F9),
                  ],
                ),
              ),
            ),
          ),
          // Main Content
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              _buildSliverAppBar(context, favoriteController, isDark),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(isDark),
                      const SizedBox(height: 32),
                      _buildDivider(isDark),
                      const SizedBox(height: 32),
                      _buildSectionLabel('BIOLOGICAL DATA'),
                      const SizedBox(height: 16),
                      _buildInfoGrid(isDark),
                      const SizedBox(height: 32),
                      _buildSectionLabel('TRAJECTORY'),
                      const SizedBox(height: 16),
                      _buildCyberLocationCard('ORIGIN', character.origin.name,
                          Icons.auto_awesome_rounded, isDark),
                      const SizedBox(height: 16),
                      _buildCyberLocationCard(
                          'LAST KNOWN LOCATION',
                          character.location.name,
                          Icons.gps_fixed_rounded,
                          isDark),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context,
      FavoriteController favoriteController, bool isDark) {
    return SliverAppBar(
      expandedHeight: 450,
      pinned: true,
      stretch: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ClipOval(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              color: isDark ? Colors.white10 : Colors.black.withOpacity(0.05),
              child: IconButton(
                icon: Icon(Icons.chevron_left_rounded,
                    color: isDark ? Colors.white : Colors.black87, size: 28),
                onPressed: () => Get.back(),
              ),
            ),
          ),
        ),
      ),
      actions: [
        Obx(() => Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipOval(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    color: isDark
                        ? Colors.white10
                        : Colors.black.withOpacity(0.05),
                    child: IconButton(
                      icon: Icon(
                        favoriteController.isFavorite(character.id)
                            ? Icons.star_rounded
                            : Icons.star_border_rounded,
                        color: const Color(0xFF97ce4c),
                        size: 26,
                      ),
                      onPressed: () =>
                          favoriteController.toggleFavorite(character),
                    ),
                  ),
                ),
              ),
            )),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: 'char_img_${character.id}',
              child: CachedNetworkImage(
                imageUrl: character.image,
                fit: BoxFit.cover,
                placeholder: (context, url) =>
                    Container(color: isDark ? Colors.white10 : Colors.black12),
              ),
            ),
            // Depth Shadow
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    isDark
                        ? Colors.black
                        : const Color(0xFFF1F4F9).withOpacity(0.8),
                    Colors.transparent,
                    isDark ? Colors.black26 : Colors.transparent,
                  ],
                  stops: const [0, 0.4, 1],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool isDark) {
    // Format created date (2017-11-04T18:48:46.250Z -> 2017-11-04)
    String formattedDate = '';
    try {
      if (character.created.isNotEmpty) {
        formattedDate = character.created.substring(0, 10);
      }
    } catch (_) {}

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _getStatusColor(character.status)
                    .withOpacity(isDark ? 0.2 : 0.15),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                    color: _getStatusColor(character.status).withOpacity(0.5)),
              ),
              child: Text(
                character.status.toUpperCase(),
                style: TextStyle(
                  color: _getStatusColor(character.status),
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                ),
              ),
            ),
            if (formattedDate.isNotEmpty)
              Text(
                'ENTRY: $formattedDate',
                style: TextStyle(
                  color: isDark ? Colors.white38 : Colors.black38,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          character.name.toUpperCase(),
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.w900,
            letterSpacing: -1.5,
            color: isDark ? Colors.white : Colors.black.withOpacity(0.8),
            height: 1,
          ),
        ),
      ],
    );
  }

  Widget _buildDivider(bool isDark) {
    return Container(
      height: 1,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF97ce4c).withOpacity(0.5),
            Colors.transparent,
          ],
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w900,
        color: const Color(0xFF97ce4c).withOpacity(0.7),
        letterSpacing: 3,
      ),
    );
  }

  Widget _buildInfoGrid(bool isDark) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildCyberInfoCard('SPECIES', character.species, isDark),
        _buildCyberInfoCard('GENDER', character.gender, isDark),
        _buildCyberInfoCard(
            'EPISODES', character.episode.length.toString(), isDark),
        _buildCyberInfoCard(
            'TYPE', character.type.isEmpty ? 'N/A' : character.type, isDark),
      ],
    );
  }

  Widget _buildCyberInfoCard(String label, String value, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.03) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.05)
              : Colors.black.withOpacity(0.03),
        ),
        boxShadow: !isDark
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                )
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: isDark ? Colors.white38 : Colors.black38,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: isDark ? Colors.white : Colors.black.withOpacity(0.8),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildCyberLocationCard(
      String label, String value, IconData icon, bool isDark) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withOpacity(0.03)
                : Colors.white.withOpacity(0.8),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isDark ? Colors.white12 : Colors.white,
            ),
            boxShadow: !isDark
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    )
                  ]
                : null,
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF97ce4c).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: const Color(0xFF97ce4c), size: 24),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 10,
                        color: isDark ? Colors.white38 : Colors.black38,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      value,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: isDark
                            ? Colors.white
                            : Colors.black.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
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
}
