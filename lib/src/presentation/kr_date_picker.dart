import 'package:flutter/material.dart';
import 'package:kreatic_common/src/common.dart';
import 'package:kreatic_common/src/kr_typedef.dart';

class KrDatePicker extends FormField<DateTime> {
  KrDatePicker({
    super.key,
    super.initialValue,
    String? hint,
    NullableDateCallback? onTap,
    bool expandWithFlex = false,
    int expandedFlex = 1,
    double? maxWidth,
    super.validator,
    DateTime? initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
    double minWidth = 0,
    bool showHour = false,
    Color? backgroundColor,
  }) : super(
          builder: (FormFieldState<DateTime> state) {
            var isHintFront =
                state.value == null || state.value == KrCommon.never;
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              constraints: BoxConstraints(
                  minWidth: minWidth, maxWidth: maxWidth ?? double.infinity),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: Colors.transparent,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  hint == null || isHintFront
                      ? Container()
                      : Row(
                          children: [
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: 100,
                              ),
                              child: Text(
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                hint,
                                style: const TextStyle(fontSize: 10),
                              ),
                            ),
                          ],
                        ),
                  Row(
                    children: [
                      Text(
                        initialValue == null || initialValue == KrCommon.never
                            ? hint ?? '                  '
                            : KrCommon.formaterForDay.format(initialValue),
                        style: TextStyle(fontSize: isHintFront ? 10 : 14),
                      ),
                      IconButton(
                        icon: const Icon(Icons.calendar_today),
                        onPressed: () async {
                          var pickedDate = await showDatePicker(
                              initialDate: initialDate,
                              context: state.context,
                              firstDate: firstDate,
                              lastDate: lastDate);
                          if (showHour &&
                              state.context.mounted &&
                              pickedDate != null) {
                            var selectedHour = await showTimePicker(
                              context: state.context,
                              initialTime: TimeOfDay.fromDateTime(pickedDate),
                            );
                            if (selectedHour != null) {
                              pickedDate = DateTime(
                                pickedDate.year,
                                pickedDate.month,
                                pickedDate.day,
                                selectedHour.hour,
                                selectedHour.minute,
                              );
                            }
                          }
                          if (onTap != null) {
                            onTap(pickedDate);
                          }
                          state.didChange(pickedDate);
                        },
                      ),
                    ],
                  ),
                  if (showHour)
                    Text(
                      initialValue == null || initialValue == KrCommon.never
                          ? '   '
                          : KrCommon.formaterForHour.format(initialValue),
                      style: TextStyle(fontSize: isHintFront ? 10 : 14),
                    ),
                  if (state.hasError) ...[
                    Container(
                      width: 100,
                      color: Colors.red,
                      height: 1,
                    ),
                    Text(
                      state.errorText!,
                      style: const TextStyle(color: Colors.red, fontSize: 10),
                    ),
                  ]
                ],
              ),
            );
          },
        );

  // @override
  // FormFieldState<DateTime> createState() => _MyDateFieldState(maxWidth, onTap);
}

// class _MyDateFieldState extends FormFieldState<DateTime> {
//   _MyDateFieldState(this.maxWidth, this.onTap);

//   final double? maxWidth;
//   final GestureTapCallback? onTap;

//   @override
//   Widget build(BuildContext context) {

//   }
// }
