import 'package:material_ui/material_ui.dart';

import '../theme/colors.dart';

class SongModel {
  final String title;
  final String artist;
  final String duration;
  final LinearGradient gradient;

  const SongModel({
    required this.title,
    required this.artist,
    required this.duration,
    required this.gradient,
  });
}

// Sample Songs
final List<SongModel> sampleSongs = [
  SongModel(
    title: 'Perfect',
    artist: 'Ed Sheeran',
    duration: '4:23',
    gradient: HarmonyColors.coverGradients[0],
  ),
  SongModel(
    title: 'Until I Found You',
    artist: 'Stephen Sanchez',
    duration: '2:57',
    gradient: HarmonyColors.coverGradients[1],
  ),
  SongModel(
    title: 'Another Love',
    artist: 'Tom Odell',
    duration: '4:04',
    gradient: HarmonyColors.coverGradients[2],
  ),
  SongModel(
    title: 'Night Changes',
    artist: 'One Direction',
    duration: '3:46',
    gradient: HarmonyColors.coverGradients[3],
  ),
  SongModel(
    title: 'The Night We Met',
    artist: 'Lord Huron',
    duration: '3:28',
    gradient: HarmonyColors.coverGradients[4],
  ),
];
