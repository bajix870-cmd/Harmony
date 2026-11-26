import 'package:material_ui/material_ui.dart';

import '../models/song_model.dart';
import '../theme/colors.dart';
import '../widgets/song_card.dart';

class HomeScreen extends StatelessWidget {
  final Set<String> favoriteSongTitles;
  final ValueChanged<SongModel> onFavoriteTap;

  const HomeScreen({
    super.key,
    required this.favoriteSongTitles,
    required this.onFavoriteTap, 
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HarmonyColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 20),
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Good evening,',
                          style: TextStyle(
                            color: HarmonyColors.muted,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'Music Lover 🎵',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: HarmonyColors.surface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.notifications_none_rounded,
                      color: Colors.white,
                      size: 25,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // Main Banner
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 175,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: HarmonyColors.mainGradient,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Stack(
                  children: [
                    const Positioned(
                      right: -5,
                      bottom: -20,
                      child: Icon(
                        Icons.headphones_rounded,
                        size: 140,
                        color: Colors.white24,
                      ),
                    ),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'DISCOVER YOUR SOUND',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          'Find Your\nHarmony',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 27,
                            height: 1.2,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 13,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Explore Music  →',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Recommended Songs
            _buildSectionTitle(title: 'Recommended for You', action: 'See all'),

            const SizedBox(height: 18),

            SizedBox(
              height: 235,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: sampleSongs.length,
                itemBuilder: (context, index) {
                  final song = sampleSongs[index];

                  return SongCard(
                    song: song,
                    isFavorite: favoriteSongTitles.contains(song.title),
                    onFavoriteTap: () => onFavoriteTap(song),
                  );
                },
              ),
            ),

            const SizedBox(height: 28),

            // Recently Added
            _buildSectionTitle(title: 'Recently Added', action: 'See all'),

            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: sampleSongs.reversed.map((song) {
                  return _buildSongTile(
                    song,
                    favoriteSongTitles.contains(song.title),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Section Header
  Widget _buildSectionTitle({required String title, required String action}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(
            action,
            style: const TextStyle(
              color: HarmonyColors.accent,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // Small Song Tile
  Widget _buildSongTile(SongModel song, bool isFavorite) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: HarmonyColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              gradient: song.gradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.music_note_rounded,
              color: Colors.white,
              size: 27,
            ),
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  song.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  song.artist,
                  style: const TextStyle(
                    color: HarmonyColors.muted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          Text(
            song.duration,
            style: const TextStyle(color: HarmonyColors.muted, fontSize: 11),
          ),

          const SizedBox(width: 10),

          Icon(
            isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            color: isFavorite ? HarmonyColors.accent : HarmonyColors.muted,
            size: 20,
          ),
        ],
      ),
    );
  }
}
