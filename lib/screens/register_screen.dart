import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {

  final TextEditingController
      nameController =
      TextEditingController();

  final TextEditingController
      emailController =
      TextEditingController();

  final TextEditingController
      passwordController =
      TextEditingController();

  bool obscurePassword = true;

  bool isLoading = false;

  void register() async {

    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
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
          .createUserWithEmailAndPassword(
        email:
            emailController.text.trim(),
        password:
            passwordController.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Registration Successful",
          ),
        ),
      );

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
                "Registration Failed",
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
                  const EdgeInsets.all(25),

              child: Container(

                padding:
                    const EdgeInsets.all(25),

                decoration: BoxDecoration(

                  color:
                      const Color(0xff1e1e2f),

                  borderRadius:
                      BorderRadius.circular(
                    25,
                  ),
                ),

                child: Column(

                  mainAxisSize:
                      MainAxisSize.min,

                  children: [

                    const Icon(

                      Icons.person_add,

                      size: 85,

                      color:
                          Colors.deepPurpleAccent,
                    ),

                    const SizedBox(height: 20),

                    const Text(

                      "Create Account",

                      style: TextStyle(

                        color: Colors.white,

                        fontSize: 30,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 30),

                    TextField(

                      controller:
                          nameController,

                      style: const TextStyle(
                        color: Colors.white,
                      ),

                      decoration:
                          inputDecoration(
                        "Full Name",
                        Icons.person,
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextField(

                      controller:
                          emailController,

                      style: const TextStyle(
                        color: Colors.white,
                      ),

                      decoration:
                          inputDecoration(
                        "Email",
                        Icons.email,
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextField(

                      controller:
                          passwordController,

                      obscureText:
                          obscurePassword,

                      style: const TextStyle(
                        color: Colors.white,
                      ),

                      decoration:
                          InputDecoration(

                        labelText:
                            "Password",

                        labelStyle:
                            const TextStyle(
                          color:
                              Colors.white70,
                        ),

                        prefixIcon:
                            const Icon(
                          Icons.lock,

                          color:
                              Colors.white70,
                        ),

                        suffixIcon:
                            IconButton(

                          onPressed: () {

                            setState(() {

                              obscurePassword =
                                  !obscurePassword;
                            });
                          },

                          icon: Icon(

                            obscurePassword

                                ? Icons.visibility

                                : Icons
                                    .visibility_off,

                            color:
                                Colors.white70,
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

                    const SizedBox(height: 30),

                    SizedBox(

                      width: double.infinity,

                      height: 55,

                      child: ElevatedButton(

                        style:
                            ElevatedButton
                                .styleFrom(

                          backgroundColor:
                              Colors.deepPurpleAccent,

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
                                : register,

                        child: isLoading

                            ? const CircularProgressIndicator(
                                color:
                                    Colors.white,
                              )

                            : const Text(

                                "REGISTER",

                                style: TextStyle(

                                  fontSize: 18,

                                  fontWeight:
                                      FontWeight.bold,

                                  color:
                                      Colors.white,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(

                      mainAxisAlignment:
                          MainAxisAlignment.center,

                      children: [

                        const Text(

                          "Already have account? ",

                          style: TextStyle(
                            color:
                                Colors.white70,
                          ),
                        ),

                        GestureDetector(

                          onTap: () {

                            Navigator.pop(
                              context,
                            );
                          },

                          child: const Text(

                            "Login",

                            style: TextStyle(

                              color:
                                  Colors.deepPurpleAccent,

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

  InputDecoration inputDecoration(
    String label,
    IconData icon,
  ) {
    return InputDecoration(

      labelText: label,

      labelStyle:
          const TextStyle(
        color: Colors.white70,
      ),

      prefixIcon: Icon(
        icon,
        color: Colors.white70,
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
    );
  }
}