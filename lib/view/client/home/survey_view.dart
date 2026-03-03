import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yuno/core/constants/app_icons.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/core/routes/app_routes_const.dart';
import 'package:yuno/widgets/button.dart';

/// One survey question with a list of option labels.
class SurveyQuestion {
  const SurveyQuestion({required this.question, required this.options});
  final String question;
  final List<String> options;
}

/// Survey view: 10 questions, progress bar, Step label, options, NEXT / SUBMIT.
class SurveyView extends StatefulWidget {
  const SurveyView({super.key});

  @override
  State<SurveyView> createState() => _SurveyViewState();
}

class _SurveyViewState extends State<SurveyView> {
  static const int totalSteps = 10;

  late final List<SurveyQuestion> _questions;
  final List<int?> _selections = List.filled(totalSteps, null);
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    _questions = _buildQuestions();
  }

  List<SurveyQuestion> _buildQuestions() {
    return [
      const SurveyQuestion(
        question: 'How safe did you feel when you were here?',
        options: ['Not Safe', 'Relatively Safe', 'Pretty Safe', 'Very Safe'],
      ),
      const SurveyQuestion(
        question: 'How would you rate the overall atmosphere?',
        options: ['Poor', 'Fair', 'Good', 'Excellent'],
      ),
      const SurveyQuestion(
        question: 'How satisfied were you with the service?',
        options: [
          'Very Dissatisfied',
          'Dissatisfied',
          'Satisfied',
          'Very Satisfied',
        ],
      ),
      const SurveyQuestion(
        question: 'How likely are you to recommend this place?',
        options: ['Not at all', 'Unlikely', 'Likely', 'Very Likely'],
      ),
      const SurveyQuestion(
        question: 'How was the value for money?',
        options: ['Poor', 'Fair', 'Good', 'Excellent'],
      ),
      const SurveyQuestion(
        question: 'How clean was the venue?',
        options: ['Not Clean', 'Somewhat Clean', 'Clean', 'Very Clean'],
      ),
      const SurveyQuestion(
        question: 'How was the music/entertainment?',
        options: ['Poor', 'Average', 'Good', 'Excellent'],
      ),
      const SurveyQuestion(
        question: 'How comfortable was the seating?',
        options: ['Uncomfortable', 'Okay', 'Comfortable', 'Very Comfortable'],
      ),
      const SurveyQuestion(
        question: 'How would you rate the crowd/vibe?',
        options: ['Poor', 'Fair', 'Good', 'Excellent'],
      ),
      const SurveyQuestion(
        question: 'Overall experience?',
        options: ['Disappointing', 'Average', 'Good', 'Outstanding'],
      ),
    ];
  }

  double get _progress => (_currentStep + 1) / totalSteps;

  bool get _hasSelection => _selections[_currentStep] != null;

  bool get _isLastStep => _currentStep == totalSteps - 1;

  void _onBack() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    } else {
      Navigator.of(context).pop();
    }
  }

  void _onOptionSelected(int index) {
    setState(() => _selections[_currentStep] = index);
  }

  void _onNextOrSubmit() {
    if (!_hasSelection) return;
    if (_isLastStep) {
      showdialog(context);
      // _submit();
    } else {
      setState(() => _currentStep++);
    }
  }

  void _submit() {
    final results = <int, int>{};
    for (var i = 0; i < totalSteps; i++) {
      final s = _selections[i];
      if (s != null) results[i] = s;
    }
    Navigator.of(context).pop(results);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Survey submitted successfully')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = _questions[_currentStep];
    final stepLabel = 'Step ${(_currentStep + 1).toString().padLeft(2, '0')}';

    return Scaffold(
      backgroundColor: AppColor.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: _onBack,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: SvgPicture.asset(
                        AppIcons.back,
                        width: 24,
                        height: 24,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: _progress,
                  minHeight: 7,
                  backgroundColor: AppColor.primary.withValues(alpha: 0.2),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColor.primary,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.refresh, size: 16, color: AppColor.primary),
                  const SizedBox(width: 6),
                  Text(
                    stepLabel,
                    style: const TextStyle(
                      color: AppColor.textPrimary,
                      fontSize: 12,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.36,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Text(
                question.question,
                style: const TextStyle(
                  color: AppColor.textPrimary,
                  fontSize: 24,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.72,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const ClampingScrollPhysics(),
                  itemCount: question.options.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final isSelected = _selections[_currentStep] == index;
                    return _OptionTile(
                      label: question.options[index],
                      isSelected: isSelected,
                      onTap: () => _onOptionSelected(index),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              Button(
                label: _isLastStep ? 'SUBMIT' : 'NEXT',
                onPressed: _hasSelection ? _onNextOrSubmit : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void showdialog(BuildContext context) {
  // Capture router from the survey screen so we can navigate after dialog closes.
  final router = GoRouter.of(context);
  showDialog(
    context: context,
    barrierDismissible: false, // user must tap button
    builder: (dialogContext) {
      return AlertDialog(
        backgroundColor: Colors.white70,
        // title: const Text('Confirm'),
        title: SvgPicture.asset(AppIcons.review),
        content: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: 'Thanks for your review!\n',
            style: TextStyle(
              color: AppColor.textPrimary,
              fontSize: 16,
              fontFamily: 'Inter',
              fontWeight: FontWeight.bold,
              letterSpacing: -0.48,
            ),
            children: [
              TextSpan(
                text: 'Share your feedback with friends?',
                style: TextStyle(
                  color: AppColor.textPrimary,
                  fontSize: 16,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.48,
                ),
              ),
            ],
          ),
        ),

        actions: [
          // TextButton(
          //   onPressed: () => Navigator.pop(context),
          //   child: const Text('Cancel'),
          // ),
          // ElevatedButton(
          //   onPressed: () {
          //     Navigator.pop(context);
          //     // do your action here
          //   },
          //   child: const Text('Yes'),
          // ),
          GestureDetector(
            onTap: () => Navigator.pop(dialogContext),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              decoration: ShapeDecoration(
                color: const Color(0xFF2C3342),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(80),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 10,
                children: [
                  Text(
                    'Share',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.28,
                    ),
                  ),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.pop(dialogContext);
              // Defer navigation to next frame to avoid rebuilding during build.
              WidgetsBinding.instance.addPostFrameCallback((_) {
                router.go(AppRoutesConst.mainHome);
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              decoration: ShapeDecoration(
                color: const Color(0xFF2C3342),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(80),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 10,
                children: [
                  Text(
                    'CLOSE',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.28,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    },
  );
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColor.primary.withValues(alpha: 0.12)
                : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
            border: isSelected
                ? Border.all(color: AppColor.primary, width: 2)
                : null,
          ),
          child: Text(
            label,
            style: TextStyle(
              color: AppColor.textPrimary,
              fontSize: 16,
              fontFamily: 'Inter',
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              letterSpacing: -0.48,
            ),
          ),
        ),
      ),
    );
  }
}
