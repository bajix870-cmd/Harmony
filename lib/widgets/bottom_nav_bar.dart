import 'package:material_ui/material_ui.dart';

import '../theme/colors.dart';

class HarmonyBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const HarmonyBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const List<IconData> _icons = [
    Icons.library_music_rounded,
    Icons.favorite_rounded,
    Icons.home_rounded,
    Icons.search_rounded,
    Icons.person_rounded,
  ];

  static const List<String> _labels = [
    'Library',
    'Favourite',
    'Home',
    'Search',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 12, bottom: 8),
      decoration: BoxDecoration(
        color: HarmonyColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
        border: Border(
          top: BorderSide(color: HarmonyColors.divider.withValues(alpha: 0.7)),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(5, (index) {
            final isSelected = currentIndex == index;
            final isHome = index == 2;

            // Center Home Button
            if (isHome) {
              return GestureDetector(
                onTap: () => onTap(index),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      width: isSelected ? 58 : 52,
                      height: isSelected ? 58 : 52,
                      decoration: BoxDecoration(
                        gradient: HarmonyColors.mainGradient,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: HarmonyColors.primary.withValues(
                              alpha: isSelected ? 0.45 : 0.2,
                            ),
                            blurRadius: isSelected ? 18 : 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(_icons[index], color: Colors.white, size: 27),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      _labels[index],
                      style: TextStyle(
                        color: isSelected
                            ? HarmonyColors.accent
                            : HarmonyColors.muted,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              );
            }

            // Other Navigation Buttons
            return GestureDetector(
              onTap: () => onTap(index),
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                width: 62,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? HarmonyColors.primary.withValues(alpha: 0.15)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        _icons[index],
                        color: isSelected
                            ? HarmonyColors.primary
                            : HarmonyColors.muted,
                        size: 23,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _labels[index],
                      style: TextStyle(
                        color: isSelected
                            ? HarmonyColors.primary
                            : HarmonyColors.muted,
                        fontSize: 10,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
