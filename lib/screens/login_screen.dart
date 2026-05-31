import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {
  final TextEditingController
      emailController =
      TextEditingController();

  final TextEditingController
      passwordController =
      TextEditingController();

  bool obscurePassword = true;

  bool isLoading = false;

  void login() async {
    if (emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Please fill all fields",
          ),
        ),
      );
      return;
    }

    try {
      setState(() {
        isLoading = true;
      });

      await FirebaseAuth.instance
          .signInWithEmailAndPassword(
        email:
            emailController.text.trim(),
        password: passwordController
            .text
            .trim(),
      );

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              const HomeScreen(),
        ),
      );
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            e.message ??
                "Login Failed",
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xff6A11CB),
              Color(0xff2575FC),
            ],
          ),
        ),

        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding:
                  const EdgeInsets.all(
                25,
              ),

              child: Container(
                padding:
                    const EdgeInsets.all(
                  25,
                ),

                decoration:
                    BoxDecoration(
                  color:
                      const Color(
                    0xff1e1e2f,
                  ),

                  borderRadius:
                      BorderRadius
                          .circular(
                    25,
                  ),

                  boxShadow: [
                    BoxShadow(
                      color: Colors
                          .black
                          .withOpacity(
                        0.3,
                      ),
                      blurRadius: 20,
                      offset:
                          const Offset(
                        0,
                        10,
                      ),
                    ),
                  ],
                ),

                child: Column(
                  mainAxisSize:
                      MainAxisSize.min,

                  children: [
                    const Icon(
                      Icons
                          .check_circle,
                      size: 90,
                      color: Colors
                          .deepPurpleAccent,
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    const Text(
                      "CheckPro",
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight:
                            FontWeight
                                .bold,
                        color:
                            Colors.white,
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    const Text(
                      "Manage your productivity smartly",
                      textAlign:
                          TextAlign.center,
                      style: TextStyle(
                        color: Colors
                            .white70,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(
                      height: 35,
                    ),

                    TextField(
                      controller:
                          emailController,

                      style:
                          const TextStyle(
                        color:
                            Colors.white,
                      ),

                      decoration:
                          InputDecoration(
                        labelText:
                            "Email",

                        labelStyle:
                            const TextStyle(
                          color: Colors
                              .white70,
                        ),

                        prefixIcon:
                            const Icon(
                          Icons.email,
                          color: Colors
                              .white70,
                        ),

                        filled: true,

                        fillColor:
                            Colors.white10,

                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(
                            15,
                          ),
                          borderSide:
                              BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    TextField(
                      controller:
                          passwordController,

                      obscureText:
                          obscurePassword,

                      style:
                          const TextStyle(
                        color:
                            Colors.white,
                      ),

                      decoration:
                          InputDecoration(
                        labelText:
                            "Password",

                        labelStyle:
                            const TextStyle(
                          color: Colors
                              .white70,
                        ),

                        prefixIcon:
                            const Icon(
                          Icons.lock,
                          color: Colors
                              .white70,
                        ),

                        suffixIcon:
                            IconButton(
                          onPressed:
                              () {
                            setState(() {
                              obscurePassword =
                                  !obscurePassword;
                            });
                          },

                          icon: Icon(
                            obscurePassword
                                ? Icons
                                    .visibility
                                : Icons
                                    .visibility_off,
                            color: Colors
                                .white70,
                          ),
                        ),

                        filled: true,

                        fillColor:
                            Colors.white10,

                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(
                            15,
                          ),
                          borderSide:
                              BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 30,
                    ),

                    SizedBox(
                      width:
                          double.infinity,
                      height: 55,

                      child:
                          ElevatedButton(
                        style:
                            ElevatedButton
                                .styleFrom(
                          backgroundColor:
                              Colors
                                  .deepPurpleAccent,

                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                              15,
                            ),
                          ),
                        ),

                        onPressed:
                            isLoading
                                ? null
                                : login,

                        child: isLoading
                            ? const CircularProgressIndicator(
                                color:
                                    Colors.white,
                              )
                            : const Text(
                                "LOGIN",
                                style:
                                    TextStyle(
                                  fontSize:
                                      18,
                                  fontWeight:
                                      FontWeight.bold,
                                  color:
                                      Colors.white,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(
                      height: 15,
                    ),

                    TextButton(
                      onPressed: () {},

                      child:
                          const Text(
                        "Forgot Password?",
                        style:
                            TextStyle(
                          color: Colors
                              .white70,
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .center,

                      children: [
                        const Text(
                          "Don't have an account? ",
                          style:
                              TextStyle(
                            color: Colors
                                .white70,
                          ),
                        ),

                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) =>
                                        const RegisterScreen(),
                              ),
                            );
                          },

                          child:
                              const Text(
                            "Register",
                            style:
                                TextStyle(
                              color: Colors
                                  .deepPurpleAccent,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}