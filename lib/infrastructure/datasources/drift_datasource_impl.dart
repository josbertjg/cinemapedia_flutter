import 'package:cinemapedia/config/database/database.dart';
import 'package:cinemapedia/domain/datasources/local_storage_datasource.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:drift/drift.dart';

class DriftDatasourceImpl extends LocalStorageDatasource {
  final AppDatabase database;

  DriftDatasourceImpl([AppDatabase? databaseToUse])
      : database = databaseToUse ?? db;

  @override
  Future<bool> isFavoriteMovie(int movieId) async {
    // Contruir el query
    final query = database.select(database.favoriteMovies)
      ..where((table) => table.movieId.equals(movieId));
    // Ejecutar el query
    final favoriteMovie = await query.getSingleOrNull();
    // Retornar el resultado
    return favoriteMovie != null;
  }

  @override
  Future<List<Movie>> loadFavoriteMovies(
      {int limit = 10, int offset = 0}) async {
    // Query
    final query = database.select(database.favoriteMovies)
      ..limit(limit, offset: offset);
    // Ejecutar el query
    final favoriteMovieRows = await query.get();

    // Formatear data
    final List<Movie> movies = favoriteMovieRows
        .map((movie) => Movie(
            adult: false,
            backdropPath: movie.backdropPath,
            genreIds: [],
            id: movie.movieId,
            originalLanguage: "",
            originalTitle: movie.originalTitle,
            overview: "",
            popularity: 0,
            posterPath: movie.posterPath,
            releaseDate: DateTime.now(),
            title: movie.title,
            video: false,
            voteAverage: movie.voteAverage,
            voteCount: 0))
        .toList();

    return movies;
  }

  @override
  Future<bool> toggleFavoriteMovie(Movie movie) async {
    final isFavorite = await isFavoriteMovie(movie.id);
    if (isFavorite) {
      final deleteQuery = database.delete(database.favoriteMovies)
        ..where((table) => table.movieId.equals(movie.id));
      await deleteQuery.go();
      return false; // Ya no es favorito
    }

    await database.into(database.favoriteMovies).insert(
        FavoriteMoviesCompanion.insert(
            movieId: movie.id,
            backdropPath: movie.backdropPath,
            originalTitle: movie.originalTitle,
            posterPath: movie.posterPath,
            title: movie.title,
            voteAverage: Value(movie.voteAverage)));
    return true; // Ahora es favorito
  }
}
