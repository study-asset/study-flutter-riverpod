import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Provider
import 'package:study_flutter_riverpod/provider/name_provider.dart';

// Widgets
import 'package:study_flutter_riverpod/shared/custom_appbar.dart';

class NameScreen extends ConsumerWidget {
  const NameScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(nameProvider);

    return Scaffold(
      appBar: CustomAppbar(title: 'Name'),
      body: Center(child: Text(name)),
    );
  }
}
