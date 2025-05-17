import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../blocs/add_more_details/more_details_bloc.dart';
import '../../blocs/add_more_details/more_details_event.dart';
import 'add_more_details.dart';

class AddMoreDetailsPage extends StatelessWidget {
  const AddMoreDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AddMoreDetailsBloc()..add(InitRecorderEvent()),
      child: const AddMoreDetailsView(),
    );
  }
}
