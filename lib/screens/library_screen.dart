import 'package:material_ui/material_ui.dart';

import '../models/song_model.dart';
import '../theme/colors.dart';

class LibraryScreen extends StatelessWidget {
  final Set<String> favoriteSongTitles;
  final ValueChanged<SongModel> onFavoriteTap;

  const LibraryScreen({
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
          padding: const EdgeInsets.all(22),
          children: [
            // Header
            const Text(
              'Your Library',
              style: TextStyle(
                color: Colors.white,
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              '${sampleSongs.length} Songs in your collection',
              style: const TextStyle(color: HarmonyColors.muted, fontSize: 13),
            ),

            const SizedBox(height: 28),

            // Categories
            const Text(
              'Categories',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                _buildCategory('All Songs', Icons.music_note_rounded),
                const SizedBox(width: 10),
                _buildCategory('Albums', Icons.album_rounded),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                _buildCategory('Artists', Icons.person_rounded),
                const SizedBox(width: 10),
                _buildCategory('Playlists', Icons.queue_music_rounded),
              ],
            ),

            const SizedBox(height: 30),

            // Songs Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'All Songs',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  '${sampleSongs.length} Tracks',
                  style: const TextStyle(
                    color: HarmonyColors.accent,
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // Songs List
            ...sampleSongs.map((song) {
              final isFavorite = favoriteSongTitles.contains(song.title);

              return _buildSongTile(song, isFavorite);
            }),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  // Category Card
  Widget _buildCategory(String title, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 17),
        decoration: BoxDecoration(
          color: HarmonyColors.surface,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Icon(icon, color: HarmonyColors.accent, size: 22),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Song Item
  Widget _buildSongTile(SongModel song, bool isFavorite) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: HarmonyColors.surface,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Row(
        children: [
          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              gradient: song.gradient,
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.music_note_rounded,
              color: Colors.white,
              size: 28,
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
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  song.artist,
                  style: const TextStyle(
                    color: HarmonyColors.muted,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  song.duration,
                  style: const TextStyle(
                    color: HarmonyColors.muted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () => onFavoriteTap(song),
            icon: Icon(
              isFavorite
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              color: isFavorite ? HarmonyColors.accent : HarmonyColors.muted,
            ),
          ),
        ],
      ),
    );
  }
}
