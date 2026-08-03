import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:catpagetest/bloc/cat_bloc.dart';

class CatPage extends StatefulWidget {
  const CatPage({super.key});

  @override
  State<CatPage> createState() => _CatPageState();
}

class _CatPageState extends State<CatPage> {
  @override
  void initState() {
    super.initState();

    context.read<CatBloc>().add(GetCatEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cat'),
        centerTitle: true,
      ),
      body: BlocBuilder<CatBloc, CatState>(
        builder: (context, state) {
          if (state is CatLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          }

          if (state is CatLoaded) {
            return Center(
              child: Image.network(
                state.cat.url,
                fit: BoxFit.cover,
              ),
            );
          }

          if (state is CatError) {
            return const Center(
              child: Text('Error'),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}