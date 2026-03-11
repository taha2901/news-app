// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:news_app/core/views/widgets/article_widget_item.dart';
// import 'package:news_app/features/favorites/cubit/favorites_cubit.dart';

// class FavoritesPage extends StatelessWidget {
//   const FavoritesPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final favoritesCubit = BlocProvider.of<FavoritesCubit>(context);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Favorites'),
//       ),
//       body: BlocBuilder<FavoritesCubit, FavoritesState>(
//         bloc: favoritesCubit,
//         buildWhen: (previous, current) =>
//             current is FavoritesLoading ||
//             current is FavoritesLoaded ||
//             current is FavoritesError,
//         builder: (context, state) {
//           if (state is FavoritesLoading) {
//             return const Center(
//               child: CircularProgressIndicator.adaptive(),
//             );
//           } else if (state is FavoritesLoaded) {
//             final articles = state.articles;

//             if (articles.isEmpty) {
//               return const Center(
//                 child: Text('No favorites yet!'),
//               );
//             }

//             return Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: ListView.separated(
//                 itemCount: articles.length,
//                 separatorBuilder: (context, index) => const Padding(
//                   padding: EdgeInsets.symmetric(vertical: 8.0),
//                   child: Divider(),
//                 ),
//                 itemBuilder: (_, index) {
//                   final article = articles[index];

//                   return ArticleWidgetItem(
//                     article: article,
//                     isSmaller: true,
//                     isFavorite: true,
//                   );
//                 },
//               ),
//             );
//           } else if (state is FavoritesError) {
//             return Center(
//               child: Text(state.message),
//             );
//           } else {
//             return const SizedBox();
//           }
//         },
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/views/widgets/article_widget_item.dart';
import 'package:news_app/features/favorites/cubit/favorites_cubit.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritesCubit = BlocProvider.of<FavoritesCubit>(context);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'Favorites',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        bloc: favoritesCubit,
        buildWhen: (previous, current) =>
            current is FavoritesLoading ||
            current is FavoritesLoaded ||
            current is FavoritesError,
        builder: (context, state) {
          if (state is FavoritesLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (state is FavoritesLoaded) {
            final articles = state.articles;
            if (articles.isEmpty) {
              return _EmptyFavorites();
            }
            return RefreshIndicator(
              onRefresh: () async {
                // Add refresh logic here if needed
              },
              child: ListView.separated(
                padding: const EdgeInsets.all(16.0),
                itemCount: articles.length,
                separatorBuilder: (context, index) => const SizedBox(height: 16),
                itemBuilder: (_, index) {
                  final article = articles[index];
                  return ArticleWidgetItem(
                    article: article,
                    isSmaller: true,
                    isFavorite: true,
                  );
                },
              ),
            );
          } else if (state is FavoritesError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline_rounded,
                    size: 80,
                    color: Colors.grey[300],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Something went wrong',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    state.message,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            );
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }
}

class _EmptyFavorites extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.favorite_border_rounded,
              size: 80,
              color: Colors.red.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No favorites yet!',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48),
            child: Text(
              'Start saving articles by tapping the heart icon',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}