import 'dart:async';

import 'package:dawwar_app/core/extension/context_extension.dart';
import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:dawwar_app/features/auth/domain/entity/otp_screen_params.dart';
import 'package:dawwar_app/features/auth/domain/entity/request_otp_request.dart';
import 'package:dawwar_app/features/auth/presentation/cubits/login_cubit/login_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ResendButtonBuilder extends StatelessWidget {
  final OtpScreenParams params;

  const ResendButtonBuilder({super.key, required this.params});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listenWhen: (previous, current) => current is RequestOtpError,
      buildWhen: (previous, current) =>
          current is RequestOtpLoading || current is RequestOtpSuccess,
      listener: (context, state) {
        if (state is RequestOtpError) {
          context.showSnackBar(message: state.message);
        }
      },
      builder: (context, state) {
        if (state is RequestOtpLoading) {
          return ResendButton(params: params.empty(), loading: true);
        }
        if (state is RequestOtpSuccess) {
          return ResendButton(params: params);
        }
        return ResendButton(params: params);
      },
    );
  }
}

class ResendButton extends StatefulWidget {
  final OtpScreenParams params;
  final bool loading;

  const ResendButton({super.key,  required this.params, this.loading = false});

  @override
  State<ResendButton> createState() => _ResendButtonState();
}

class _ResendButtonState extends State<ResendButton> {
  late int _secondsRemaining;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _secondsRemaining = widget.params.expiresInSeconds;
    _startTimer();
  }

  String get _formattedTime {
    final minutes = (_secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _secondsRemaining = widget.params.expiresInSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        timer.cancel();
      } else {
        setState(() => _secondsRemaining--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = _secondsRemaining == 0;
    return widget.loading
        ? const CircularProgressIndicator()
        : GestureDetector(
            onTap: isEnabled
                ? () {
                    _startTimer();
                    context.read<LoginCubit>().login(
                      RequestOtpRequest(
                        countryCode: widget.params.countryCode,
                        phoneNumber: widget.params.phoneNumber,
                      ),
                      true,
                    );
                  }
                : null,
            child: Card(
              elevation: isEnabled ? 10 : 0,
              child: Padding(
                padding: const .symmetric(vertical: AppSpacing.s16),
                child: Row(
                  mainAxisAlignment: .center,
                  children: [
                    Padding(
                      padding: const .symmetric(horizontal: 4),
                      child: Text(
                        context.l10n.resendTheCode,
                        style: context.s12.regular,
                      ),
                    ),
                    if (!isEnabled)
                      Text(
                        _formattedTime,
                        style: context.s12.bold.withColor(context.primary),
                      ),
                  ],
                ),
              ),
            ),
          );
  }
}