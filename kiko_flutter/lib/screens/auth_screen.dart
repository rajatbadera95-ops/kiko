import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'home_screen.dart';
import '../controllers/cart_controller.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  // Auth state
  bool _showOtpField = false;
  bool _isRegistering = false;

  // Controllers
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();

  // Registration Controllers
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _addressController = TextEditingController();
  final _emailController = TextEditingController();

  // State variables
  String _selectedGender = 'Male';
  DateTime? _selectedBirthday;

  // Rate limiting
  int _otpAttempts = 0;
  final int _maxOtpAttempts = 5;

  void _requestOtp() {
    final phone = _phoneController.text.trim();
    if (phone.length != 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid 10-digit phone number.')),
      );
      return;
    }

    if (_otpAttempts >= _maxOtpAttempts) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Maximum OTP attempts reached. Please try again later (Account Locked for 15 mins).'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _otpAttempts++;
      _showOtpField = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('OTP sent! (Attempt $_otpAttempts of $_maxOtpAttempts)')),
    );
  }

  void _verifyOtp() {
    final otp = _otpController.text.trim();
    if (otp.length != 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid 4-digit OTP.')),
      );
      return;
    }

    // Mock logic: if phone starts with '9', user exists, else new user
    final phone = _phoneController.text.trim();
    if (phone.startsWith('9')) {
      _loginSuccess();
    } else {
      setState(() {
        _isRegistering = true;
      });
    }
  }

  void _completeRegistration() {
    if (_firstNameController.text.isEmpty ||
        _lastNameController.text.isEmpty ||
        _addressController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _selectedBirthday == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields, including birthday.')),
      );
      return;
    }

    _loginSuccess();
  }

  void _loginSuccess() {
    final cart = CartController(); // Temporary, should be managed via Riverpod/Provider eventually
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => HomeScreen(cart: cart)),
    );
  }

  Future<void> _selectBirthday(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedBirthday) {
      setState(() {
        _selectedBirthday = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(_isRegistering ? 'Complete Registration' : 'Login / Signup'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SafeArea(
        child: _isRegistering ? _buildRegistrationForm() : _buildLoginForm(),
      ),
    );
  }

  Widget _buildLoginForm() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Welcome to Kiko!',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'Enter your phone number to proceed',
            style: TextStyle(fontSize: 16, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          TextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            maxLength: 10,
            enabled: !_showOtpField,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              labelText: 'Phone Number',
              prefixText: '+91 ',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 16),
          if (_showOtpField) ...[
            TextField(
              controller: _otpController,
              keyboardType: TextInputType.number,
              maxLength: 4,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                labelText: '4-Digit OTP',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
          ],
          ElevatedButton(
            onPressed: _showOtpField ? _verifyOtp : _requestOtp,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF523B),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(
              _showOtpField ? 'Verify OTP' : 'Send OTP',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          if (_showOtpField) ...[
            const SizedBox(height: 16),
            TextButton(
              onPressed: _requestOtp,
              child: const Text('Resend OTP', style: TextStyle(color: Color(0xFFFF523B))),
            ),
            Text(
              'Attempts remaining: ${_maxOtpAttempts - _otpAttempts}',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: (_maxOtpAttempts - _otpAttempts) <= 1 ? Colors.red : Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRegistrationForm() {
    return ListView(
      padding: const EdgeInsets.all(24.0),
      children: [
        const Text(
          'Just a few more details!',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        TextField(
          controller: _firstNameController,
          decoration: InputDecoration(labelText: 'First Name', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _lastNameController,
          decoration: InputDecoration(labelText: 'Last Name', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(labelText: 'Email Address', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _addressController,
          maxLines: 2,
          decoration: InputDecoration(labelText: 'Delivery Address', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          initialValue: _selectedGender,
          decoration: InputDecoration(labelText: 'Gender', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
          items: ['Male', 'Female', 'Other'].map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: (newValue) {
            setState(() {
              _selectedGender = newValue!;
            });
          },
        ),
        const SizedBox(height: 16),
        InkWell(
          onTap: () => _selectBirthday(context),
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: 'Birthday',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(
              _selectedBirthday == null
                  ? 'Select your birthday'
                  : '${_selectedBirthday!.day}/${_selectedBirthday!.month}/${_selectedBirthday!.year}',
            ),
          ),
        ),
        const SizedBox(height: 32),
        ElevatedButton(
          onPressed: _completeRegistration,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF523B),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text('Complete Registration', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
        ),
      ],
    );
  }
}
