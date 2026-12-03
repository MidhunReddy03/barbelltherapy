import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers/providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/repositories/settings_repository.dart';

/// Mandatory login gate for the Render website (`kIsWeb`), authenticating
/// against Supabase PostgreSQL via `/api/sync/connect`.
class WebLoginScreen extends ConsumerStatefulWidget {
  const WebLoginScreen({super.key});

  @override
  ConsumerState<WebLoginScreen> createState() => _WebLoginScreenState();
}

class _WebLoginScreenState extends ConsumerState<WebLoginScreen> {
  final _workspaceCtrl = TextEditingController(text: 'barbell-therapy');
  final _passcodeCtrl = TextEditingController();
  bool _obscure = true;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _workspaceCtrl.dispose();
    _passcodeCtrl.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    final ws = _workspaceCtrl.text.trim();
    final pass = _passcodeCtrl.text.trim();
    if (ws.length < 3) {
      setState(() => _error = 'Gym Sync ID must be at least 3 characters.');
      return;
    }
    if (pass.length < 4) {
      setState(() => _error = 'Passcode must be at least 4 characters.');
      return;
    }

    setState(() {
      _busy = true;
      _error = null;
    });

    try {
      final service = ref.read(cloudSyncServiceProvider);
      final status = await service.connect(
        serverUrl: service.resolveDefaultUrl(),
        workspaceId: ws,
        passcode: pass,
      );
      if (status.version > 0) {
        final settings = ref.read(settingsRepositoryProvider);
        final done = await settings.get(SettingKeys.onboardingComplete);
        if (done != '1') {
          await settings.set(SettingKeys.onboardingComplete, '1');
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = e.toString().replaceFirst('Exception: ', '');
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: SectionCard(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const BarbellCrest(size: 76),
                    const SizedBox(height: 16),
                    Text(
                      'BARBELL THERAPY',
                      style: AppTheme.dsp(
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Owner Portal · Sign in to access your gym',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondaryDark,
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: _workspaceCtrl,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Gym Sync ID',
                        hintText: 'e.g. barbell-therapy',
                        prefixIcon: Icon(Icons.badge_outlined, size: 20),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _passcodeCtrl,
                      obscureText: _obscure,
                      onSubmitted: (_) => _busy ? null : _signIn(),
                      decoration: InputDecoration(
                        labelText: 'Sync Passcode',
                        prefixIcon: const Icon(Icons.lock_outline, size: 20),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscure ? Icons.visibility : Icons.visibility_off,
                          ),
                          onPressed: () => setState(() => _obscure = !_obscure),
                        ),
                      ),
                    ),
                    if (_error != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.statusExpired.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: AppColors.statusExpired.withValues(alpha: 0.4),
                          ),
                        ),
                        child: Text(
                          _error!,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppColors.statusExpired,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                    if (_busy)
                      const CircularProgressIndicator()
                    else
                      PrimaryButton(
                        label: 'Sign In & Sync',
                        icon: Icons.login,
                        expanded: true,
                        height: 52,
                        onPressed: _signIn,
                      ),
                    const SizedBox(height: 14),
                    const Text(
                      'Protected by your Gym Sync ID & Passcode.\nNew workspace? Enter a new ID & Passcode to create one.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11.5,
                        height: 1.4,
                        color: AppColors.textMutedDark,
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
