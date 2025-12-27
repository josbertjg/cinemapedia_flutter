import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/widgets/movies/movie_poster_link.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class MoviesMasonry extends StatefulWidget {
  final List<Movie> movies;
  final Future<List<Movie>> Function()? loadNextPage;

  const MoviesMasonry({super.key, required this.movies, this.loadNextPage});

  @override
  State<MoviesMasonry> createState() => _MovissMasonryState();
}

class _MovissMasonryState extends State<MoviesMasonry> {
  bool isLastPage = false;
  bool isLoading = false;
  final scrollController = ScrollController();

  @override
  void initState() {
    scrollController.addListener(() {
      // Si el scroll esta al final o cerca de unos 200px, aqui llamar el loadNextPage
      if (scrollController.position.pixels + 200 >=
          scrollController.position.maxScrollExtent) {
        loadNextMoviesPage();
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void loadNextMoviesPage() async {
    if (isLoading || isLastPage || widget.loadNextPage == null) return;
    isLoading = true;
    await widget.loadNextPage!();
    isLoading = false;

    if (widget.movies.isEmpty) {
      isLastPage = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: MasonryGridView.count(
            physics: const BouncingScrollPhysics(),
            controller: scrollController,
            crossAxisCount: 3,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            itemCount: widget.movies.length,
            itemBuilder: (context, index) {
              if (index == 1) {
                return Column(
                  children: [
                    const SizedBox(height: 20),
                    MoviePosterLink(movie: widget.movies[index])
                  ],
                );
              }
              return MoviePosterLink(movie: widget.movies[index]);
            }));
  }
}
