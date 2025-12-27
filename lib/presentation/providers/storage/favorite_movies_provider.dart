import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/repositories/local_storage_repository.dart';
import 'package:cinemapedia/presentation/providers/storage/local_storage_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final favoriteMoviesProvider =
    StateNotifierProvider<StorageMoviesNotifier, Map<int, Movie>>((ref) =>
        StorageMoviesNotifier(
            localStorageRepository: ref.watch(localStorageRepositoryProvider)));

class StorageMoviesNotifier extends StateNotifier<Map<int, Movie>> {
  int page = 0;
  final LocalStorageRepository localStorageRepository;
  StorageMoviesNotifier({required this.localStorageRepository}) : super({});

  Future<List<Movie>> loadNextPage() async {
    final movies = await localStorageRepository.loadFavoriteMovies(
        limit: 20, offset: page * 20);

    page++;

    final tempMovies = <int, Movie>{};

    for (final movie in movies) {
      tempMovies[movie.id] = movie;
    }

    state = {...state, ...tempMovies};

    return movies;
  }

  Future<void> toggleFavoriteMovie(Movie movie) async {
    // Usamos el valor retornado por toggleFavoriteMovie para evitar race conditions
    final isNowFavorite =
        await localStorageRepository.toggleFavoriteMovie(movie);

    if (isNowFavorite) {
      // La película fue agregada a favoritos
      state = {...state, movie.id: movie};
    } else {
      // La película fue eliminada de favoritos
      state.remove(movie.id);
      state = {...state};
    }
  }
}
