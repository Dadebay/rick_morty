import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tz/presentation/controllers/character_controller.dart';
import 'package:tz/presentation/widgets/cyber_character_card.dart';

class CharactersPage extends StatelessWidget {
  const CharactersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CharacterController>();
    final scrollController = ScrollController();

    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200) {
        controller.fetchCharacters();
      }
    });

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          'Rick and Morty',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
            fontSize: 14,
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white
                : Colors.black87,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: ClipRRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(color: Colors.transparent),
          ),
        ),
      ),
      body: Obx(() {
        if (controller.characters.isEmpty && controller.isLoading.value) {
          return const Center(
              child: CircularProgressIndicator(color: Color(0xFF97ce4c)));
        }

        return RefreshIndicator(
          color: const Color(0xFF97ce4c),
          onRefresh: controller.refreshCharacters,
          child: ListView.builder(
            controller: scrollController,
            itemCount: controller.characters.length +
                (controller.hasNext.value ? 1 : 0),
            padding:
                const EdgeInsets.only(top: kToolbarHeight + 40, bottom: 100),
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              if (index < controller.characters.length) {
                return TweenAnimationBuilder<double>(
                  duration: Duration(milliseconds: 500 + (index % 5 * 100)),
                  tween: Tween(begin: 0.0, end: 1.0),
                  builder: (context, value, child) {
                    return Opacity(
                      opacity: value,
                      child: Transform.scale(
                        scale: 0.8 + (0.2 * value),
                        child: child,
                      ),
                    );
                  },
                  child: CyberCharacterCard(
                      character: controller.characters[index]),
                );
              } else {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24.0),
                    child: CircularProgressIndicator(color: Color(0xFF97ce4c)),
                  ),
                );
              }
            },
          ),
        );
      }),
    );
  }
}
