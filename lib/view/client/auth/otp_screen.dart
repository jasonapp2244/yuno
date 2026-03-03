import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/core/routes/app_routes_const.dart';
import 'package:yuno/view/client/auth/details_view.dart';
import 'package:yuno/widgets/button.dart';

class _OtpPasteFormatter extends TextInputFormatter {
  _OtpPasteFormatter(this.index, this.onPaste);

  final int index;
  final ValueChanged<String> onPaste;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digitsOnly = newValue.text.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.length > 1) {
      onPaste(digitsOnly);
      final text = digitsOnly.isNotEmpty ? digitsOnly[0] : '';
      return TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    }
    if (digitsOnly.length <= 1) {
      return TextEditingValue(
        text: digitsOnly,
        selection: TextSelection.collapsed(offset: digitsOnly.length),
      );
    }
    return newValue;
  }
}

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const int _otpLength = 6;
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(_otpLength, (_) => TextEditingController());
    _focusNodes = List.generate(_otpLength, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onOtpChanged(int index, String value) {
    if (value.length == 1) {
      if (index < _otpLength - 1) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
      }
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  void _onOtpPaste(int index, String pasted) {
    final digits = pasted.replaceAll(RegExp(r'\D'), '').split('');
    for (var i = 0; i < digits.length && index + i < _otpLength; i++) {
      _controllers[index + i].text = digits[i];
    }
    final lastFilled = (index + digits.length - 1).clamp(0, _otpLength - 1);
    _focusNodes[lastFilled].requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text(
                'Verify Your Account',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 30,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                  letterSpacing: -1.50,
                ),
              ),
              Text(
                'Enter the 6-digit code sent to your email/phone.',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.36,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_otpLength * 2 - 1, (i) {
                  if (i.isOdd) {
                    return const SizedBox(width: 8);
                  }
                  final index = i ~/ 2;
                  return Expanded(
                    child: _OtpField(
                      index: index,
                      controller: _controllers[index],
                      focusNode: _focusNodes[index],
                      onChanged: (v) => _onOtpChanged(index, v),
                      onPaste: (v) => _onOtpPaste(index, v),
                    ),
                  );
                }),
              ),
              Spacer(),
              Button(
                label: "Verify",
                onPressed: () {
                  // Navigator.pushReplacement(
                  //   context,
                  //   MaterialPageRoute(builder: (_) => DetailsView()),
                  // );
                  context.pushReplacement(AppRoutesConst.details);
                },
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

class _OtpField extends StatelessWidget {
  const _OtpField({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.onPaste,
    required this.index,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onPaste;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColor.primary.withValues(alpha: 0.4),
          width: 1,
        ),
        color: AppColor.white,
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextFormField(
          controller: controller,
          focusNode: focusNode,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          cursorColor: AppColor.primary,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          decoration: const InputDecoration(
            border: InputBorder.none,
            counterText: '',
            contentPadding: EdgeInsets.zero,
          ),
          inputFormatters: [_OtpPasteFormatter(index, onPaste)],
          onChanged: onChanged,
          onTap: () => controller.selection = TextSelection(
            baseOffset: 0,
            extentOffset: controller.text.length,
          ),
        ),
      ),
    );
  }
}
