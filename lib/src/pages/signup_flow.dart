import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

import '../widgets/actions/ds_button.dart';
import '../widgets/display/ds_avatar.dart';
import '../widgets/display/ds_badge.dart';
import '../widgets/display/ds_card.dart';
import '../widgets/feedback/ds_banner.dart';
import '../widgets/inputs/ds_text_field.dart';

/// A small registration flow with editable details, review, and completion.
@MorphixPage(category: 'Flows', tags: ['morphix:flow'])
class SignupFlow extends StatefulWidget {
  const SignupFlow({super.key});

  @override
  State<SignupFlow> createState() => _SignupFlowState();
}

class _SignupFlowState extends State<SignupFlow> {
  String _name = '';
  String _email = '';
  String? _nameError;
  String? _emailError;
  bool _reviewing = false;
  bool _complete = false;

  void _continue() {
    setState(() {
      _nameError = _name.trim().isEmpty ? 'Enter your name' : null;
      _emailError = _email.contains('@') ? null : 'Enter a valid email';
      _reviewing = _nameError == null && _emailError == null;
    });
  }

  void _reset() {
    setState(() {
      _name = '';
      _email = '';
      _nameError = null;
      _emailError = null;
      _reviewing = false;
      _complete = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create your account')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: _complete
                ? _completion
                : _reviewing
                ? _review
                : _details,
          ),
        ),
      ),
    );
  }

  Widget get _details => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'Step 1 of 2 · Your details',
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      const SizedBox(height: 16),
      const DsBanner(
        message: 'Enter your name and email to get started.',
        kind: DsBannerKind.info,
      ),
      const SizedBox(height: 20),
      DsTextField(
        label: 'Full name',
        hint: 'Ana Souza',
        errorText: _nameError,
        onChanged: (value) => setState(() {
          _name = value;
          _nameError = null;
        }),
      ),
      const SizedBox(height: 16),
      DsTextField(
        label: 'Email',
        hint: 'ana@example.com',
        errorText: _emailError,
        onChanged: (value) => setState(() {
          _email = value;
          _emailError = null;
        }),
      ),
      const SizedBox(height: 20),
      DsButton(
        label: 'Continue',
        onPressed: _continue,
        icon: Icons.arrow_forward,
      ),
    ],
  );

  Widget get _review => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'Review your details',
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      const SizedBox(height: 16),
      DsCard(
        title: 'Step 2 of 2 · Review details',
        child: Row(
          children: [
            DsAvatar(name: _name, size: DsAvatarSize.large),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_name, style: Theme.of(context).textTheme.titleMedium),
                  Text(_email),
                  const SizedBox(height: 8),
                  const DsBadge(
                    label: 'Ready to create',
                    tone: DsBadgeTone.success,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 20),
      DsButton(
        label: 'Create account',
        icon: Icons.person_add_alt_1,
        onPressed: () => setState(() => _complete = true),
      ),
      const SizedBox(height: 8),
      DsButton(
        label: 'Edit details',
        variant: DsButtonVariant.secondary,
        onPressed: () => setState(() => _reviewing = false),
      ),
    ],
  );

  Widget get _completion => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      const DsBanner(
        message: 'Your account is ready. Welcome!',
        kind: DsBannerKind.success,
        icon: Icons.check_circle_outline,
      ),
      const SizedBox(height: 20),
      DsButton(label: 'Start again', onPressed: _reset),
    ],
  );
}
