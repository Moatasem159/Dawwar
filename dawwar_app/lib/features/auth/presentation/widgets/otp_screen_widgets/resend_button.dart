import 'dart:async';

import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:dawwar_app/features/auth/domain/entity/otp_screen_params.dart';
import 'package:material_ui/material_ui.dart';

// class ResendButtonBuilder extends StatelessWidget {
//   final OtpScreenParams params;
//   const ResendButtonBuilder({super.key, required this.params});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<SignupOtpCubit, SignupOtpState>(
//       buildWhen: (previous, current) =>
//       current is SendSignupOtpSuccess ||
//           current is SendSignupOtpLoading ||
//           current is SendSignupOtpError,
//       builder: (context, state) {
//         if (state is SendSignupOtpLoading) {
//           return const Center(
//             heightFactor: 1.85,
//             child: CircularProgressIndicator(),
//           );
//         }
//         if (state is SendSignupOtpSuccess) {
//           return ResendButton(
//             params: params,
//             expireInSeconds: state.data.expiresInSeconds,
//           );
//         }
//         return ResendButton(params: params, expireInSeconds: 0);
//       },
//     );
//   }
// }

class ResendButton extends StatefulWidget {
  final OtpScreenParams params;
  final int expireInSeconds;

  const ResendButton({
    super.key,
    required this.params,
    required this.expireInSeconds,
  });

  @override
  State<ResendButton> createState() => _ResendButtonState();
}

class _ResendButtonState extends State<ResendButton> {
  late int _secondsRemaining;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _secondsRemaining = widget.expireInSeconds;
    _startTimer();
  }

  String get _formattedTime {
    final minutes = (_secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _secondsRemaining = widget.expireInSeconds);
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
    return GestureDetector(
      onTap: isEnabled
          ? () {
              _startTimer();
              // context.read<SignupOtpCubit>().sendOtp(
              //   SendOtpRequest(
              //     countryCode: widget.params.countryCode,
              //     phoneNumber: widget.params.phoneNumber,
              //   ),
              //   true,
              // );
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