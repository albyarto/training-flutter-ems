import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../di/injection.dart';
import '../bloc/profile_bloc.dart';
import '../widgets/profile_form.dart';
import '../widgets/profile_summary_card.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  bool _didPrefill = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProfileBloc>()..add(const ProfileStarted()),
      child: BlocConsumer<ProfileBloc, ProfileState>(
        listenWhen: (previous, current) => current is ProfileActionSuccess,
        listener: (context, state) {
          if (state case ProfileActionSuccess(:final message)) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(message)),
            );
          }
        },
        builder: (context, state) {
          final bloc = context.read<ProfileBloc>();
          final profile = state.maybeProfile;

          if (profile == null) _didPrefill = false;

          if (!_didPrefill && profile != null) {
            _didPrefill = true;
            _nameController.text = profile.name;
            _emailController.text = profile.email;
            _phoneController.text = profile.phone;
          }

          final isBusy = state is ProfileLoading || state is ProfileSaving;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Profile (Hive + Clean Arch)'),
              actions: [
                IconButton(
                  tooltip: 'Force refresh (Remote -> cache)',
                  onPressed: isBusy
                      ? null
                      : () => bloc.add(const ProfileRefreshRequested()),
                  icon: const Icon(Icons.refresh),
                ),
              ],
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ProfileSummaryCard(profile: profile),
                  const SizedBox(height: 12),
                  if (state is ProfileFailureState) ...[
                    Card(
                      color: Theme.of(context).colorScheme.errorContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(state.failure.message),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (state is ProfileLoading) ...[
                    const Center(child: CircularProgressIndicator()),
                    const SizedBox(height: 12),
                  ],
                  ProfileForm(
                    nameController: _nameController,
                    emailController: _emailController,
                    phoneController: _phoneController,
                    isBusy: isBusy,
                    onSave: () {
                      bloc.add(
                        ProfileSaveRequested(
                          name: _nameController.text.trim(),
                          email: _emailController.text.trim(),
                          phone: _phoneController.text.trim(),
                        ),
                      );
                    },
                    onClear: () => bloc.add(const ProfileClearRequested()),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
