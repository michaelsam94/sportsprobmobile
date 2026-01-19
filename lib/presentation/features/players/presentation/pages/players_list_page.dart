import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/players_provider.dart';
import '../widgets/player_card.dart';

/// Players list page
class PlayersListPage extends ConsumerWidget {
  const PlayersListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playersAsync = ref.watch(playersProvider());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Players'),
      ),
      body: playersAsync.when(
        data: (players) {
          if (players.isEmpty) {
            return const Center(
              child: Text('No players found'),
            );
          }

          return ListView.builder(
            itemCount: players.length,
            itemBuilder: (context, index) {
              return PlayerCard(player: players[index]);
            },
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stackTrace) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Error: $error'),
              ElevatedButton(
                onPressed: () => ref.invalidate(playersProvider()),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

