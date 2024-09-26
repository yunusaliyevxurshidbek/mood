import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:mood_tracker/models/user.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    final storage = const FlutterSecureStorage();

    on<AuthCheck>((event, emit) async {
      emit(AuthLoading());

      await Future.delayed(const Duration(seconds: 5));

      String? value = await storage.read(key: "auth_state");
      print("-----value------");
      print(value);
      if (value == "initialed") {
        emit(AppInitialed());
      } else if (value == "signed") {
        //emit(AuthLogIn());
      } else {
        emit(AppInitial(currentPage: 0));
      }
    });

    on<GoogleSignIn>((event, emit) {});

    on<FacebookSignIn>((event, emit) {});

    on<EmailSignIn>((event, emit) {});

    on<SplashChange>((event, emit) {
      emit(AppInitial(currentPage: event.currentPage));
    });

    on<AppInitialized>((event, emit) async {
      emit(AppInitialed());
      await storage.write(key: "auth_state", value: "initialed");
    });
  }
}
