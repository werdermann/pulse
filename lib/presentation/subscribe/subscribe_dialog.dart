import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse/presentation/subscribe/bloc/subscribe_bloc.dart';

class SubscribeDialog extends StatelessWidget {
  const SubscribeDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SubscribeBloc(rssRepository: context.read()),
      child: const Placeholder(),
    );
  }
}

class SubscribeDialogView extends StatelessWidget {
  @visibleForTesting
  const SubscribeDialogView({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SingleChildScrollView(
        child: Column(children: [const Placeholder()]),
      ),
    );
  }
}

class SubscribeUrlInput extends StatelessWidget {
  const SubscribeUrlInput({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: (url) =>
          context.read<SubscribeBloc>().add(SubscribeUrlChanged(url)),
      decoration: InputDecoration(labelText: 'Url'),
    );
  }
}
