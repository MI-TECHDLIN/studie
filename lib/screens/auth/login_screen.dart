import 'package:flutter/material.dart';
import 'package:studie/screens/auth/components/reusable_form.dart';
import 'package:studie/screens/auth/signup_screen.dart';
import 'package:studie/services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formgenerickey = GlobalKey<FormState>();
  final _emailcontoller = TextEditingController();
  final _passwordContorller = TextEditingController();
  AuthService _log_auth = AuthService();
  bool _isloading = false;
  Future<void> _login() async {
    if (!_formgenerickey.currentState!.validate()) {
      return;
    }

    if (!mounted) return;
    setState(() {
      _isloading = true;
    });

    final email = _emailcontoller.text;
    final password = _passwordContorller.text;
    try {
      var response = await _log_auth.login(email: email, password: password);

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('login successfully')));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) {
        setState(() {
          _isloading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _emailcontoller.dispose();
    _passwordContorller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        leadingWidth: 80,
        // backgroundColor: Colors.amber,
        leading: Container(
          margin: EdgeInsets.only(left: 20),
          child: Image.asset('assets/images/studieicon.png'),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.symmetric(horizontal: 26, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Welcome Back',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    const Text(
                      'Use the email you registered with.',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Roboto',
                      ),
                    ),
                  ],
                ),
              ),
              Form(
                key: _formgenerickey,
                child: Container(
                  margin: EdgeInsets.only(top: 30),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Reusableform(
                          controller: _emailcontoller,
                          Keyboardtype: TextInputType.emailAddress,
                          validator: (emailinput) {
                            '''

this is helps to validate the form for email address 
''';
                            if (emailinput == null) {
                              return 'Email is Required';
                            }
                            if (!emailinput.contains('@') &&
                                !emailinput.contains('gmail.com')) {
                              return 'Enter a valid email';
                            }

                            return null;
                          },
                          label: 'Email',
                        ),
                        SizedBox(height: 20),
                        Reusableform(
                          controller: _passwordContorller,
                          hiddentext: true,
                          validator: (passwordinput) {
                            '''

this helps to validate the form for passwords input 
''';
                            if (passwordinput == null) {
                              return 'Password is required';
                            }

                            if (passwordinput.length <= 7) {
                              return "Password must be at least 8 characters";
                            }

                            return null;
                          },
                          label: 'Password',
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(horizontal: 30, vertical: 100),
                height: 120,
                width: 343,
                // color: Colors.amberAccent,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ElevatedButton(
                      style: ButtonStyle(
                        shape: WidgetStatePropertyAll(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(14),
                          ),
                        ),
                        backgroundColor: WidgetStatePropertyAll(
                          Color(0xff3457D5),
                        ),
                      ),
                      onPressed: _isloading ? null : _login,
                      child: _isloading
                          ? CircularProgressIndicator()
                          : Text(
                              'Log in',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                    Container(
                      margin: EdgeInsets.only(top: 30),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'New to Studie?',
                            style: TextStyle(
                              fontWeight: FontWeight.w300,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(width: 10),
                          GestureDetector(
                            onTap: () => Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (c) => SignupScreen()),
                            ),
                            child: Text(
                              'Register',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Color(0xff3457D5),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
