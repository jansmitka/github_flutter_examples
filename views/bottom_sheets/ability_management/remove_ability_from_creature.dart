import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/views/bottom_sheets/ability_management/ability_management_sheet.dart';
import 'package:fantarise/src/views/bottom_sheets/ability_management/bloc/ability_management_bloc.dart';
import 'package:fantarise/src/views/main_screen/blocs/user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RemoveAbilityFromCreatureBS extends StatelessWidget {
  const RemoveAbilityFromCreatureBS({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<UserBloc>(),
      child: const AbilityManagementSheet(
        mode: AbilityManagementMode.remove,
      ),
    );
  }
}
