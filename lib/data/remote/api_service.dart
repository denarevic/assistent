// api_service.dart
// Simple stub for remote API. In a real app replace with Dio/Retrofit.
class ApiService {
  Future<void> syncTasks(List<Map<String, dynamic>> tasks) async {
    // Simulate network delay
    await Future.delayed(Duration(seconds: 1));
    // In real implementation send to server
    return;
  }
}