import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Provider
import 'package:study_flutter_riverpod/provider/count_provider.dart';

// Widgets
import 'package:study_flutter_riverpod/shared/custom_appbar.dart';

class CountScreen extends ConsumerWidget {
  const CountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final countState = ref.watch(countProvider);

    return Scaffold(
      appBar: CustomAppbar(title: 'Count'),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("${countState.count}", style: TextStyle(fontSize: 30)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 1,
              children: [
                OutlinedButton(
                  onPressed: () => increase(ref),
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0),
                    ),
                  ),
                  child: const Text("+"),
                ),
                OutlinedButton(
                  onPressed: () => decrease(ref),
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0),
                    ),
                  ),
                  child: const Text("-"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void increase(WidgetRef ref) {
    ref.read(countProvider.notifier).increase();
  }

  void decrease(WidgetRef ref) {
    ref.read(countProvider.notifier).decrease();
  }
}
