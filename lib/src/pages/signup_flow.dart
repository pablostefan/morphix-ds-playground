import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

import '../widgets/actions/ds_button.dart';
import '../widgets/display/ds_avatar.dart';
import '../widgets/display/ds_badge.dart';
import '../widgets/display/ds_card.dart';
import '../widgets/feedback/ds_banner.dart';
import '../widgets/inputs/ds_text_field.dart';

/// A small registration flow with editable details, review, and completion.
@MorphixPage(category: 'Flows', tags: ['morphix:flow'], auto: false)
class SignupFlow extends StatefulWidget {
  const SignupFlow({super.key}) : _step = _SignupStep.details;

  /// Abre direto na revisão, com dados fictícios.
  const SignupFlow.review({super.key}) : _step = _SignupStep.review;

  /// Abre direto na conclusão.
  const SignupFlow.done({super.key}) : _step = _SignupStep.done;

  final _SignupStep _step;

  @override
  State<SignupFlow> createState() => _SignupFlowState();
}

enum _SignupStep { details, review, done }

class _SignupFlowState extends State<SignupFlow> {
  late String _name = widget._step == _SignupStep.details ? '' : 'Ana Souza';
  late String _email = widget._step == _SignupStep.details
      ? ''
      : 'ana@example.com';
  String? _nameError;
  String? _emailError;
  late bool _reviewing = widget._step == _SignupStep.review;
  late bool _complete = widget._step == _SignupStep.done;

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
      Text('Your details', style: Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height: 16),
      const DsBanner(
        message: 'Create an account to keep your orders in one place.',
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
        title: 'Account profile',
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
