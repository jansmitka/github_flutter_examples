import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/map_screen/application/bloc/map_bloc.dart';
import 'package:fantarise/src/widgetbook/animations/clock_countdown.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:fantarise/src/settings/clock_service.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';

class TravelingContainer extends StatelessWidget {
  const TravelingContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapBloc, MapState>(
      builder: (context, state) {
        if (!state.isTraveling) {
          return const SizedBox.shrink();
        }
        final earliestDepart = state.user?.departsAt;
        final latestArrive = state.user?.arrivesAt;

        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(150),
            color: FAColors.generalBg,
          ),
          width: 70,
          height: 70,
          child: Stack(
            children: [
              if (earliestDepart != null &&
                  latestArrive != null &&
                  latestArrive.isAfter(earliestDepart))
                StreamBuilder<DateTime>(
                  stream: Stream<DateTime>.periodic(
                    const Duration(milliseconds: 1),
                    (_) => getIt<FAClock>().nowUtc(),
                  ),
                  initialData: getIt<FAClock>().nowUtc(),
                  builder: (context, snapshot) {
                    final now = snapshot.data ?? getIt<FAClock>().nowUtc();
                    final totalMs =
                        latestArrive.difference(earliestDepart).inMilliseconds;
                    final elapsedMs =
                        now.difference(earliestDepart).inMilliseconds;
                    final progress = (elapsedMs / totalMs).clamp(0.0, 1.0);
                    return SizedBox(
                      width: 70,
                      height: 70,
                      child: CircularProgressIndicator(
                        value: progress,
                        backgroundColor: FAColors.generalBg,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          FAColors.travel,
                        ),
                        strokeWidth: 6,
                        strokeCap: StrokeCap.round,
                      ),
                    );
                  },
                ),
              SizedBox(
                width: 70,
                height: 70,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      Loc.of(context).travelingContainerLabelArrivesIn,
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                            fontStyle: FontStyle.italic,
                          ),
                    ),
                    if (earliestDepart != null &&
                        latestArrive != null &&
                        latestArrive.isAfter(earliestDepart))
                      CountdownClockText(
                        from: earliestDepart,
                        to: latestArrive,
                        onComplete: () => context
                            .read<MapBloc>()
                            .add(const MapEvent.finishTravel()),
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                              color: FAColors.travel,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
