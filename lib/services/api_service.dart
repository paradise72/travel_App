import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';

class ApiService {
  // ✅ FIX: Removed trailing spaces in URL
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com/posts';

  Future<List<Post>> fetchPosts() async {
    try {
      // ✅ FIX: Added const to Duration
      final response = await http.get(Uri.parse(_baseUrl)).timeout(const Duration(seconds: 10));
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => Post.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load posts: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Post> fetchPost(int id) async {
    // ✅ FIX: Added const to Duration
    final response = await http.get(Uri.parse('$_baseUrl/$id')).timeout(const Duration(seconds: 10));
    if (response.statusCode == 200) {
      return Post.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load post');
    }
  }

  Future<Post> createPost(Post post) async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      body: json.encode(post.toJson()),
      headers: {'Content-type': 'application/json; charset=UTF-8'},
    ).timeout(const Duration(seconds: 10)); // ✅ FIX: Added const
    
    if (response.statusCode == 201) {
      return Post.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to create post');
    }
  }

  Future<Post> updatePost(Post post) async {
    if (post.id == null) throw Exception('Post ID is required for update');
    
    final response = await http.put(
      Uri.parse('$_baseUrl/${post.id}'),
      body: json.encode(post.toJson()),
      headers: {'Content-type': 'application/json; charset=UTF-8'},
    ).timeout(const Duration(seconds: 10)); // ✅ FIX: Added const
    
    if (response.statusCode == 200) {
      return Post.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to update post');
    }
  }

  Future<void> deletePost(int id) async {
    // ✅ FIX: Added const to Duration
    final response = await http.delete(Uri.parse('$_baseUrl/$id')).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete post');
    }
  }
}