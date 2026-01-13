import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:my_money_tracker/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SupabaseClient supabaseClient;

  AuthRepositoryImpl(this.supabaseClient);

  @override
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) {
    return supabaseClient.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<AuthResponse> signUp({
    required String email,
    required String password,
  }) {
    return supabaseClient.auth.signUp(email: email, password: password);
  }

  @override
  Future<void> signOut() {
    return supabaseClient.auth.signOut();
  }

  @override
  User? get currentUser => supabaseClient.auth.currentUser;

  @override
  Stream<AuthState> get authStateChanges =>
      supabaseClient.auth.onAuthStateChange;
}
