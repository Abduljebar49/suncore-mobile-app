// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:local_auth/local_auth.dart';
// import 'package:okta_flutter/okta_flutter.dart';

// part 'auth_event.dart';
// part 'auth_state.dart';

// class AuthBloc extends Bloc<AuthEvent, AuthState> {
//   final LocalAuthentication _localAuth = LocalAuthentication();
//   final OktaFlutter _okta = OktaFlutter();

//   AuthBloc() : super(AuthInitial()) {
//     on<LoginRequested>(_onLoginRequested);
//     on<LogoutRequested>(_onLogoutRequested);
//     on<BiometricAuthRequested>(_onBiometricAuthRequested);
//   }

//   Future<void> _onLoginRequested(
//     LoginRequested event,
//     Emitter<AuthState> emit,
//   ) async {
//     emit(AuthLoading());
//     try {
//       final result = await _okta.signIn(event.email, event.password);
//       if (result.status == OktaStatus.success) {
//         emit(AuthAuthenticated(user: result.user));
//       } else {
//         emit(AuthFailed(message: result.errorMessage ?? 'Login failed'));
//       }
//     } catch (e) {
//       emit(AuthFailed(message: e.toString()));
//     }
//   }

//   Future<void> _onBiometricAuthRequested(
//     BiometricAuthRequested event,
//     Emitter<AuthState> emit,
//   ) async {
//     emit(AuthLoading());
//     try {
//       final canCheckBiometrics = await _localAuth.canCheckBiometrics;
//       if (!canCheckBiometrics) {
//         emit(AuthFailed(message: 'Biometrics not available'));
//         return;
//       }

//       final didAuthenticate = await _localAuth.authenticate(
//         localizedReason: 'Authenticate to access your mining dashboard',
//         options: const AuthenticationOptions(
//           useErrorDialogs: true,
//           stickyAuth: true,
//         ),
//       );

//       if (didAuthenticate) {
//         emit(AuthAuthenticated(user: event.user));
//       } else {
//         emit(AuthFailed(message: 'Authentication failed'));
//       }
//     } catch (e) {
//       emit(AuthFailed(message: e.toString()));
//     }
//   }

//   Future<void> _onLogoutRequested(
//     LogoutRequested event,
//     Emitter<AuthState> emit,
//   ) async {
//     await _okta.signOut();
//     emit(AuthUnauthenticated());
//   }
// }

