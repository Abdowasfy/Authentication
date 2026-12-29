import 'package:flutter_bloc/flutter_bloc.dart';
import 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit() : super(SignInInitial());

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    emit(SignInLoading());
    try {
      // TODO: Replace with actual auth API/Firebase call
      await Future.delayed(const Duration(seconds: 1));
      if (isClosed) return;
      emit(SignInSuccess());
    } catch (e) {
      if (isClosed) return;
      emit(SignInFailure(e.toString()));
    }
  }
}
