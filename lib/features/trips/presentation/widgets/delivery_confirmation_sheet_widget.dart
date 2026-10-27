import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:isnad_worker/core/style/app_dimensions.dart';
import 'package:isnad_worker/core/utils/enums/pod_method_enum.dart';
import 'package:isnad_worker/core/utils/widgets/buttons/custom_button.dart';
import 'package:isnad_worker/core/utils/widgets/fields/custom_field_text.dart';
import 'package:isnad_worker/core/utils/widgets/layout/custom_divider_widget.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:isnad_worker/features/trips/presentation/widgets/delivery_confirmation_sheet_widgets.dart';

class DeliveryConfirmationSheetWidget extends StatelessWidget {
  const DeliveryConfirmationSheetWidget({
    super.key,
    required this.orderId,
    required this.podMethod,
  });

  final String orderId;
  final PodMethod podMethod;

  static Future<void> show(
    BuildContext context, {
    required String orderId,
    required PodMethod podMethod,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => DeliveryConfirmationSheetWidget(
        orderId: orderId,
        podMethod: podMethod,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _DeliveryConfirmationSheetView(
      orderId: orderId,
      podMethod: podMethod,
    );
  }
}

class _DeliveryConfirmationSheetView extends StatefulWidget {
  const _DeliveryConfirmationSheetView({
    required this.orderId,
    required this.podMethod,
  });

  final String orderId;
  final PodMethod podMethod;

  @override
  State<_DeliveryConfirmationSheetView> createState() =>
      _DeliveryConfirmationSheetViewState();
}

class _DeliveryConfirmationSheetViewState
    extends State<_DeliveryConfirmationSheetView> {
  final TextEditingController _otpController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  File? _proofImage;
  bool _isConfirmed = false;

  @override
  void dispose() {
    _otpController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickProofImage() async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
      maxWidth: 1280,
    );
    if (file == null) return;
    setState(() => _proofImage = File(file.path));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: AppContainer(
        padding: EdgeInsets.only(
          left: 16.w,
          right: 16.w,
          top: 16.h,
          bottom: 16.h + MediaQuery.of(context).viewInsets.bottom,
        ),
        boxShadow: [AppDimensions.sheetShadow],
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16.h,
            children: [
              DeliverySheetHeaderRow(
                orderId: widget.orderId,
                podMethod: widget.podMethod,
              ),
              CustomDivider(),
              if (_isConfirmed)
                const DeliveryConfirmationSuccessView()
              else ...[
                switch (widget.podMethod) {
                  PodMethod.otpVerification => OtpVerificationSection(
                    controller: _otpController,
                    onCompleted: () {},
                  ),
                  PodMethod.photoProof => PhotoProofSection(
                    image: _proofImage,
                    onPick: _pickProofImage,
                  ),
                },
                CustomFieldText(
                  title: 'trips.delivery_sheet.notes_title'.tr(),
                  controller: _notesController,
                  minLines: 2,
                  hintText: 'trips.delivery_sheet.notes_hint'.tr(),
                ),
                CustomButton(
                  title: 'trips.delivery_sheet.confirm_button'.tr(),
                  onTap: () => setState(() => _isConfirmed = true),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
