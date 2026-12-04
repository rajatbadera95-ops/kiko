import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class AuthEndpoint extends Endpoint {

  // Called after Firebase successfully verifies the phone number
  Future<AppUser?> login(Session session, String phone) async {
    var user = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.phone.equals(phone),
    );
    return user;
  }

  // Called if login returns null (new user)
  Future<AppUser> registerUser(Session session, AppUser newUser) async {
    newUser.otpCount = 0;
    newUser.lastOtpWindow = DateTime.now().toUtc();
    return await AppUser.db.insertRow(session, newUser);
  }
}
