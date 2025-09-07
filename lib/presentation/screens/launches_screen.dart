import 'package:animations/animations.dart';
import 'package:ayanax/common/core/utils/au_color.dart';
import 'package:ayanax/common/core/utils/au_ext.dart';
import 'package:ayanax/presentation/blocs/launches/launches_cubit.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ayanax/common/core/utils/transitions.dart';
import 'package:flutter_boxicons/flutter_boxicons.dart';
import 'package:intl/intl.dart';

class LaunchesScreen extends StatelessWidget {
  const LaunchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    return BlocProvider.value(
      value: context.read<LaunchesCubit>()..load(),
      child: SafeArea(
        child: Scaffold(
          body: BlocConsumer<LaunchesCubit, LaunchesState>(
            listener: (context, state) {
              if (state is LaunchesLoadFailure) {
                final m = state.message ?? '';
                if (m.isNotEmpty) {
                  AUExt.showContextSuccessFeedback(context, message: m);
                }
              }
            },
            builder: (context, state) {
              return ASharedAxisTransitionSwitcher(
                transitionType: SharedAxisTransitionType.vertical,
                fillColor: Colors.transparent,
                child: state is LaunchesLoading
                    ? const Center(
                        key: ValueKey('load'),
                        child: CircularProgressIndicator(),
                      )
                    : state is LaunchesLoaded
                    ? Stack(
                        key: const ValueKey('success'),
                        children: [
                          Align(
                            alignment: Alignment.topCenter,
                            child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: (screenHeight / 3) / 2.75,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'ayana',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge!
                                            .copyWith(
                                              color: AUColor.primaryText,
                                              fontSize: 25,
                                              fontWeight: FontWeight.w500,
                                            ),
                                      ),
                                      Transform.translate(
                                        offset: Offset(-3, 2),
                                        child: Icon(
                                          Boxicons.bxl_xing,
                                          size: 40,
                                          color: AUColor.primaryText,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Launches',
                                  style: Theme.of(context).textTheme.titleLarge!
                                      .copyWith(
                                        color: AUColor.primaryText,
                                        fontSize: 35,
                                        fontWeight: FontWeight.w300,
                                        letterSpacing: 2.5,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          ASharedAxisTransitionSwitcher(
                            transitionType: SharedAxisTransitionType.vertical,
                            child: state.launches.isNotEmpty
                                ? ListView.separated(
                                    physics: const BouncingScrollPhysics(),
                                    padding: EdgeInsets.fromLTRB(
                                      40,
                                      screenHeight / 3,
                                      40,
                                      120,
                                    ),
                                    separatorBuilder: (context, index) {
                                      return Container(
                                        color: AUColor.background,
                                        height: 30,
                                      );
                                    },
                                    itemBuilder: (context, index) {
                                      final item = state.launches[index];
                                      final patch = item.patch;
                                      final flickr = item.flickr;

                                      return OpenContainer(
                                        openShape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.vertical(
                                            bottom: Radius.circular(30),
                                          ),
                                        ),
                                        closedElevation: 0,
                                        closedShape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          side: const BorderSide(width: 2),
                                        ),
                                        openBuilder: (context, tes) {
                                          // return LaunchesDetailScreen(
                                          //   people: state.people[index],
                                          // );
                                          return GestureDetector(
                                            onTap: () => Navigator.pop(context),
                                            child: Scaffold(
                                              body: flickr == null
                                                  ? Center(
                                                      child: Text('Not found'),
                                                    )
                                                  : CachedNetworkImage(
                                                      width: double.infinity,
                                                      height: double.infinity,
                                                      fit: BoxFit
                                                          .cover, // Ensures the image covers the entire screen
                                                      imageUrl: flickr,
                                                      imageBuilder: //   imageBuilder:
                                                      (context, imageProvider) {
                                                        return Container(
                                                          decoration: BoxDecoration(
                                                            image: DecorationImage(
                                                              image:
                                                                  imageProvider,
                                                              fit: BoxFit.cover,
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                      progressIndicatorBuilder:
                                                          (
                                                            context,
                                                            url,
                                                            progress,
                                                          ) =>
                                                              CupertinoActivityIndicator(),
                                                      errorWidget:
                                                          (
                                                            context,
                                                            url,
                                                            error,
                                                          ) => Icon(
                                                            Boxicons.bxs_bug,
                                                          ),
                                                    ),
                                            ),
                                          );
                                        },
                                        closedBuilder: (context, openContainer) => SizedBox.fromSize(
                                          size: Size.fromHeight(200),
                                          child: Card(
                                            margin: EdgeInsets.zero,
                                            elevation: 0,
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              child: Stack(
                                                children: [
                                                  if (patch != null)
                                                    Align(
                                                      alignment:
                                                          Alignment.topLeft,
                                                      child: SizedBox(
                                                        width: 200,
                                                        height: 200,
                                                        child: FittedBox(
                                                          child: CachedNetworkImage(
                                                            imageUrl: patch,
                                                            imageBuilder: //   imageBuilder:
                                                                (
                                                                  context,
                                                                  imageProvider,
                                                                ) {
                                                                  return Transform.translate(
                                                                    offset:
                                                                        Offset(
                                                                          -20,
                                                                          // 0,
                                                                          15,
                                                                        ),
                                                                    child: Container(
                                                                      width:
                                                                          100,
                                                                      height:
                                                                          100,
                                                                      decoration: BoxDecoration(
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              10,
                                                                            ),
                                                                        image: DecorationImage(
                                                                          image:
                                                                              imageProvider,
                                                                          fit: BoxFit
                                                                              .contain,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                            errorWidget:
                                                                (
                                                                  context,
                                                                  url,
                                                                  error,
                                                                ) => Icon(
                                                                  Boxicons
                                                                      .bxs_bug,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  Positioned.fill(
                                                    child: Container(
                                                      color: Colors.grey
                                                          .withValues(
                                                            alpha: 0.1,
                                                          )
                                                          .withValues(
                                                            alpha: 0.1,
                                                          ),
                                                    ),
                                                  ),
                                                  Positioned.fill(
                                                    child: InkWell(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                      onTap: () {
                                                        FocusManager
                                                            .instance
                                                            .primaryFocus
                                                            ?.unfocus();
                                                        openContainer();
                                                      },
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets.all(
                                                              10,
                                                            ).copyWith(
                                                              right: 0,
                                                              left: 0,
                                                            ),
                                                        child: Wrap(
                                                          children: [
                                                            Center(
                                                              child: Column(
                                                                children: [
                                                                  Text(
                                                                    state
                                                                            .launches[index]
                                                                            .name ??
                                                                        '-',
                                                                    style: Theme.of(context)
                                                                        .textTheme
                                                                        .titleMedium
                                                                        ?.copyWith(
                                                                          fontWeight:
                                                                              FontWeight.w700,
                                                                        ),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                  ),
                                                                  SizedBox(
                                                                    height: 10,
                                                                  ),
                                                                  Row(
                                                                    children: [
                                                                      Spacer(
                                                                        flex: 2,
                                                                      ),
                                                                      Expanded(
                                                                        flex: 3,
                                                                        child: Column(
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.stretch,
                                                                          mainAxisSize:
                                                                              MainAxisSize.min,
                                                                          children: [
                                                                            Padding(
                                                                              padding:
                                                                                  const EdgeInsets.all(
                                                                                    10,
                                                                                  ).copyWith(
                                                                                    left: 0,
                                                                                    right: 0,
                                                                                  ),
                                                                              child: Container(
                                                                                padding: const EdgeInsets.all(
                                                                                  15,
                                                                                ),
                                                                                decoration: BoxDecoration(
                                                                                  borderRadius: BorderRadius.horizontal(
                                                                                    left: Radius.circular(
                                                                                      15,
                                                                                    ),
                                                                                  ),
                                                                                  // boxShadow: [
                                                                                  //   BoxShadow(
                                                                                  //     blurRadius: 20,
                                                                                  //     offset: const Offset(
                                                                                  //       0,
                                                                                  //       3,
                                                                                  //     ),
                                                                                  //     color: Colors.black.withOpacity(
                                                                                  //       0.1,
                                                                                  //     ),
                                                                                  //   ),
                                                                                  // ],
                                                                                  color: AUColor.background,
                                                                                  border: Border.all(
                                                                                    width: 2,
                                                                                  ),
                                                                                ),
                                                                                child: Column(
                                                                                  children: [
                                                                                    Row(
                                                                                      children: [
                                                                                        const Text(
                                                                                          "Flight",
                                                                                        ),
                                                                                        const Expanded(
                                                                                          child: Divider(
                                                                                            thickness: 1,
                                                                                            indent: 5,
                                                                                            endIndent: 5,
                                                                                          ),
                                                                                        ),
                                                                                        Text(
                                                                                          '#${item.flightNumber}',
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                    SizedBox(
                                                                                      height: 5,
                                                                                    ),
                                                                                    Row(
                                                                                      children: [
                                                                                        const Text(
                                                                                          "Time",
                                                                                        ),
                                                                                        const Expanded(
                                                                                          child: Divider(
                                                                                            thickness: 1,
                                                                                            indent: 5,
                                                                                            endIndent: 5,
                                                                                          ),
                                                                                        ),
                                                                                        Text(
                                                                                          item.dateLocal ==
                                                                                                  null
                                                                                              ? '-'
                                                                                              : DateFormat(
                                                                                                  'MMMM yyyy',
                                                                                                ).format(
                                                                                                  DateTime.parse(
                                                                                                    item.dateLocal!,
                                                                                                  ),
                                                                                                ),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                    SizedBox(
                                                                                      height: 5,
                                                                                    ),
                                                                                    Row(
                                                                                      children: [
                                                                                        const Text(
                                                                                          "Status",
                                                                                        ),
                                                                                        const Expanded(
                                                                                          child: Divider(
                                                                                            thickness: 1,
                                                                                            indent: 5,
                                                                                            endIndent: 5,
                                                                                          ),
                                                                                        ),
                                                                                        Text(
                                                                                          item.upcoming ==
                                                                                                  1
                                                                                              ? 'Upcoming'
                                                                                              : 'Success',
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },

                                    itemCount: state.launches.length,
                                  )
                                : const Center(
                                    key: ValueKey('empty'),
                                    child: Text("Empty Data"),
                                  ),
                          ),
                          Align(
                            alignment: Alignment.topCenter,
                            child: Divider(
                              height: 4,
                              thickness: 4,
                              color: Colors.black.withValues(alpha: 0.075),
                            ),
                          ),
                        ],
                      )
                    : const Center(
                        key: ValueKey('fail'),
                        child: Text("Load Data Failure"),
                      ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget buildEmptyImagePlaceholder({bool showLoading = false}) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        border: Border.all(color: AUColor.dividerGeneral, width: 0.5),
        borderRadius: BorderRadius.circular(8),
        color: AUColor.dividerContent,
      ),
      child: Stack(
        children: [
          if (showLoading)
            Center(
              child: SizedBox(
                width: 32,
                height: 32,
                child: CupertinoActivityIndicator(),
              ),
            ),
        ],
      ),
    );
  }
}
