import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

enum _VoiceState { idle, listening, processing, completed }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _motionController;
  _VoiceState _voiceState = _VoiceState.idle;

  static const Map<_VoiceState, _ConversationCopy> _copy = {
    _VoiceState.idle: _ConversationCopy(
      label: 'Idle',
      prompt: 'Tap to talk to BoxOS',
      transcript: 'Try: "What is low in stock today?"',
      responseTitle: 'Ready for merchant operations',
      responseBody:
          'Ask BoxOS to check inventory, update stock, summarize sales, or prepare a restock list.',
      actionLabel: 'Start voice',
      icon: Icons.mic_none_rounded,
    ),
    _VoiceState.listening: _ConversationCopy(
      label: 'Listening',
      prompt: 'Listening...',
      transcript:
          'Show low-stock items and suggest what to reorder before 7 PM.',
      responseTitle: 'Capturing your request',
      responseBody:
          'BoxOS is listening for item names, quantities, time windows, and store actions.',
      actionLabel: 'Listening live',
      icon: Icons.mic_rounded,
    ),
    _VoiceState.processing: _ConversationCopy(
      label: 'Processing',
      prompt: 'Thinking through store data',
      transcript:
          'Checking inventory movement, alerts, and today\'s sales rhythm.',
      responseTitle: 'Analyzing operations',
      responseBody:
          'Matching fast-moving items with low-stock alerts and recent voice updates.',
      actionLabel: 'Processing',
      icon: Icons.auto_awesome_rounded,
    ),
    _VoiceState.completed: _ConversationCopy(
      label: 'Completed',
      prompt: 'Action plan ready',
      transcript:
          'Low stock: Chips, Amul Milk, Coke 500ml. Prepare evening restock.',
      responseTitle: 'Suggested action',
      responseBody:
          'Restock 24 chips packets, 18 milk packets, and 12 Coke bottles. Chips need priority before evening rush.',
      actionLabel: 'Apply mock update',
      icon: Icons.check_rounded,
    ),
  };

  @override
  void initState() {
    super.initState();
    _motionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
  }

  @override
  void dispose() {
    _motionController.dispose();
    super.dispose();
  }

  void _advanceVoiceState() {
    setState(() {
      _voiceState =
          _VoiceState.values[(_VoiceState.values.indexOf(_voiceState) + 1) %
              _VoiceState.values.length];
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final size = MediaQuery.sizeOf(context);
    final viewPadding = MediaQuery.viewPaddingOf(context);
    final spacingScale = (size.height / 780).clamp(0.72, 1.0).toDouble();
    final horizontalPadding = size.width < 360 ? 16.0 : 24.0;
    final bottomNavReserve = 104.0 + viewPadding.bottom;
    final copy = _copy[_voiceState]!;

    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? const [
                    Color(0xFF0E0E0E),
                    Color(0xFF12160E),
                    Color(0xFF090909),
                  ]
                : const [
                    Color(0xFFF9FAF3),
                    Color(0xFFF1F5E4),
                    Color(0xFFF7F7F5),
                  ],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  22 * spacingScale,
                  horizontalPadding,
                  bottomNavReserve,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: (constraints.maxHeight - bottomNavReserve).clamp(
                      0.0,
                      double.infinity,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _Header(copy: copy, spacingScale: spacingScale),
                      SizedBox(height: 22 * spacingScale),
                      _VoiceStage(
                        state: _voiceState,
                        copy: copy,
                        animation: _motionController,
                        spacingScale: spacingScale,
                        onTap: _advanceVoiceState,
                      ),
                      SizedBox(height: 20 * spacingScale),
                      _TranscriptCard(copy: copy, state: _voiceState),
                      SizedBox(height: 16 * spacingScale),
                      _AiActionCard(copy: copy, state: _voiceState),
                      SizedBox(height: 16 * spacingScale),
                      _ConversationExamples(onSelect: _advanceVoiceState),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.copy, required this.spacingScale});

  final _ConversationCopy copy;
  final double spacingScale;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'BoxOS Voice',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Talk to your store',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontSize: 34,
                  height: 1.04,
                  letterSpacing: 0,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 10 * spacingScale),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 260),
                child: Text(
                  copy.prompt,
                  key: ValueKey(copy.prompt),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.42,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        _StatePill(label: copy.label, isDark: isDark),
      ],
    );
  }
}

class _VoiceStage extends StatelessWidget {
  const _VoiceStage({
    required this.state,
    required this.copy,
    required this.animation,
    required this.spacingScale,
    required this.onTap,
  });

  final _VoiceState state;
  final _ConversationCopy copy;
  final Animation<double> animation;
  final double spacingScale;
  final VoidCallback onTap;

  bool get _isActive => state != _VoiceState.idle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final screenHeight = MediaQuery.sizeOf(context).height;

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        final shellSize = availableWidth < 252
            ? availableWidth
            : availableWidth.clamp(252.0, 330.0).toDouble();
        final heightCap = (screenHeight * 0.39).clamp(230.0, 330.0).toDouble();
        final visualSize = math.min(shellSize, heightCap);
        final micSize = (visualSize * 0.48).clamp(112.0, 158.0).toDouble();
        final centerSize = (micSize * 0.54).clamp(58.0, 82.0).toDouble();

        return AnimatedBuilder(
          animation: animation,
          builder: (context, child) {
            final t = animation.value;
            final breath = _isActive
                ? (0.5 + (math.sin(t * math.pi * 2) + 1) * 0.5)
                : 0.35;
            final lift = _isActive ? math.sin(t * math.pi * 2) * 3 : 0.0;

            return Column(
              children: [
                Transform.translate(
                  offset: Offset(0, lift),
                  child: GestureDetector(
                    onTap: onTap,
                    child: SizedBox.square(
                      dimension: visualSize,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          _BreathingHalo(
                            size: visualSize,
                            intensity: breath,
                            isDark: isDark,
                          ),
                          _WaveformRing(
                            size: visualSize * 0.92,
                            animationValue: t,
                            active: _isActive,
                          ),
                          Container(
                            width: micSize,
                            height: micSize,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  AppColors.primary,
                                  Color(0xFFA9CE17),
                                  AppColors.primary,
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withValues(
                                    alpha: 0.26 + (breath * 0.24),
                                  ),
                                  blurRadius: 42 + (breath * 26),
                                  spreadRadius: 4 + (breath * 4),
                                ),
                                BoxShadow(
                                  color: Colors.black.withValues(
                                    alpha: isDark ? 0.48 : 0.14,
                                  ),
                                  blurRadius: 34,
                                  offset: const Offset(0, 22),
                                ),
                                BoxShadow(
                                  color: Colors.white.withValues(
                                    alpha: isDark ? 0.08 : 0.72,
                                  ),
                                  blurRadius: 18,
                                  offset: const Offset(-10, -12),
                                ),
                              ],
                            ),
                            child: Center(
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 260),
                                width: centerSize,
                                height: centerSize,
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.92),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.white.withValues(
                                        alpha: 0.18,
                                      ),
                                      blurRadius: 16,
                                      offset: const Offset(-5, -7),
                                    ),
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.34,
                                      ),
                                      blurRadius: 18,
                                      offset: const Offset(8, 10),
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  copy.icon,
                                  size: centerSize * 0.48,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 8 * spacingScale),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 240),
                  child: Text(
                    copy.prompt,
                    key: ValueKey('${state.name}-prompt'),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0,
                    ),
                  ),
                ),
                SizedBox(height: 6 * spacingScale),
                Text(
                  'Tap the mic to cycle demo voice states',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: 12,
                    letterSpacing: 0,
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _BreathingHalo extends StatelessWidget {
  const _BreathingHalo({
    required this.size,
    required this.intensity,
    required this.isDark,
  });

  final double size;
  final double intensity;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            AppColors.primary.withValues(alpha: 0.14 + intensity * 0.16),
            AppColors.primary.withValues(alpha: 0.06 + intensity * 0.08),
            Colors.transparent,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: isDark ? 0.14 : 0.18),
            blurRadius: 34 + intensity * 22,
            spreadRadius: 2,
          ),
        ],
      ),
    );
  }
}

class _WaveformRing extends StatelessWidget {
  const _WaveformRing({
    required this.size,
    required this.animationValue,
    required this.active,
  });

  final double size;
  final double animationValue;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final bars = List<Widget>.generate(28, (index) {
      final angle = (math.pi * 2 / 28) * index;
      final wave = active
          ? (math.sin(animationValue * math.pi * 2 + index * 0.78) + 1) * 0.5
          : 0.18;
      final height = 10 + wave * 22;

      return Transform.rotate(
        angle: angle,
        child: Align(
          alignment: Alignment.topCenter,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 3.4,
            height: height,
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(
                alpha: active ? 0.38 + wave * 0.5 : 0.22,
              ),
              borderRadius: BorderRadius.circular(99),
            ),
          ),
        ),
      );
    });

    return SizedBox.square(
      dimension: size,
      child: Stack(alignment: Alignment.center, children: bars),
    );
  }
}

class _TranscriptCard extends StatelessWidget {
  const _TranscriptCard({required this.copy, required this.state});

  final _ConversationCopy copy;
  final _VoiceState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 260),
      padding: const EdgeInsets.all(20),
      decoration: _surfaceDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.record_voice_over_rounded,
                color: AppColors.primary,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  state == _VoiceState.idle ? 'Try saying' : 'Live transcript',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 260),
            child: Text(
              copy.transcript,
              key: ValueKey(copy.transcript),
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 17,
                height: 1.42,
                fontWeight: FontWeight.w600,
                letterSpacing: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AiActionCard extends StatelessWidget {
  const _AiActionCard({required this.copy, required this.state});

  final _ConversationCopy copy;
  final _VoiceState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isComplete = state == _VoiceState.completed;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _surfaceDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  isComplete
                      ? Icons.task_alt_rounded
                      : Icons.auto_awesome_rounded,
                  color: AppColors.primary,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      copy.responseTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'BoxOS assistant',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 12,
                        letterSpacing: 0,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 260),
            child: Text(
              copy.responseBody,
              key: ValueKey(copy.responseBody),
              style: theme.textTheme.bodyMedium?.copyWith(
                height: 1.48,
                letterSpacing: 0,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(
                  alpha: isComplete ? 1 : 0.14,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                copy.actionLabel,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: isComplete ? Colors.black : AppColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ConversationExamples extends StatelessWidget {
  const _ConversationExamples({required this.onSelect});

  final VoidCallback onSelect;

  static const List<String> _examples = [
    'Add 12 Maggi packets',
    'What should I reorder?',
    'Show today\'s fast movers',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Mock conversations',
          style: theme.textTheme.bodyMedium?.copyWith(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            letterSpacing: 0,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: _examples.map((example) {
            return InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: onSelect,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: _softChipDecoration(context),
                child: Text(
                  example,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _StatePill extends StatelessWidget {
  const _StatePill({required this.label, required this.isDark});

  final String label;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: _softChipDecoration(context),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.6),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: isDark ? Colors.white : Colors.black,
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 0,
            ),
          ),
        ],
      ),
    );
  }
}

class _ConversationCopy {
  const _ConversationCopy({
    required this.label,
    required this.prompt,
    required this.transcript,
    required this.responseTitle,
    required this.responseBody,
    required this.actionLabel,
    required this.icon,
  });

  final String label;
  final String prompt;
  final String transcript;
  final String responseTitle;
  final String responseBody;
  final String actionLabel;
  final IconData icon;
}

BoxDecoration _softChipDecoration(BuildContext context) {
  final theme = Theme.of(context);
  final isDark = theme.brightness == Brightness.dark;

  return BoxDecoration(
    color: isDark
        ? Colors.white.withValues(alpha: 0.055)
        : Colors.white.withValues(alpha: 0.72),
    borderRadius: BorderRadius.circular(18),
    border: Border.all(
      color: isDark
          ? Colors.white.withValues(alpha: 0.08)
          : Colors.black.withValues(alpha: 0.04),
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: isDark ? 0.22 : 0.06),
        blurRadius: 18,
        offset: const Offset(0, 10),
      ),
    ],
  );
}

BoxDecoration _surfaceDecoration(BuildContext context, {double radius = 30}) {
  final theme = Theme.of(context);
  final isDark = theme.brightness == Brightness.dark;

  return BoxDecoration(
    color: isDark
        ? Colors.white.withValues(alpha: 0.055)
        : Colors.white.withValues(alpha: 0.9),
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(
      color: isDark
          ? Colors.white.withValues(alpha: 0.08)
          : Colors.white.withValues(alpha: 0.95),
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: isDark ? 0.34 : 0.08),
        blurRadius: 28,
        offset: const Offset(0, 18),
      ),
      BoxShadow(
        color: Colors.white.withValues(alpha: isDark ? 0.03 : 0.78),
        blurRadius: 16,
        offset: const Offset(-8, -10),
      ),
    ],
  );
}
