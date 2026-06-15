import 'package:flutter/material.dart';
import '../../state/eligibility_state.dart';
import '../../state/eligibility_state_notifier.dart';

/// Widget that displays an eligibility summary card.
///
/// Shows the eligibility status, credit score comparison, and message.
/// Handles loading, success, and error states via [ValueListenableBuilder].
class EligibilitySummaryCard extends StatelessWidget {
  /// The notifier providing eligibility state.
  final EligibilityStateNotifier notifier;

  /// Creates an [EligibilitySummaryCard] with the given [notifier].
  const EligibilitySummaryCard({required this.notifier, super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<EligibilityState>(
      valueListenable: notifier,
      builder: (context, state, child) {
        return Card(
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: _buildContent(context, state),
          ),
        );
      },
    );
  }

  /// Builds the content based on the current state.
  Widget _buildContent(BuildContext context, EligibilityState state) {
    if (state is EligibilityStateInitial) {
      return const SizedBox.shrink();
    }

    if (state is EligibilityStateLoading) {
      return _buildLoading();
    }

    if (state is EligibilityStateSuccess) {
      return _buildSuccess(context, state);
    }

    if (state is EligibilityStateError) {
      return _buildError(context, state);
    }

    return const SizedBox.shrink();
  }

  /// Builds the loading state widget.
  Widget _buildLoading() {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: CircularProgressIndicator(),
    );
  }

  /// Builds the success state widget.
  Widget _buildSuccess(BuildContext context, EligibilityStateSuccess state) {
    final summary = state.summary;
    final scoreGap = summary.applicantScore - summary.minimumCreditScore;
    final statusColor = summary.eligible ? Colors.green : Colors.red;
    final statusIcon = summary.eligible ? Icons.check_circle : Icons.cancel;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(statusIcon, color: statusColor, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                summary.eligible ? 'Eligible' : 'Not Eligible',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: statusColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(summary.message, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildScoreRow(
                'Your Credit Score',
                summary.applicantScore.toString(),
                context,
              ),
              const SizedBox(height: 8),
              _buildScoreRow(
                'Minimum Required',
                summary.minimumCreditScore.toString(),
                context,
              ),
              const SizedBox(height: 8),
              _buildScoreRow(
                'Difference',
                '${scoreGap >= 0 ? '+' : ''}$scoreGap',
                context,
                color: scoreGap >= 0 ? Colors.green : Colors.red,
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Builds a score row for display.
  Widget _buildScoreRow(
    String label,
    String value,
    BuildContext context, {
    Color? color,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        Text(
          value,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  /// Builds the error state widget.
  Widget _buildError(BuildContext context, EligibilityStateError state) {
    return Row(
      children: [
        const Icon(Icons.error_outline, color: Colors.red, size: 28),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Error',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(state.message, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}
