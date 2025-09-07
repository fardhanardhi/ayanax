// ignore_for_file: prefer_const_literals_to_create_immutables

import 'package:ayanax/domain/entities/armada_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boxicons/flutter_boxicons.dart';
import 'package:ayanax/presentation/blocs/armada/armada/armada_cubit.dart';
import 'package:ayanax/presentation/blocs/armada/armada_entry/armada_entry_cubit.dart';
import 'package:ayanax/presentation/widgets/confirmation_dialog.dart';
import 'package:ayanax/common/core/utils/au_color.dart';
import 'package:ayanax/common/core/utils/au_ext.dart';
import 'package:ayanax/common/core/utils/validator.dart';

class PeopleEntryScreen extends StatefulWidget {
  const PeopleEntryScreen({Key? key, this.people}) : super(key: key);

  final ArmadaEntity? people;

  @override
  _PeopleEntryScreenState createState() => _PeopleEntryScreenState();
}

class _PeopleEntryScreenState extends State<PeopleEntryScreen> {
  final AValidator _v = AValidator();
  final _formKey = GlobalKey<FormState>();
  late ArmadaEntryCubit _peopleEntryCubit;
  late TextEditingController _nameController,
      _costController,
      _massController,
      _yearController,
      _successController,
      _typeController,
      _genderController,
      _activeController;

  bool get _isUpdateEntry => widget.people != null;
  // late String _selectedGender;

  @override
  void initState() {
    super.initState();
    _genderController = TextEditingController(
      text: _isUpdateEntry
          ? '${(widget.people?.type ?? '-').toLowerCase()}'
          : '',
    );
    _peopleEntryCubit = ArmadaEntryCubit();
    _nameController = TextEditingController(
      text: _isUpdateEntry ? '${widget.people?.name}' : '',
    );
    _costController = TextEditingController(
      text: _isUpdateEntry ? '${widget.people?.costPerLaunch}' : '',
    );
    _massController = TextEditingController(
      text: _isUpdateEntry ? '${widget.people?.mass}' : '',
    );
    _yearController = TextEditingController(
      text: _isUpdateEntry ? '${widget.people?.year}' : '',
    );
    _successController = TextEditingController(
      text: _isUpdateEntry ? '${widget.people?.successRatePct}' : '',
    );
    _typeController = TextEditingController(
      text: _isUpdateEntry ? '${widget.people?.type}' : '',
    );
    _activeController = TextEditingController(
      text: _isUpdateEntry ? '${widget.people?.active}' : '',
    );
  }

  void _handleSave() async {
    AUExt.hideKeyboard(context);
    if (_formKey.currentState?.validate() ?? false) {
      if (!_isUpdateEntry) {
        await _peopleEntryCubit.insert(
          armada: ArmadaEntity(
            name: _nameController.text,
            costPerLaunch: int.tryParse(_costController.text),
            mass: int.tryParse(_massController.text),
            type: _typeController.text,
            active: _activeController.text == '1' ? 1 : 0,
            successRatePct: int.tryParse(_successController.text),
            home: _genderController.text,
            year: _yearController.text,
            image: '',
            favorite: 0,
            id: DateTime.now().millisecondsSinceEpoch.toString(),
          ),
        );
      } else {
        await _peopleEntryCubit.update(
          armada: ArmadaEntity(
            name: _nameController.text,
            costPerLaunch: int.tryParse(_costController.text),
            mass: int.tryParse(_massController.text),
            type: _typeController.text,
            active: _activeController.text == '1' ? 1 : 0,
            successRatePct: int.tryParse(_successController.text),
            home: _genderController.text,
            year: _yearController.text,
            image: '',
            favorite: widget.people?.favorite ?? 0,
            id:
                widget.people?.id ??
                DateTime.now().millisecondsSinceEpoch.toString(),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => _peopleEntryCubit,
      child: BlocListener(
        bloc: _peopleEntryCubit,
        listener: (context, state) async {
          if (state is ArmadaEntryFailure) {
            if (state.message != null) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(
                      "${_isUpdateEntry ? 'Edit People' : 'Add People'} Failure",
                    ),
                  ),
                );
            }
            return;
          }
          if (state is ArmadaEntrySuccess) {
            await BlocProvider.of<ArmadaCubit>(context).showAllLocalData();
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  margin: EdgeInsets.fromLTRB(15, 5, 15, 130),
                  behavior: SnackBarBehavior.floating,
                  action: SnackBarAction(
                    textColor: AUColor.onPrimary,
                    label: "Dismiss",
                    onPressed: () {},
                  ),
                  content: Text(
                    "${_isUpdateEntry ? 'Edit People' : 'Add People'} Success",
                  ),
                ),
              );
            AUExt.popScreen(context, true);
            return;
          }
        },
        child: GestureDetector(
          onTap: () => AUExt.hideKeyboard(context),
          child: Scaffold(
            appBar: AppBar(
              title: Text(!_isUpdateEntry ? "Add Armada " : "Edit Armada"),
              systemOverlayStyle: SystemUiOverlayStyle.dark,
              backgroundColor: AUColor.surface,
              foregroundColor: AUColor.onSurface,
              actions: [
                TextButton(
                  onPressed: _isUpdateEntry
                      ? () => ConfirmationDialog.show(
                          context,
                          desc:
                              "Are you sure data is correct and want to change '${widget.people?.name}' data? ",
                          onYes: () => _handleSave(),
                        )
                      : _handleSave,
                  child: Text('Save'),
                ),
              ],
              shape: Border(bottom: BorderSide(width: 3)),
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 20,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),
                      TextFormField(
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: _v.validateRequired,
                        controller: _nameController,
                        decoration: getInputDecoration('Name'),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextFormField(
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  validator: _v.validateRequired,
                                  keyboardType: TextInputType.number,
                                  controller: _costController,
                                  decoration: getInputDecoration('Cost'),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextFormField(
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  validator: _v.validateRequired,
                                  keyboardType: TextInputType.number,
                                  controller: _massController,
                                  decoration: getInputDecoration('Mass'),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextFormField(
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  validator: _v.validateRequired,
                                  keyboardType: TextInputType.visiblePassword,
                                  controller: _yearController,
                                  decoration: getInputDecoration('Year'),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: _v.validateRequired,
                        controller: _successController,
                        decoration: getInputDecoration('Success'),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: _v.validateRequired,
                        controller: _typeController,
                        decoration: getInputDecoration('Type'),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: _v.validateRequired,
                        controller: _activeController,
                        decoration: getInputDecoration('Active'),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration getInputDecoration([String? name]) {
    var border = OutlineInputBorder(borderRadius: BorderRadius.circular(7.5));
    return InputDecoration(
      border: border,
      enabledBorder: border,
      focusedBorder: border.copyWith(borderSide: const BorderSide(width: 2)),
      labelText: name,
    );
  }
}
