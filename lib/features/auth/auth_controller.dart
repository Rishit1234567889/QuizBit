import 'package:quizbit/features/auth/auth_repository.dart';
import 'package:quizbit/features/core/service/supabase_service.dart';

class AuthController {
  final AuthRepository _authRepository;
  AuthController() : _authRepository = AuthRepository(SupabaseService().client);

  bool isLoading = false;
  String? errorMessage;

  Future<bool> signUp(String email, String password) async {
    isLoading = true;
    try {
      await _authRepository.signUp(email, password);
      isLoading = false;
      return true;
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    isLoading = true;
    try {
      await _authRepository.login(email, password);
      print("HIIIIIIIIIIIII");
      isLoading = false;
      return true;
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      return false;
    }
  }

  Future<bool> logout() async {
    isLoading = true;
    try {
      await _authRepository.logout();
      isLoading = false;
      return true;
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      return false;
    }
  }
}
