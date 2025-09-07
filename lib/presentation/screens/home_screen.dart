import 'package:animations/animations.dart';
import 'package:ayanax/common/core/extensions/string_extension.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boxicons/flutter_boxicons.dart';
import 'package:ayanax/presentation/blocs/armada/armada/armada_cubit.dart';
import 'package:ayanax/presentation/blocs/armada/set_fav_armada/set_fav_armada_cubit.dart';
import 'package:ayanax/presentation/screens/screens.dart';
import 'package:ayanax/common/core/utils/au_color.dart';
import 'package:ayanax/common/core/utils/au_ext.dart';
import 'package:ayanax/common/core/utils/transitions.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late ArmadaCubit _peopleCubit;
  late SetFavArmadaCubit _setFavPeopleCubit;

  @override
  void initState() {
    super.initState();
    _peopleCubit = BlocProvider.of<ArmadaCubit>(context)..load();
    _setFavPeopleCubit = SetFavArmadaCubit();
  }

  @override
  void dispose() {
    _setFavPeopleCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => _setFavPeopleCubit)],
      child: MultiBlocListener(
        listeners: [
          BlocListener(
            bloc: _setFavPeopleCubit,
            listener: (context, state) async {
              if (state is SetFavArmadaFailure) {
                if (state.message != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Failure add people to favorite'),
                      backgroundColor: AUColor.primaryText,
                    ),
                  );
                }
                return;
              }
              if (state is SetFavArmadaSuccess) {
                await _peopleCubit.reloadLocalData(mustResetSearch: true);
                return;
              }
            },
          ),
        ],
        child: GestureDetector(
          onTap: () => AUExt.hideKeyboard(context),
          child: SafeArea(
            child: Scaffold(
              body: BlocBuilder(
                bloc: _peopleCubit,
                builder: (context, state) => ASharedAxisTransitionSwitcher(
                  transitionType: SharedAxisTransitionType.vertical,
                  fillColor: Colors.transparent,
                  child: state is ArmadaLoading
                      ? const Center(
                          key: ValueKey('load'),
                          child: CircularProgressIndicator(),
                        )
                      : state is ArmadaLoaded
                      ? Stack(
                          key: const ValueKey('success'),
                          children: [
                            ASharedAxisTransitionSwitcher(
                              transitionType: SharedAxisTransitionType.vertical,
                              reverse: state.view == ViewArmada.grid,
                              child: state.armada.isNotEmpty
                                  ? state.view == ViewArmada.list
                                        ? ListView.separated(
                                            padding: const EdgeInsets.fromLTRB(
                                              0,
                                              75,
                                              0,
                                              120,
                                            ),
                                            itemBuilder: (context, index) {
                                              var _armadaItem =
                                                  state.armada[index];
                                              String _name =
                                                  _armadaItem.name?.characters
                                                      .split(Characters(" "))
                                                      .map((e) => e.first)
                                                      .join()
                                                      .padRight(5)
                                                      .substring(0, 2)
                                                      .trim() ??
                                                  '-';
                                              Widget widget = Padding(
                                                padding: const EdgeInsets.only(
                                                  left: 5,
                                                ),
                                                child: AFadeThroughTransitionSwitcher(
                                                  child: OpenContainer(
                                                    openShape: const RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.vertical(
                                                            bottom:
                                                                Radius.circular(
                                                                  30,
                                                                ),
                                                          ),
                                                    ),
                                                    closedElevation: 0,
                                                    closedShape:
                                                        const RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.horizontal(
                                                                left:
                                                                    Radius.circular(
                                                                      50,
                                                                    ),
                                                              ),
                                                        ),
                                                    closedBuilder: (context, openContainer) => ListTile(
                                                      key: ValueKey(
                                                        _armadaItem.id,
                                                      ),
                                                      shape: const RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.horizontal(
                                                              left:
                                                                  Radius.circular(
                                                                    50,
                                                                  ),
                                                            ),
                                                      ),
                                                      contentPadding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 20,
                                                          ).copyWith(left: 15),
                                                      leading: CircleAvatar(
                                                        backgroundImage:
                                                            _armadaItem.image ==
                                                                null
                                                            ? null
                                                            : CachedNetworkImageProvider(
                                                                _armadaItem
                                                                    .image!,
                                                              ),
                                                        backgroundColor:
                                                            AUColor.primary,
                                                        foregroundColor:
                                                            AUColor.onPrimary,
                                                        child:
                                                            _armadaItem.image !=
                                                                null
                                                            ? null
                                                            : Text(_name),
                                                      ),
                                                      trailing: IconButton(
                                                        color: AUColor.primary
                                                            .withOpacity(0.7),
                                                        onPressed: () async =>
                                                            await _setFavPeopleCubit
                                                                .updateFav(
                                                                  armada:
                                                                      _armadaItem,
                                                                ),
                                                        icon: ASharedAxisTransitionSwitcher(
                                                          transitionType:
                                                              _armadaItem.isFav
                                                              ? SharedAxisTransitionType
                                                                    .vertical
                                                              : SharedAxisTransitionType
                                                                    .scaled,
                                                          child:
                                                              _armadaItem.isFav
                                                              ? const Icon(
                                                                  Boxicons
                                                                      .bxs_heart,
                                                                  key: ValueKey(
                                                                    "fav",
                                                                  ),
                                                                )
                                                              : const Icon(
                                                                  Boxicons
                                                                      .bx_heart,
                                                                  key: ValueKey(
                                                                    "no",
                                                                  ),
                                                                ),
                                                        ),
                                                      ),
                                                      onTap: () {
                                                        FocusManager
                                                            .instance
                                                            .primaryFocus
                                                            ?.unfocus();
                                                        openContainer();
                                                      },
                                                      title: Text(
                                                        state
                                                                .armada[index]
                                                                .name ??
                                                            '-',
                                                      ),
                                                      subtitle: Text(
                                                        state
                                                                .armada[index]
                                                                .type ??
                                                            '-',
                                                      ),
                                                    ),
                                                    openBuilder:
                                                        (
                                                          context,
                                                          tes,
                                                        ) => PeopleDetailScreen(
                                                          people: state
                                                              .armada[index],
                                                        ),
                                                  ),
                                                ),
                                              );

                                              if (index == 0) {
                                                return Column(
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.fromLTRB(
                                                            5,
                                                            0,
                                                            5,
                                                            0,
                                                          ),
                                                      child: Row(
                                                        children: [
                                                          InkWell(
                                                            onTap: () async =>
                                                                await _peopleCubit
                                                                    .sort(),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  50,
                                                                ),
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsets.symmetric(
                                                                    vertical:
                                                                        10,
                                                                    horizontal:
                                                                        15,
                                                                  ),
                                                              child: Row(
                                                                children: [
                                                                  Text(
                                                                    "Name",
                                                                    style: Theme.of(
                                                                      context,
                                                                    ).textTheme.titleMedium,
                                                                  ),
                                                                  const SizedBox(
                                                                    width: 5,
                                                                  ),
                                                                  Icon(
                                                                    state
                                                                                is ArmadaLoaded &&
                                                                            state.sort ==
                                                                                SortArmada.desc
                                                                        ? Boxicons
                                                                              .bx_sort_z_a
                                                                        : Boxicons
                                                                              .bx_sort_a_z,
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                          const Spacer(),
                                                          InkWell(
                                                            onTap: () {
                                                              AUExt.hideKeyboard(
                                                                context,
                                                              );
                                                              AUExt.pushScreen(
                                                                context,
                                                                const PeopleEntryScreen(),
                                                              );
                                                            },
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  50,
                                                                ),
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsets.symmetric(
                                                                    vertical:
                                                                        10,
                                                                    horizontal:
                                                                        15,
                                                                  ),
                                                              child: Row(
                                                                children: [
                                                                  Text(
                                                                    "Add",
                                                                    style: Theme.of(
                                                                      context,
                                                                    ).textTheme.titleMedium,
                                                                  ),
                                                                  const SizedBox(
                                                                    width: 5,
                                                                  ),
                                                                  const Icon(
                                                                    Boxicons
                                                                        .bx_plus,
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    const SizedBox(height: 15),
                                                    widget,
                                                  ],
                                                );
                                              }

                                              return widget;
                                            },
                                            separatorBuilder:
                                                (context, index) =>
                                                    const SizedBox(),
                                            itemCount: state.armada.length,
                                          )
                                        : GridView.builder(
                                            physics:
                                                const BouncingScrollPhysics(),
                                            gridDelegate:
                                                const SliverGridDelegateWithFixedCrossAxisCount(
                                                  childAspectRatio: 4 / 3,
                                                  crossAxisCount: 2,
                                                  mainAxisSpacing: 13,
                                                  crossAxisSpacing: 13,
                                                ),
                                            padding: const EdgeInsets.fromLTRB(
                                              20,
                                              85,
                                              20,
                                              120,
                                            ),
                                            itemCount: state.armada.length,
                                            itemBuilder: (BuildContext context, int index) {
                                              final item = state.armada[index];
                                              final img = item.image;
                                              return OpenContainer(
                                                openShape:
                                                    const RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.vertical(
                                                            bottom:
                                                                Radius.circular(
                                                                  30,
                                                                ),
                                                          ),
                                                    ),
                                                closedElevation: 0,
                                                closedShape:
                                                    RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                      side: const BorderSide(
                                                        width: 2,
                                                      ),
                                                    ),
                                                openBuilder: (context, tes) =>
                                                    PeopleDetailScreen(
                                                      people:
                                                          state.armada[index],
                                                    ),
                                                closedBuilder: (context, openContainer) => Card(
                                                  margin: EdgeInsets.zero,
                                                  elevation: 0,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10,
                                                        ),
                                                    child: Stack(
                                                      children: [
                                                        if (img != null)
                                                          Positioned.fill(
                                                            child: CachedNetworkImage(
                                                              imageUrl: img,
                                                              imageBuilder: //   imageBuilder:
                                                                  (
                                                                    context,
                                                                    imageProvider,
                                                                  ) {
                                                                    return Container(
                                                                      decoration: BoxDecoration(
                                                                        image: DecorationImage(
                                                                          image:
                                                                              imageProvider,
                                                                          fit: BoxFit
                                                                              .cover,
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
                                                        Positioned.fill(
                                                          child: Container(
                                                            color: Colors.white
                                                                .withValues(
                                                                  alpha: 0.9,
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
                                                                  ),
                                                              child: Wrap(
                                                                children: [
                                                                  Center(
                                                                    child: Column(
                                                                      children: [
                                                                        Text(
                                                                          state.armada[index].name ??
                                                                              '-',
                                                                          style:
                                                                              Theme.of(
                                                                                context,
                                                                              ).textTheme.titleMedium?.copyWith(
                                                                                fontWeight: FontWeight.w700,
                                                                              ),
                                                                          textAlign:
                                                                              TextAlign.center,
                                                                        ),
                                                                        SizedBox(
                                                                          height:
                                                                              10,
                                                                        ),
                                                                        Row(
                                                                          children: [
                                                                            Text(
                                                                              'Type',
                                                                              style: Theme.of(
                                                                                context,
                                                                              ).textTheme.bodySmall,
                                                                              textAlign: TextAlign.center,
                                                                            ),
                                                                            Spacer(),
                                                                            Text(
                                                                              (state.armada[index].type ??
                                                                                      '-')
                                                                                  .toCapitalized(),
                                                                              textAlign: TextAlign.center,
                                                                            ),
                                                                          ],
                                                                        ),
                                                                        SizedBox(
                                                                          height:
                                                                              3,
                                                                        ),
                                                                        Row(
                                                                          children: [
                                                                            Text(
                                                                              "Cost/launch",
                                                                              style: Theme.of(
                                                                                context,
                                                                              ).textTheme.bodySmall,
                                                                              textAlign: TextAlign.center,
                                                                            ),
                                                                            Spacer(),
                                                                            Text(
                                                                              state.armada[index].costPerLaunch ==
                                                                                      null
                                                                                  ? '-'
                                                                                  : '\$${NumberFormat('#,###').format(state.armada[index].costPerLaunch!)}',
                                                                              textAlign: TextAlign.center,
                                                                            ),
                                                                          ],
                                                                        ),
                                                                        Row(
                                                                          children: [
                                                                            Text(
                                                                              'Mass',
                                                                              style: Theme.of(
                                                                                context,
                                                                              ).textTheme.bodySmall,
                                                                              textAlign: TextAlign.center,
                                                                            ),
                                                                            Spacer(),
                                                                            Text(
                                                                              state.armada[index].mass ==
                                                                                      null
                                                                                  ? 'Unknown'
                                                                                  : NumberFormat(
                                                                                          '#,###',
                                                                                        ).format(
                                                                                          state.armada[index].mass!,
                                                                                        ) +
                                                                                        'kg',
                                                                              textAlign: TextAlign.center,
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
                                                        Align(
                                                          alignment: Alignment
                                                              .bottomCenter,
                                                          child: IconButton(
                                                            color: AUColor
                                                                .primary
                                                                .withOpacity(
                                                                  0.7,
                                                                ),
                                                            onPressed: () async =>
                                                                await _setFavPeopleCubit
                                                                    .updateFav(
                                                                      armada: state
                                                                          .armada[index],
                                                                    ),
                                                            icon: ASharedAxisTransitionSwitcher(
                                                              transitionType:
                                                                  state
                                                                      .armada[index]
                                                                      .isFav
                                                                  ? SharedAxisTransitionType
                                                                        .vertical
                                                                  : SharedAxisTransitionType
                                                                        .scaled,
                                                              child:
                                                                  state
                                                                      .armada[index]
                                                                      .isFav
                                                                  ? const Icon(
                                                                      Boxicons
                                                                          .bxs_heart,
                                                                      key: ValueKey(
                                                                        "fav",
                                                                      ),
                                                                    )
                                                                  : const Icon(
                                                                      Boxicons
                                                                          .bx_heart,
                                                                      key: ValueKey(
                                                                        "no",
                                                                      ),
                                                                    ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          )
                                  : const Center(
                                      key: ValueKey('empty'),
                                      child: Text("Empty Data"),
                                    ),
                            ),
                          ],
                        )
                      : const Center(
                          key: ValueKey('fail'),
                          child: Text("Load Data Failure"),
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
