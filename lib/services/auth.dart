import 'package:college_management/models/user_model.dart';

class AuthService {
  // Mock user for testing without Firebase
  final User_model _mockUser = User_model(uid: 'mock_user_123');

  // Mock auth change user stream
  Stream<User_model?> get user {
    return Stream.value(_mockUser);
  }

  // sign in anon
  Future signInAnon() async {
    return _mockUser;
  }

  // sign in with email and password
  Future signInWithEmailAndPassword(String email, String password) async {
    return _mockUser;
  }

  // register with email and password
  Future registerWithEmailAndPassword(String email, String password) async {
    return _mockUser;
  }

  // sign out
  Future signOut() async {
    return null;
  }
}
