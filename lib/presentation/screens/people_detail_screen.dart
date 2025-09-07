import 'package:animations/animations.dart';
import 'package:ayanax/common/core/extensions/string_extension.dart';
import 'package:ayanax/domain/entities/armada_entity.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ayanax/presentation/blocs/armada/delete_armada/delete_armada_cubit.dart';
import 'package:ayanax/presentation/blocs/armada/fav_armada/fav_armada_cubit.dart';
import 'package:ayanax/presentation/blocs/armada/armada/armada_cubit.dart';
import 'package:ayanax/presentation/blocs/armada/armada_detail/armada_detail_cubit.dart';
import 'package:ayanax/presentation/blocs/armada/set_fav_armada/set_fav_armada_cubit.dart';
import 'package:ayanax/presentation/screens/people_entry_screen.dart';
import 'package:ayanax/presentation/widgets/confirmation_dialog.dart';
import 'package:flutter_boxicons/flutter_boxicons.dart';
import 'package:ayanax/common/core/utils/au_color.dart';
import 'package:ayanax/common/core/utils/au_ext.dart';
import 'package:ayanax/common/core/utils/transitions.dart';
import 'package:intl/intl.dart';

class PeopleDetailScreen extends StatefulWidget {
  const PeopleDetailScreen({Key? key, required this.people}) : super(key: key);
  final ArmadaEntity people;

  @override
  _PeopleDetailScreenState createState() => _PeopleDetailScreenState();
}

class _PeopleDetailScreenState extends State<PeopleDetailScreen> {
  late ArmadaDetailCubit _peopleDetailCubit;
  late DeleteArmadaCubit _deletePeopleCubit;
  late SetFavArmadaCubit _setFavPeopleCubit;

  @override
  void initState() {
    super.initState();
    _peopleDetailCubit = ArmadaDetailCubit()..load(widget.people.id!);
    _deletePeopleCubit = DeleteArmadaCubit();
    _setFavPeopleCubit = SetFavArmadaCubit();
  }

  void _handleDeletePeople() async {
    // LoadingDialog.show(context);
    await _deletePeopleCubit.delete(id: widget.people.id!);
    AUExt.popScreen(context);
  }

  @override
  void dispose() {
    _deletePeopleCubit.close();
    _setFavPeopleCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => _peopleDetailCubit),
        BlocProvider(create: (_) => _deletePeopleCubit),
        BlocProvider(create: (_) => _setFavPeopleCubit),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener(
            bloc: _deletePeopleCubit,
            listener: (context, state) async {
              if (state is DeleteArmadaFailure) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(content: Text(state.message ?? "Delete failure")),
                  );
                return;
              }
              if (state is DeleteArmadaSuccess) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    const SnackBar(
                      behavior: SnackBarBehavior.floating,
                      content: Text("Delete people uccess"),
                    ),
                  );
                await BlocProvider.of<ArmadaCubit>(context).reloadLocalData();
                await BlocProvider.of<FavArmadaCubit>(
                  context,
                ).reloadFavLocalData();
                return;
              }
            },
          ),
          BlocListener(
            bloc: _setFavPeopleCubit,
            listener: (context, state) async {
              if (state is SetFavArmadaFailure) {
                if (state.message != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Failure add people to favorite'),
                    ),
                  );
                }
                return;
              }
              if (state is SetFavArmadaSuccess) {
                await _peopleDetailCubit.reload(widget.people.id!);
                await BlocProvider.of<ArmadaCubit>(context).reloadLocalData();
                await BlocProvider.of<FavArmadaCubit>(
                  context,
                ).reloadFavLocalData();
                return;
              }
            },
          ),
        ],
        child: Scaffold(
          body: BlocBuilder(
            bloc: _peopleDetailCubit,
            builder: (context, state) => ASharedAxisTransitionSwitcher(
              transitionType: SharedAxisTransitionType.vertical,
              fillColor: Colors.transparent,
              child: state is ArmadaDetailLoading
                  ? const Center(child: CircularProgressIndicator())
                  : state is ArmadaDetailLoaded
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 50),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    state.armada!.name ?? '-',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 25,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    '${state.armada!.home ?? state.armada!.type ?? ''}',
                                    textAlign: TextAlign.center,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                ],
                              ),
                              const Spacer(),
                              IconButton(
                                color: AUColor.primary.withOpacity(0.7),
                                onPressed: () async => await _setFavPeopleCubit
                                    .updateFav(armada: state.armada!),
                                icon: ASharedAxisTransitionSwitcher(
                                  transitionType: state.armada!.isFav
                                      ? SharedAxisTransitionType.vertical
                                      : SharedAxisTransitionType.scaled,
                                  child: state.armada!.isFav
                                      ? const Icon(
                                          Boxicons.bxs_heart,
                                          key: ValueKey("fav"),
                                        )
                                      : const Icon(
                                          Boxicons.bx_heart,
                                          key: ValueKey("no"),
                                        ),
                                ),
                              ),

                              // IconButton(
                              //   onPressed: () async =>
                              //       await _setFavPeopleCubit.updateFav(
                              //           people: state.people!),
                              //   icon: Icon(
                              //     state.people!.favorite == 0
                              //         ? Boxicons.bx_heart
                              //         : Boxicons.bxs_heart,
                              //     color: AUColor.error,
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 25),
                        Container(
                          color: AUColor.primary,
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 15,
                                  ).copyWith(right: 15),
                                  decoration: const BoxDecoration(
                                    color: AUColor.surface,
                                    borderRadius: BorderRadius.only(
                                      bottomRight: Radius.circular(30),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          children: [
                                            Text(
                                              (state.armada!.type ?? 'Unknown')
                                                  .toCapitalized(),
                                              style: const TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            const SizedBox(height: 3),
                                            const Text(
                                              'Type',
                                              style: TextStyle(
                                                color: AUColor.accentText,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 5),
                                      Expanded(
                                        child: Column(
                                          children: [
                                            Text(
                                              state.armada!.year ?? 'Unknown',
                                              style: const TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            const SizedBox(height: 3),
                                            const Text(
                                              'Year',
                                              style: TextStyle(
                                                color: AUColor.accentText,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 5),
                                      Expanded(
                                        child: Column(
                                          children: [
                                            Text(
                                              state.armada!.successRatePct ==
                                                      null
                                                  ? 'Unknown'
                                                  : state
                                                            .armada!
                                                            .successRatePct!
                                                            .toString() +
                                                        '%',
                                              style: const TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            const SizedBox(height: 3),
                                            const Text(
                                              'Success Rate',
                                              style: TextStyle(
                                                color: AUColor.accentText,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              IconButton(
                                onPressed: () async {
                                  bool refresh =
                                      await AUExt.pushScreen(
                                        context,
                                        PeopleEntryScreen(people: state.armada),
                                      ) ??
                                      false;
                                  if (refresh) {
                                    _peopleDetailCubit.reload(
                                      widget.people.id!,
                                    );
                                  }
                                },
                                icon: const Icon(
                                  Icons.edit,
                                  color: AUColor.onPrimary,
                                ),
                              ),
                              const SizedBox(width: 10),
                              IconButton(
                                onPressed: () => ConfirmationDialog.show(
                                  context,
                                  onYes: _handleDeletePeople,
                                  desc:
                                      "Are you sure want to delete '${state.armada!.name}'?",
                                ),
                                icon: const Icon(
                                  Icons.delete,
                                  color: AUColor.onPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (state.armada?.image != null)
                          Expanded(
                            child: CachedNetworkImage(
                              imageUrl: state.armada!.image!,
                              progressIndicatorBuilder:
                                  (context, url, progress) =>
                                      CupertinoActivityIndicator(),
                              imageBuilder: //   imageBuilder:
                              (context, imageProvider) {
                                return Container(
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: imageProvider,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                );
                              },
                              errorWidget: (context, url, error) =>
                                  Icon(Boxicons.bxs_bug),
                            ),
                          ),
                        const SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(width: 1),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    const Text("Mass"),
                                    const Expanded(
                                      child: Divider(
                                        thickness: 1,
                                        indent: 5,
                                        endIndent: 5,
                                      ),
                                    ),
                                    Text(
                                      state.armada!.mass == null
                                          ? 'Unknown'
                                          : NumberFormat(
                                                  '#,###',
                                                ).format(state.armada!.mass!) +
                                                'kg',
                                    ),
                                  ],
                                ),
                                SizedBox(height: 5),
                                Row(
                                  children: [
                                    const Text("Cost/launch"),
                                    const Expanded(
                                      child: Divider(
                                        thickness: 1,
                                        indent: 5,
                                        endIndent: 5,
                                      ),
                                    ),
                                    Text(
                                      state.armada!.costPerLaunch == null
                                          ? '-'
                                          : '\$${NumberFormat('#,###').format(state.armada!.costPerLaunch)}',
                                    ),
                                  ],
                                ),
                                SizedBox(height: 5),
                                Row(
                                  children: [
                                    const Text("Activity"),
                                    const Expanded(
                                      child: Divider(
                                        thickness: 1,
                                        indent: 5,
                                        endIndent: 5,
                                      ),
                                    ),
                                    Text(
                                      state.armada!.active == 1
                                          ? 'active'
                                          : 'inactive',
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),
                      ],
                    )
                  : state is ArmadaDetailLoadFailure
                  ? const Center(child: Text("Load Data Failure"))
                  : const SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  const _DetailItem({
    Key? key,
    required this.title,
    required this.icon,
    required this.desc,
    this.color,
  }) : super(key: key);
  final String title;
  final Icon icon;
  final String desc;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color ?? AUColor.primary,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AUColor.primary.withOpacity(0.25),
            ),
            padding: const EdgeInsets.all(7),
            child: icon,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(width: 15),
          Text(
            desc,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
