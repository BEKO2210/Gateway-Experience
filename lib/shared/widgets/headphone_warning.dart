import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import '../services/headphone_service.dart';

/// Widget that shows a warning banner when headphones are not connected.
/// Binaural beats only work with stereo headphones.
class HeadphoneWarning extends StatefulWidget {
  final HeadphoneService headphoneService;

  const HeadphoneWarning({
    super.key,
    required this.headphoneService,
  });

  @override
  State<HeadphoneWarning> createState() => _HeadphoneWarningState();
}

class _HeadphoneWarningState extends State<HeadphoneWarning> {
  bool _isConnected = true; // Assume connected initially

  @override
  void initState() {
    super.initState();
    _checkInitialState();
    _listenToChanges();
  }

  Future<void> _checkInitialState() async {
    final connected = await widget.headphoneService.checkHeadphones();
    if (mounted) {
      setState(() => _isConnected = connected);
    }
  }

  void _listenToChanges() {
    widget.headphoneService.isConnectedStream.listen((connected) {
      if (mounted) {
        setState(() => _isConnected = connected);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isConnected) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: colorScheme.errorContainer,
      child: Row(
        children: [
          Icon(
            Icons.headset_off,
            color: colorScheme.onErrorContainer,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              l10n.headphonesRequired,
              style: TextStyle(
                color: colorScheme.onErrorContainer,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
