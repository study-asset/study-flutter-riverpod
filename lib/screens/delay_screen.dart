import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Provider
import 'package:study_flutter_riverpod/provider/delay_provider.dart';

// Widgets
import 'package:study_flutter_riverpod/shared/custom_appbar.dart';

class DelayScreen extends ConsumerWidget {
  const DelayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncValue = ref.watch(delayProvider);

    return Scaffold(
      appBar: CustomAppbar(title: 'Delay'),
      body: asyncValue.when(
        data: (message) => Center(child: Text(message)),
        error: (err, stack) => Center(child: Text("Error!")),
        loading: () => Center(child: const CircularProgressIndicator()),
      ),
    );
  }
}
