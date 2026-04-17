import 'package:fantarise/src/domain/models/inner_db/fa_ability.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/battle_screen/presentation/widgets/player_creature_ability.dart';
import 'package:fantarise/src/views/bottom_sheets/ability_management/bloc/ability_management_bloc.dart';
import 'package:fantarise/src/views/loadout_screen/presentation/components/loadout_collection_slot.dart';
import 'package:fantarise/src/views/main_screen/blocs/user_bloc.dart';
import 'package:fantarise/src/widgetbook/containers/neumorphic_container.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AbilityManagementSheet extends StatelessWidget {
  final AbilityManagementMode mode;

  const AbilityManagementSheet({
    super.key,
    required this.mode,
  });

  @override
  Widget build(BuildContext context) {
    final userState = context.read<UserBloc>().state;

    return BlocProvider(
      create: (_) => AbilityManagementBloc(mode: mode)
        ..add(
          AbilityManagementInitialized(
            user: userState.user,
            activeLoadout: userState.activeLoadout,
            gameConfig: userState.gameConfig,
          ),
        ),
      child: BlocListener<AbilityManagementBloc, AbilityManagementState>(
        listenWhen: (previous, current) =>
            previous.isDone != current.isDone && current.isDone,
        listener: (context, state) {
          Navigator.of(context).pop(true);
        },
        child: BlocBuilder<AbilityManagementBloc, AbilityManagementState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const FAPadding.normalAll(
                child: SizedBox(
                  height: 36,
                  width: 36,
                  child: CircularProgressIndicator(
                    color: FAColors.primaryColor,
                  ),
                ),
              );
            }

            return FAPadding.normalHorizontal(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    _introText(state.mode),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: FAColors.textSecondary,
                          fontStyle: FontStyle.italic,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  if (state.loadout != null)
                    Text(
                      'Active loadout: ${state.loadout!.name}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  if (state.loadout != null) const SizedBox(height: 12),
                  _SectionHeader(
                    label: Loc.of(context).bsAddPotionToCreatureTitle,
                  ),
                  const SizedBox(height: 10),
                  if (state.creatures.isEmpty)
                    _InfoCard(
                      message: state.errorMessage?.isNotEmpty == true
                          ? state.errorMessage!
                          : 'Your active loadout has no creatures.',
                      isError: state.isError,
                    )
                  else
                    _CreatureSelectionRow(
                      creatures: state.creatures,
                      selectedCreature: state.selectedCreature,
                      onCreatureTap: (creature) {
                        context.read<AbilityManagementBloc>().add(
                              AbilityManagementCreatureSelected(creature),
                            );
                      },
                    ),
                  const SizedBox(height: 16),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: state.selectedCreature == null
                        ? _InfoCard(
                            key: ValueKey('select-creature-${state.mode.name}'),
                            message: state.creatures.isEmpty
                                ? (state.errorMessage?.isNotEmpty == true
                                    ? state.errorMessage!
                                    : 'Populate the active loadout first.')
                                : _creatureSelectionHint(state.mode),
                            isError: state.creatures.isEmpty && state.isError,
                          )
                        : _AbilityListSection(
                            key: ValueKey(
                              'ability-list-${state.mode.name}-${state.selectedCreature!.id}',
                            ),
                            state: state,
                          ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  String _introText(AbilityManagementMode mode) {
    switch (mode) {
      case AbilityManagementMode.add:
        return 'Select a creature from the active loadout, then choose an ability from the game config.';
      case AbilityManagementMode.remove:
        return 'Select a creature from the active loadout, then choose one of its abilities to remove.';
    }
  }

  String _creatureSelectionHint(AbilityManagementMode mode) {
    switch (mode) {
      case AbilityManagementMode.add:
        return 'Choose a creature to see all available game abilities.';
      case AbilityManagementMode.remove:
        return 'Choose a creature to see the abilities it currently has.';
    }
  }
}

class _CreatureSelectionRow extends StatelessWidget {
  final List<FaCreature> creatures;
  final FaCreature? selectedCreature;
  final ValueChanged<FaCreature> onCreatureTap;

  const _CreatureSelectionRow({
    required this.creatures,
    required this.selectedCreature,
    required this.onCreatureTap,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: creatures.map((creature) {
          final isSelected = selectedCreature?.id == creature.id;
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: _CreatureSelectionItem(
              creature: creature,
              isSelected: isSelected,
              onTap: () => onCreatureTap(creature),
            ),
          );
        }).toList(growable: false),
      ),
    );
  }
}

class _CreatureSelectionItem extends StatelessWidget {
  final FaCreature creature;
  final bool isSelected;
  final VoidCallback onTap;

  const _CreatureSelectionItem({
    required this.creature,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 76,
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: isSelected
              ? FAColors.primaryColor.withValues(alpha: 0.14)
              : FAColors.generalBg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected ? FAColors.primaryColor : FAColors.greySecondary,
            width: isSelected ? 1.5 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: FAColors.primaryColor.withValues(alpha: 0.18),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Column(
          children: [
            SizedBox(
              width: 54,
              height: 54,
              child: IgnorePointer(
                child: LoadoutCollectionSlot(
                  creature: creature,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              creature.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected
                        ? FAColors.primaryColor
                        : FAColors.textPrimary,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AbilityListSection extends StatelessWidget {
  final AbilityManagementState state;

  const _AbilityListSection({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    final creature = state.selectedCreature!;

    if (state.abilities.isEmpty) {
      return _InfoCard(
        message: state.mode == AbilityManagementMode.add
            ? 'No abilities were found in the current game config.'
            : '${creature.name} has no abilities to remove.',
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeader(
          label: state.mode == AbilityManagementMode.add
              ? 'Choose ability'
              : 'Choose ability to remove',
        ),
        const SizedBox(height: 8),
        NeumorphicContainer(
          borderRadius: 20,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 10,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    creature.name,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
                if (state.isSubmitting)
                  const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.4,
                      color: FAColors.primaryColor,
                    ),
                  )
                else
                  Text(
                    '${state.abilities.length} abilities',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: FAColors.textSecondary,
                        ),
                  ),
              ],
            ),
          ),
        ),
        if (state.errorMessage?.isNotEmpty == true) ...[
          const SizedBox(height: 10),
          Text(
            state.errorMessage!,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: FAColors.alertColor,
                  fontWeight: FontWeight.w600,
                ),
            textAlign: TextAlign.center,
          ),
        ],
        const SizedBox(height: 12),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: state.abilities.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final ability = state.abilities[index];
            final alreadyAssigned = state.mode == AbilityManagementMode.add &&
                _creatureHasAbility(creature, ability);
            final isDisabled = state.isSubmitting || alreadyAssigned;

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: CreatureAbilityContainer(
                    ability: ability,
                    onTap: isDisabled
                        ? null
                        : () => context.read<AbilityManagementBloc>().add(
                              AbilityManagementAbilitySelected(ability),
                            ),
                    isDisabled: isDisabled,
                  ),
                ),
                if (alreadyAssigned)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      'Already assigned to ${creature.name}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: FAColors.greyPrimary,
                            fontStyle: FontStyle.italic,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  bool _creatureHasAbility(FaCreature creature, FaAbility ability) {
    final targetKey = _abilityKey(ability);
    return creature.abilities.any((currentAbility) {
      return _abilityKey(currentAbility) == targetKey;
    });
  }

  String _abilityKey(FaAbility ability) {
    final abilityId = ability.abilityId.trim();
    if (abilityId.isNotEmpty) {
      return abilityId;
    }
    return ability.id.trim();
  }
}

class _SectionHeader extends StatelessWidget {
  final String label;

  const _SectionHeader({
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
      textAlign: TextAlign.center,
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String message;
  final bool isError;

  const _InfoCard({
    super.key,
    required this.message,
    this.isError = false,
  });

  @override
  Widget build(BuildContext context) {
    return NeumorphicContainer(
      borderRadius: 20,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        child: Text(
          message,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isError ? FAColors.alertColor : FAColors.textSecondary,
                fontStyle: FontStyle.italic,
                fontWeight: isError ? FontWeight.w600 : FontWeight.w400,
              ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
