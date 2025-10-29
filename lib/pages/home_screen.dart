import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:movie/utils/constants.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  String apikey = dotenv.env['OMDB_API_KEY'] ?? 'NO_API_KEY';

  List<Movie> _movies = [];
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadRandomMovies();
  }

  void _loadRandomMovies() {
    // 1. Create a list of common search terms
    final List<String> searchTerms = [
      'war',
      'space',
      'spider man',
      'harry potter',
      'batman',
      'superman',
      'king',
      'avengers',
      'time',
      'life',
      'night',
    ];

    final random = Random();
    final randomTerm = searchTerms[random.nextInt(searchTerms.length)];
    getData(randomTerm);
  }

  void getData(String movieName) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _movies = [];
    });
    final url = Uri.https('www.omdbapi.com', '/', {
      'apikey': apikey,
      's': movieName,
    });

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['Response'] == 'True') {
          final List movieList = data['Search'];
          setState(() {
            _movies = movieList.map((e) => Movie.fromJson(e)).toList();
            _isLoading = false;
          });
        } else {
          setState(() {
            _errorMessage = data['Error'];
            _isLoading = false;
          });
        }
      } else {
        setState(() {
          _errorMessage =
              'Failed to load data (Status code: ${response.statusCode})';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'An error occurred: $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          'MOVIEEE',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
        ),
        surfaceTintColor: backgroundColor,
        centerTitle: true,
        backgroundColor: backgroundColor,
        elevation: 0,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              // User Name and Profile
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'What do you want to watch?',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image(
                      image: AssetImage('images/profile.jpg'),
                      height: 35,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10),

              // SearchBar
              Theme(
                data: Theme.of(context).copyWith(
                  textSelectionTheme: TextSelectionThemeData(
                    selectionHandleColor: Colors.red,
                    selectionColor: Colors.orange.withAlpha(50),
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Color(0xff272727),
                  ),
                  child: TextField(
                    controller: _searchController,
                    style: TextStyle(color: Colors.white),
                    cursorColor: Colors.red,
                    decoration: InputDecoration(
                      labelText: 'Search Movie',
                      suffixIcon: IconButton(
                        onPressed: () {
                          final movieName = _searchController.text;
                          if (movieName.isNotEmpty) {
                            getData(movieName);
                          }
                        },
                        icon: Icon(Icons.search, size: 30, color: Colors.red),
                      ),
                      labelStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 10,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 10),
              // Movies
              Expanded(child: _buildMovieDisplay()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMovieDisplay() {
    if (_isLoading) {
      return Center(child: CircularProgressIndicator(color: Colors.white));
    }

    if (_errorMessage != null) {
      return Center(
        child: Text(
          _errorMessage!,
          style: TextStyle(color: Colors.red, fontSize: 16),
          textAlign: TextAlign.center,
        ),
      );
    }

    if (_movies.isEmpty) {
      return Center(
        child: Text(
          'Search for a movie to see results',
          style: TextStyle(color: Colors.white54, fontSize: 16),
        ),
      );
    }

    // If we have data, display it in a ListView
    return GridView.builder(
      itemCount: _movies.length,
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 200,
        childAspectRatio: 0.65,
      ),
      itemBuilder: (context, index) {
        final movie = _movies[index];
        return _movieCard(movie);
      },
    );
  }

  Widget _movieCard(movie) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        clipBehavior: Clip.antiAlias,
        width: 180,

        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withAlpha(50),
              spreadRadius: 0.5,
              blurRadius: 5,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image(
                    image: NetworkImage(movie.poster),
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                    alignment: Alignment.topCenter,
                  ),
                ),
              ),
              SizedBox(height: 2),
              Text(
                movie.title,
                style: TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Movie {
  final String title;
  final String year;
  final String imdbID;
  final String poster;

  Movie({
    required this.title,
    required this.year,
    required this.imdbID,
    required this.poster,
  });

  // Factory constructor to parse JSON
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['Title'] ?? 'N/A',
      year: json['Year'] ?? 'N/A',
      imdbID: json['imdbID'] ?? 'N/A',
      poster: json['Poster'] ?? 'N/A',
    );
  }
}
