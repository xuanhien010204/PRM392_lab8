import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';

/// ApiService class - Service Layer Pattern (Lab 8.4)
/// Handles all API calls and data fetching
class ApiService {
  // Base URL for JSONPlaceholder API
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  // HTTP client (can be injected for testing)
  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  /// Fetch all posts from the API (Lab 8.1 & 8.2)
  /// Returns a List<Post> on success
  /// Throws an Exception on failure
  Future<List<Post>> fetchPosts() async {
    try {
      final response = await _client
          .get(
            Uri.parse('$baseUrl/posts'),
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
              'Accept': 'application/json',
              'User-Agent': 'Flutter-App',
            },
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        // Decode JSON response
        final List<dynamic> jsonList = json.decode(response.body);

        // Convert JSON list to List<Post>
        final List<Post> posts =
            jsonList.map((json) => Post.fromJson(json)).toList();

        return posts;
      } else if (response.statusCode == 403) {
        throw Exception(
            'Access forbidden (403). Please check your internet connection and permissions.');
      } else {
        throw Exception(
            'Failed to load posts: HTTP ${response.statusCode}\\nReason: ${response.reasonPhrase}');
      }
    } on SocketException {
      throw Exception(
          'No internet connection. Please check your network settings.');
    } on FormatException {
      throw Exception('Invalid response format from server.');
    } on TimeoutException {
      throw Exception('Request timeout. Please try again.');
    } catch (e) {
      if (e is Exception) {
        rethrow;
      }
      throw Exception('Network error: $e');
    }
  }

  /// Fetch a single post by ID
  Future<Post> fetchPost(int id) async {
    try {
      final response = await _client
          .get(
            Uri.parse('$baseUrl/posts/$id'),
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
              'Accept': 'application/json',
              'User-Agent': 'Flutter-App',
            },
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Post.fromJson(jsonData);
      } else if (response.statusCode == 403) {
        throw Exception(
            'Access forbidden (403). Please check your internet connection and permissions.');
      } else {
        throw Exception(
            'Failed to load post: HTTP ${response.statusCode}\\nReason: ${response.reasonPhrase}');
      }
    } on SocketException {
      throw Exception(
          'No internet connection. Please check your network settings.');
    } on FormatException {
      throw Exception('Invalid response format from server.');
    } on TimeoutException {
      throw Exception('Request timeout. Please try again.');
    } catch (e) {
      if (e is Exception) {
        rethrow;
      }
      throw Exception('Network error: $e');
    }
  }

  /// Create a new post via POST request (Optional - Lab 8)
  /// Returns the created Post on success
  Future<Post> createPost({
    required String title,
    required String body,
    int userId = 1,
  }) async {
    try {
      final response = await _client
          .post(
            Uri.parse('$baseUrl/posts'),
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
              'Accept': 'application/json',
              'User-Agent': 'Flutter-App',
            },
            body: json.encode({
              'title': title,
              'body': body,
              'userId': userId,
            }),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 201) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Post.fromJson(jsonData);
      } else if (response.statusCode == 403) {
        throw Exception(
            'Access forbidden (403). Please check your internet connection and permissions.');
      } else {
        throw Exception(
            'Failed to create post: HTTP ${response.statusCode}\\nReason: ${response.reasonPhrase}');
      }
    } on SocketException {
      throw Exception(
          'No internet connection. Please check your network settings.');
    } on FormatException {
      throw Exception('Invalid response format from server.');
    } on TimeoutException {
      throw Exception('Request timeout. Please try again.');
    } catch (e) {
      if (e is Exception) {
        rethrow;
      }
      throw Exception('Network error: $e');
    }
  }

  /// Dispose the HTTP client
  void dispose() {
    _client.close();
  }
}
