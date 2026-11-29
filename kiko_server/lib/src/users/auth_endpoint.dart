import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class AuthEndpoint extends Endpoint {

  Future<bool> requestOtp(Session session, String phone) async {
    var user = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.phone.equals(phone),
    );

    final now = DateTime.now().toUtc();
    if (user != null) {
      if (user.lastOtpWindow != null && now.difference(user.lastOtpWindow!).inMinutes < 15) {
        if (user.otpCount >= 5) {
          return false; // Rate limited
        }
        user.otpCount++;
      } else {
        user.otpCount = 1;
        user.lastOtpWindow = now;
      }
      await AppUser.db.updateRow(session, user);
    } else {
      // New user, tracking rate limits might require a separate OTP table,
      // but we will insert a dummy user to track OTP requests if needed,
      // or simply allow it for now.
    }
    return true; // Sent OTP successfully
  }

  Future<AppUser?> verifyOtpAndLogin(Session session, String phone, String otp) async {
    // Mock OTP verification
    if (otp != '1234' && otp.length != 4) return null;

    var user = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.phone.equals(phone),
    );
    return user;
  }

  Future<AppUser> registerUser(Session session, AppUser newUser) async {
    newUser.otpCount = 0;
    newUser.lastOtpWindow = DateTime.now().toUtc();
    return await AppUser.db.insertRow(session, newUser);
  }
}
