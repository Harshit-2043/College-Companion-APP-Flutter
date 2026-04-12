import 'package:college_management/services/auth.dart';
import 'package:college_management/shared/constants.dart';
import 'package:college_management/shared/loading.dart';
import 'package:flutter/material.dart';

class SignIn extends StatefulWidget {
  final Function toggleView;
  const SignIn({Key? key, required this.toggleView}) : super(key: key);

  @override
  _SignInState createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final AuthService _auth = AuthService();
  final _formKey = GlobalKey<FormState>();
  String error = '';
  bool loading = false;

  // text field state
  String email = '';
  String password = '';

  @override
  Widget build(BuildContext context) {
    return loading
        ? Loading()
        : Scaffold(
            resizeToAvoidBottomInset: true,
            backgroundColor: const Color.fromARGB(255, 207, 234, 255),
            appBar: AppBar(
              backgroundColor: const Color.fromARGB(255, 16, 71, 154),
              elevation: 0.0,
              title: const Text('Sign in'),
            ),
            body: SingleChildScrollView(
              child: SizedBox(
                height: MediaQuery.of(context).size.height,
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceEvenly,
                        children: <Widget>[
                          Column(
                            children: <Widget>[
                              Container(
                                padding: const EdgeInsets.only(
                                    top: 100, bottom: 100),
                                height: 200,
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                        "assets/background.png"),
                                    fit: BoxFit.fitHeight,
                                  ),
                                ),
                              ),
                              const Text(
                                "Login",
                                style: TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 20),
                              Text(
                                "Login to your account",
                                style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.grey[700]),
                              ),
                            ],
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 40),
                            child: Column(
                              children: <Widget>[
                                Form(
                                  key: _formKey,
                                  child: Column(
                                    children: <Widget>[
                                      const SizedBox(height: 20.0),
                                      TextFormField(
                                        decoration:
                                            textInputDecoration
                                                .copyWith(
                                                    hintText:
                                                        'email'),
                                        validator: (val) =>
                                            val!.isEmpty
                                                ? 'Enter an email'
                                                : null,
                                        onChanged: (val) {
                                          setState(
                                              () => email = val);
                                        },
                                      ),
                                      const SizedBox(height: 20.0),
                                      TextFormField(
                                        obscureText: true,
                                        decoration:
                                            textInputDecoration
                                                .copyWith(
                                                    hintText:
                                                        'password'),
                                        validator: (val) =>
                                            val!.length < 6
                                                ? 'Enter a password 6+ chars long'
                                                : null,
                                        onChanged: (val) {
                                          setState(
                                              () => password =
                                                  val);
                                        },
                                      ),
                                      const SizedBox(height: 20.0),
                                      Container(
                                        padding: const EdgeInsets.only(
                                            top: 3, left: 3),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius
                                                    .circular(50),
                                            border: Border.all(
                                                color:
                                                    Colors.black)),
                                        child: MaterialButton(
                                          minWidth:
                                              double.infinity,
                                          height: 60,
                                          color: const Color.fromARGB(
                                              255, 16, 71, 154),
                                          shape:
                                              RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius
                                                    .circular(50),
                                          ),
                                          child: const Text(
                                            'Sign In',
                                            style: TextStyle(
                                                color:
                                                    Colors.white,
                                                fontSize: 20),
                                          ),
                                          onPressed: () async {
                                            if (_formKey
                                                .currentState!
                                                .validate()) {
                                              setState(() =>
                                                  loading = true);
                                              dynamic result =
                                                  await _auth
                                                      .signInWithEmailAndPassword(
                                                          email,
                                                          password);
                                              if (result ==
                                                  null) {
                                                setState(() {
                                                  loading =
                                                      false;
                                                  error =
                                                      'Could not sign in with those credentials';
                                                });
                                              }
                                            }
                                          },
                                        ),
                                      ),
                                      const SizedBox(height: 12.0),
                                      Text(
                                        error,
                                        style: const TextStyle(
                                            color: Colors.red,
                                            fontSize: 14.0),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.center,
                            children: <Widget>[
                              const Text(
                                  "Don't have an account?"),
                              TextButton.icon(
                                icon: const Icon(Icons.person),
                                label: const Text('Sign Up'),
                                onPressed: () =>
                                    widget.toggleView(),
                              ),
                            ],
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