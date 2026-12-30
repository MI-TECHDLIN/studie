import 'package:flutter/material.dart';
import 'package:studie/screens/auth/components/reusable_form.dart';
import 'package:studie/screens/auth/login_screen.dart';
import 'package:studie/services/auth_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formgenerickey = GlobalKey<FormState>();
  final _emailcontrol = TextEditingController();
  final _passwordcontoller = TextEditingController();
  final _confirmpasswordcontrol = TextEditingController();
  final _fullname = TextEditingController();
  AuthService _auth = AuthService();
  Future<void> _submitbtn() async {
    //form validator for empty forms
    if (!_formgenerickey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isloading = true;
    });

    final fullname = _fullname.text;
    final email = _emailcontrol.text;
    final password = _passwordcontoller.text;
    final confirmpassword = _confirmpasswordcontrol.text;
    if (password != confirmpassword) return;
    try {
      final response = await _auth.signup(
        fullname: fullname,
        emailaddress: email,
        password: password,
      );
      if (!mounted) return;
      ScaffoldMessenger(
        child: const SnackBar(content: Text('Account created successfully!')),
      );
      print(response.statusCode);
    } catch (e) {
      ScaffoldMessenger(child: SnackBar(content: Text(e.toString())));
      print(e);
    } finally {
      setState(() {
        _isloading = false;
      });
    }
  }

  bool _isloading = false;

  @override
  void dispose() {
    // TODO: implement dispose
    _emailcontrol.dispose();
    _confirmpasswordcontrol.dispose();
    _passwordcontoller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 80,
        toolbarHeight: 80,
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
                margin: EdgeInsets.only(left: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    const Text(
                      'Create account',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Roboto',
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                margin: EdgeInsets.only(top: 30),
                child: Form(
                  key: _formgenerickey,
                  child: Column(
                    children: [
                      Reusableform(
                        Keyboardtype: TextInputType.emailAddress,
                        controller: _emailcontrol,
                        validator: (value) {
                          if (!value!.contains('@gmail.com')) {
                            return 'wrong email e.g abc@gmail.com';
                          }

                          return null;
                        },
                        label: 'Email',
                      ),

                      SizedBox(height: 20),
                      Reusableform(
                        Keyboardtype: TextInputType.text,
                        hiddentext: true,
                        controller: _passwordcontoller,
                        validator: (pass) {
                          if (pass!.length <= 7 || pass.isEmpty) {
                            return 'Password should be atleast 8 characters';
                          }
                          return null;
                        },
                        label: 'Password',
                      ),
                      SizedBox(height: 15),
                      Reusableform(
                        Keyboardtype: TextInputType.text,
                        controller: _confirmpasswordcontrol,
                        hiddentext: true,

                        validator: (confirm) {
                          if (confirm != _passwordcontoller) {
                            return "this is password does not match";
                          }

                          return null;
                        },
                        label: 'Confirm Password',
                      ),
                    ],
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                height: 120,
                width: 343,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(
                          Color(0xff3457D5),
                        ),
                        shape: WidgetStatePropertyAll(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(14),
                          ),
                        ),
                      ),
                      onPressed: _isloading ? null : _submitbtn,
                      child: _isloading
                          ? CircularProgressIndicator()
                          : Text(
                              'Sign up',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ],
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'already have an account?',
                    style: TextStyle(fontWeight: FontWeight.w300, fontSize: 16),
                  ),
                  SizedBox(width: 18),
                  GestureDetector(
                    onTap: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (c) => LoginScreen()),
                    ),

                    child: Text(
                      'Log in',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xff3457D5),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
