import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/task.dart';

class SupabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  // Get current user ID
  String? get currentUserId => _client.auth.currentUser?.id;

  // Ensure user is authenticated
  Future<void> ensureAuthenticated() async {
    if (_client.auth.currentUser == null) {
      await _client.auth.signInAnonymously();
    }
  }

  // Fetch all tasks for current user
  Future<List<Task>> getTasks() async {
    try {
      await ensureAuthenticated();
      final userId = currentUserId;
      
      final response = await _client
          .from('tasks')
          .select()
          .eq('user_id', userId!)
          .order('created_at', ascending: false);
      
      return (response as List).map((json) => Task.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch tasks: $e');
    }
  }

  // Create a new task
  Future<Task> createTask(Task task) async {
    try {
      await ensureAuthenticated();
      final userId = currentUserId!;
      
      final taskWithUser = task.copyWith(userId: userId);
      final response = await _client
          .from('tasks')
          .insert(taskWithUser.toJson())
          .select()
          .single();
      
      return Task.fromJson(response);
    } catch (e) {
      throw Exception('Failed to create task: $e');
    }
  }

  // Update a task
  Future<Task> updateTask(String id, Task task) async {
    try {
      await ensureAuthenticated();
      final userId = currentUserId!;
      
      final response = await _client
          .from('tasks')
          .update(task.toJson())
          .eq('id', id)
          .eq('user_id', userId)
          .select()
          .single();
      
      return Task.fromJson(response);
    } catch (e) {
      throw Exception('Failed to update task: $e');
    }
  }

  // Delete a task
  Future<void> deleteTask(String id) async {
    try {
      await ensureAuthenticated();
      final userId = currentUserId!;
      
      await _client
          .from('tasks')
          .delete()
          .eq('id', id)
          .eq('user_id', userId);
    } catch (e) {
      throw Exception('Failed to delete task: $e');
    }
  }

  // Toggle task completion
  Future<Task> toggleTaskCompletion(String id, bool isCompleted) async {
    try {
      await ensureAuthenticated();
      final userId = currentUserId!;
      
      final response = await _client
          .from('tasks')
          .update({'is_completed': !isCompleted})
          .eq('id', id)
          .eq('user_id', userId)
          .select()
          .single();
      
      return Task.fromJson(response);
    } catch (e) {
      throw Exception('Failed to toggle task: $e');
    }
  }
}
