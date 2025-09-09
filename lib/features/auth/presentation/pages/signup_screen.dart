import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/animated_text_field.dart';
import '../../../../shared/widgets/animated_button.dart';
import '../../../../shared/widgets/finbot_widget.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import 'home_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _professionController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  String? _selectedGender;
  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _professionController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _profileImage = File(image.path);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error picking image: $e')),
      );
    }
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != _passwordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.success.withOpacity(0.1),
              AppTheme.white,
            ],
          ),
        ),
        child: SafeArea(
          child: BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthSuccess) {
                Navigator.of(context).pushReplacement(
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) => const HomeScreen(),
                    transitionsBuilder: (context, animation, secondaryAnimation, child) {
                      return SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(1.0, 0.0),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      );
                    },
                    transitionDuration: const Duration(milliseconds: 500),
                  ),
                );
              } else if (state is AuthFailure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  
                  // Back Button
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back_ios),
                        color: AppTheme.gray700,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Back to Login',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppTheme.gray700,
                        ),
                      ),
                    ],
                  ).animate()
                      .slideX(begin: -0.3, end: 0)
                      .fadeIn(duration: const Duration(milliseconds: 600)),
                  
                  const SizedBox(height: 20),
                  
                  // Logo and Title
                  Center(
                    child: Column(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: AppTheme.success,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.success.withOpacity(0.3),
                                blurRadius: 12,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.person_add,
                            size: 40,
                            color: AppTheme.white,
                          ),
                        ).animate(delay: const Duration(milliseconds: 200))
                            .scale(duration: const Duration(milliseconds: 800))
                            .fadeIn(duration: const Duration(milliseconds: 600)),
                        
                        const SizedBox(height: 24),
                        
                        Text(
                          'Create Account',
                          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            color: AppTheme.gray900,
                            fontWeight: FontWeight.bold,
                          ),
                        ).animate(delay: const Duration(milliseconds: 400))
                            .slideY(begin: 0.3, end: 0)
                            .fadeIn(duration: const Duration(milliseconds: 600)),
                        
                        const SizedBox(height: 8),
                        
                        Text(
                          'Join us and start managing your finances',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppTheme.gray600,
                          ),
                        ).animate(delay: const Duration(milliseconds: 600))
                            .slideY(begin: 0.3, end: 0)
                            .fadeIn(duration: const Duration(milliseconds: 600)),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                  
                  // Profile Picture Section
                  Center(
                    child: GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppTheme.success,
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.success.withOpacity(0.3),
                              blurRadius: 8,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: _profileImage != null
                            ? ClipOval(
                                child: Image.file(
                                  _profileImage!,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Container(
                                decoration: BoxDecoration(
                                  color: AppTheme.success.withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.camera_alt,
                                  color: AppTheme.success,
                                  size: 40,
                                ),
                              ),
                      ),
                    ),
                  ).animate(delay: const Duration(milliseconds: 600))
                      .scale(duration: const Duration(milliseconds: 800))
                      .fadeIn(duration: const Duration(milliseconds: 600)),
                  
                  const SizedBox(height: 20),
                  
                  Text(
                    'Tap to add profile picture',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.gray500,
                    ),
                  ).animate(delay: const Duration(milliseconds: 800))
                      .fadeIn(duration: const Duration(milliseconds: 600)),
                  
                  const SizedBox(height: 30),
                  
                  // Signup Form
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        AnimatedTextField(
                          label: 'Full Name',
                          hint: 'Enter your full name',
                          controller: _nameController,
                          validator: Validators.validateName,
                          prefixIcon: const Icon(Icons.person_outline),
                          animationDelay: const Duration(milliseconds: 1000),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        AnimatedTextField(
                          label: 'Email',
                          hint: 'Enter your email',
                          controller: _emailController,
                          validator: Validators.validateEmail,
                          keyboardType: TextInputType.emailAddress,
                          prefixIcon: const Icon(Icons.email_outlined),
                          animationDelay: const Duration(milliseconds: 1000),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Gender Dropdown
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Gender',
                              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                color: AppTheme.gray600,
                                fontWeight: FontWeight.w500,
                              ),
                            ).animate(delay: const Duration(milliseconds: 1200))
                                .slideY(begin: 0.2, end: 0)
                                .fadeIn(duration: const Duration(milliseconds: 300)),
                            
                            const SizedBox(height: 8),
                            
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppTheme.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppTheme.gray300),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: _selectedGender,
                                  hint: Text(
                                    'Select gender',
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: AppTheme.gray400,
                                    ),
                                  ),
                                  isExpanded: true,
                                  items: const [
                                    DropdownMenuItem(value: 'Male', child: Text('Male')),
                                    DropdownMenuItem(value: 'Female', child: Text('Female')),
                                    DropdownMenuItem(value: 'Other', child: Text('Other')),
                                    DropdownMenuItem(value: 'Prefer not to say', child: Text('Prefer not to say')),
                                  ],
                                  onChanged: (value) {
                                    setState(() {
                                      _selectedGender = value;
                                    });
                                  },
                                ),
                              ),
                            ).animate(delay: const Duration(milliseconds: 1200))
                                .slideY(begin: 0.3, end: 0)
                                .fadeIn(duration: const Duration(milliseconds: 400)),
                          ],
                        ),
                        
                        const SizedBox(height: 20),
                        
                        AnimatedTextField(
                          label: 'Phone Number',
                          hint: 'Enter your phone number',
                          controller: _phoneController,
                          validator: Validators.validatePhone,
                          keyboardType: TextInputType.phone,
                          prefixIcon: const Icon(Icons.phone_outlined),
                          animationDelay: const Duration(milliseconds: 1400),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        AnimatedTextField(
                          label: 'Profession',
                          hint: 'Enter your profession',
                          controller: _professionController,
                          validator: (value) => Validators.validateRequired(value, 'Profession'),
                          prefixIcon: const Icon(Icons.work_outline),
                          animationDelay: const Duration(milliseconds: 1600),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        AnimatedTextField(
                          label: 'Password',
                          hint: 'Enter your password',
                          controller: _passwordController,
                          validator: Validators.validatePassword,
                          obscureText: _obscurePassword,
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword ? Icons.visibility : Icons.visibility_off,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                          animationDelay: const Duration(milliseconds: 1800),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        AnimatedTextField(
                          label: 'Confirm Password',
                          hint: 'Confirm your password',
                          controller: _confirmPasswordController,
                          validator: _validateConfirmPassword,
                          obscureText: _obscureConfirmPassword,
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureConfirmPassword ? Icons.visibility : Icons.visibility_off,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscureConfirmPassword = !_obscureConfirmPassword;
                              });
                            },
                          ),
                          animationDelay: const Duration(milliseconds: 2000),
                        ),
                        
                        const SizedBox(height: 30),
                        
                        BlocBuilder<AuthBloc, AuthState>(
                          builder: (context, state) {
                            return AnimatedButton(
                              text: 'Create Account',
                              onPressed: () {
                                if (_formKey.currentState!.validate() && _selectedGender != null) {
                                  context.read<AuthBloc>().add(
                                    SignupEvent(
                                      name: _nameController.text.trim(),
                                      email: _emailController.text.trim(),
                                      phone: _phoneController.text.trim(),
                                      password: _passwordController.text,
                                    ),
                                  );
                                } else if (_selectedGender == null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Please select your gender'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              },
                              isLoading: state is AuthLoading,
                              backgroundColor: AppTheme.success,
                              animationDelay: const Duration(milliseconds: 2200),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // FinBot Widget
                  Align(
                    alignment: Alignment.centerRight,
                    child: FinBotWidget(
                      message: AppConstants.signupMessage,
                      size: 80,
                      isAnimated: true,
                    ).animate(delay: const Duration(milliseconds: 2400))
                        .slideX(begin: 0.3, end: 0)
                        .fadeIn(duration: const Duration(milliseconds: 800)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
