import 'package:flutter_bloc/flutter_bloc.dart';
import 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpInitial());

  Future<void> signUp({
    required String username,
    required String email,
    required String password,
  }) async {
    emit(SignUpLoading());
    try {
      // TODO: Replace with actual auth API/Firebase call
      await Future.delayed(const Duration(seconds: 1));
      if (isClosed) return;
      emit(SignUpSuccess());
    } catch (e) {
      if (isClosed) return;
      emit(SignUpFailure(e.toString()));
    }
  }
}
