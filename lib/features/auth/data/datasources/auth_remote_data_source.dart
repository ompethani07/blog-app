// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:blog_app/core/error/excptions.dart';
import 'package:blog_app/core/network/connection_checker.dart';
import 'package:blog_app/features/auth/data/models/user_model.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class AuthRemoteDataSource {
  Session? get getCurrentUserSession;
  Future<UserModel> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  });

  Future<UserModel> loginWithEmailPassword({
    required String email,
    required String password,
  });

  Future<UserModel?> getCurrentUser();
}

class AuthRemoteDataSourcesImpl implements AuthRemoteDataSource {
  final SupabaseClient supabaseClient;
  AuthRemoteDataSourcesImpl({required this.supabaseClient});

  @override
  Future<UserModel> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseClient.auth.signUp(
        password: password,
        email: email,
        data: {'name': name},
      );
      if (response.user == null) {
        throw ServerExcption(message: "User is null");
      }
      return UserModel.fromJson(response.user!.toJson());
    } catch (e) {
      throw ServerExcption(message: e.toString());
    }
  }

  @override
  Future<UserModel> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseClient.auth.signInWithPassword(
        email: email,
        password: password,
      );
      if (response.user == null) {
        throw ServerExcption(message: "User is null");
      }
      return UserModel.fromJson(response.user!.toJson());
    } catch (e) {
      throw ServerExcption(message: e.toString());
    }
  }

  @override
  Session? get getCurrentUserSession => supabaseClient.auth.currentSession;

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final checker = ConnectionCheckerImpl(
        InternetConnectionChecker.createInstance(),
      );
      final hasConnection = await checker.isConnected;

      if (!hasConnection) {
        // No internet -> fallback to session user
        if (getCurrentUserSession?.user == null) {
          return null;
        }
        return UserModel(
          id: getCurrentUserSession!.user.id,
          email: getCurrentUserSession!.user.email ?? '',
          name: getCurrentUserSession!.user.userMetadata?['name'] ?? '',
        );
      }

      // Online -> fetch from Supabase profiles table
      final userData = await supabaseClient
          .from('profiles')
          .select()
          .eq('id', getCurrentUserSession!.user.id);

      return UserModel.fromJson(
        userData[0],
      ).copyWith(email: getCurrentUserSession!.user.email!);
    } catch (e) {
      throw ServerExcption(message: e.toString());
    }
  }
}
