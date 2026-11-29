import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_theme.dart' show AppTheme;
import '../../../../features/shared/presentation/widgets/energy_widgets.dart';
import '../../../../features/shared/presentation/widgets/ui_components_export.dart';
import '../providers/auth_providers.dart' show authNotifierProvider;

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  bool _isSignUp = false;
  bool _obscurePassword = true;
  String? _emailError;
  String? _passwordError;
  String? _nameError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _toggleMode() {
    setState(() {
      _isSignUp = !_isSignUp;
      _emailError = null;
      _passwordError = null;
      _nameError = null;
    });
  }

  Future<void> _submit() async {
    setState(() {
      _emailError = null;
      _passwordError = null;
      _nameError = null;
    });

    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final name = _nameController.text.trim();

    bool hasError = false;

    if (email.isEmpty || !email.contains('@')) {
      setState(() => _emailError = 'Please enter a valid email');
      hasError = true;
    }

    if (password.length < 6) {
      setState(() => _passwordError = 'Password must be at least 6 characters');
      hasError = true;
    }

    if (_isSignUp && name.isEmpty) {
      setState(() => _nameError = 'Enter your name');
      hasError = true;
    }

    if (hasError) return;

    final notifier = ref.read(authNotifierProvider.notifier);
    final error = _isSignUp
        ? await notifier.signUp(email: email, password: password, name: name)
        : await notifier.signIn(email: email, password: password);
    if (error != null) {
      setState(() => _emailError = error);
    } else {
      if (mounted) context.goNamed('dashboard');
    }
  }

  Future<void> _tryDemo() async {
    final notifier = ref.read(authNotifierProvider.notifier);
    final error = await notifier.demoSignIn();
    if (error != null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error)),
        );
      }
    } else {
      if (mounted) context.goNamed('dashboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark ? AppTheme.arenaGradient : null,
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.space4,
                vertical: AppTheme.space6,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Hero Emblem & Brand
                    EnergyEntrance(
                      child: Column(
                        children: [
                          PulseGlow(
                            borderRadius: BorderRadius.circular(AppTheme.radiusXl),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(AppTheme.radiusXl),
                              child: Image.asset(
                                'assets/images/logo.png',
                                width: 84,
                                height: 84,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  width: 84,
                                  height: 84,
                                  decoration: BoxDecoration(
                                    gradient: AppTheme.voltGradient,
                                    borderRadius: BorderRadius.circular(AppTheme.radiusXl),
                                  ),
                                  child: const Icon(
                                    Icons.bolt_rounded,
                                    size: 44,
                                    color: AppTheme.darkBackground,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: AppTheme.space4),
                          Text(
                            'ArcFit',
                            style: AppTheme.display(
                              54,
                              color: theme.colorScheme.onSurface,
                              letterSpacing: 3.0,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _isSignUp
                                ? 'FORGE YOUR LEGACY'
                                : 'UNLEASH YOUR POTENTIAL',
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2.8,
                              color: isDark ? AppTheme.volt : AppTheme.voltInk,
                            ),
                          ),
                          const SizedBox(height: AppTheme.space2),
                          Text(
                            _isSignUp
                                ? 'Create your athlete profile and start dominating.'
                                : 'Step back into the arena. Every rep counts.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppTheme.space6),

                    // Form Card
                    EnergyEntrance(
                      index: 1,
                      child: DataCard(
                        borderColor: isDark
                            ? AppTheme.volt.withValues(alpha: 0.22)
                            : theme.colorScheme.outlineVariant,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (_isSignUp) ...[
                              TextFormField(
                                controller: _nameController,
                                textCapitalization: TextCapitalization.words,
                                decoration: InputDecoration(
                                  labelText: 'Full Name',
                                  prefixIcon: Icon(
                                    Icons.person_outline_rounded,
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                  errorText: _nameError,
                                ),
                                onChanged: (_) => setState(() => _nameError = null),
                              ),
                              const SizedBox(height: AppTheme.space4),
                            ],
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: _isSignUp
                                  ? TextInputAction.next
                                  : TextInputAction.done,
                              decoration: InputDecoration(
                                labelText: 'Email',
                                prefixIcon: Icon(
                                  Icons.email_outlined,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                                errorText: _emailError,
                              ),
                              onChanged: (_) => setState(() => _emailError = null),
                              onFieldSubmitted: (_) => _submit(),
                            ),
                            const SizedBox(height: AppTheme.space4),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              textInputAction: TextInputAction.done,
                              decoration: InputDecoration(
                                labelText: 'Password',
                                prefixIcon: Icon(
                                  Icons.lock_outline_rounded,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                  onPressed: () => setState(
                                    () => _obscurePassword = !_obscurePassword,
                                  ),
                                ),
                                errorText: _passwordError,
                              ),
                              onChanged: (_) => setState(() => _passwordError = null),
                              onFieldSubmitted: (_) => _submit(),
                            ),
                            const SizedBox(height: AppTheme.space5),

                            // Primary Action
                            VoltButton(
                              label: _isSignUp ? 'Create Account' : 'Sign In',
                              icon: Icons.flash_on_rounded,
                              pulse: true,
                              onPressed: _submit,
                            ),
                            const SizedBox(height: AppTheme.space3),

                            // Demo Account
                            OutlinedButton.icon(
                              onPressed: _tryDemo,
                              icon: const Icon(Icons.bolt_rounded, size: 20),
                              label: const Text('Try Demo Account'),
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size(double.infinity, 52),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                                ),
                                foregroundColor: isDark ? AppTheme.volt : AppTheme.onBackground,
                                side: BorderSide(
                                  color: (isDark ? AppTheme.volt : AppTheme.onBackground)
                                      .withValues(alpha: 0.5),
                                  width: 1.5,
                                ),
                              ),
                            ),
                            const SizedBox(height: AppTheme.space4),

                            // Toggle Mode
                            Wrap(
                              alignment: WrapAlignment.center,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  _isSignUp
                                      ? 'Already have an account? '
                                      : 'New to ArcFit? ',
                                  style: GoogleFonts.inter(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                TextButton(
                                  onPressed: _toggleMode,
                                  child: Text(_isSignUp ? 'Sign In' : 'Create Account'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppTheme.space6),

                    // Footer
                    Text(
                      'NO EXCUSES · JUST RESULTS',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2.0,
                        color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
                      ),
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
