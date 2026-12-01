import 'package:flutter/material.dart';
import 'package:kreatic_common/src/common.dart';
import 'package:kreatic_common/src/kr_typedef.dart';

/// Champ de formulaire de sélection de date, avec heure en option
/// ([showHour]).
///
/// [onTap] est appelé avec la date choisie ; annuler le sélecteur ne modifie
/// pas la valeur. Avec [clearable], un bouton permet de vider le champ :
/// [onTap] est alors appelé avec `null`.
class KrDatePicker extends FormField<DateTime> {
  KrDatePicker({
    super.key,
    super.initialValue,
    String? hint,
    NullableDateCallback? onTap,
    double? maxWidth,
    super.validator,
    DateTime? initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
    double minWidth = 0,
    bool showHour = false,
    Color? backgroundColor,
    bool clearable = false,
  }) : super(
          builder: (FormFieldState<DateTime> state) {
            final value = state.value;
            final hasValue = value != null && value != KrCommon.never;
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
                  if (hint != null && hasValue)
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 100),
                      child: Text(
                        hint,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 10),
                      ),
                    ),
                  Row(
                    children: [
                      Text(
                        hasValue
                            ? KrCommon.formaterForDay.format(value)
                            : hint ?? '                  ',
                        style: TextStyle(fontSize: hasValue ? 14 : 10),
                      ),
                      IconButton(
                        icon: const Icon(Icons.calendar_today),
                        onPressed: () async {
                          var pickedDate = await showDatePicker(
                            context: state.context,
                            initialDate: hasValue ? value : initialDate,
                            firstDate: firstDate,
                            lastDate: lastDate,
                          );
                          if (pickedDate == null || !state.mounted) return;
                          if (showHour) {
                            final selectedHour = await showTimePicker(
                              context: state.context,
                              initialTime: TimeOfDay.fromDateTime(
                                  hasValue ? value : pickedDate),
                            );
                            if (!state.mounted) return;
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
                          onTap?.call(pickedDate);
                          state.didChange(pickedDate);
                        },
                      ),
                      if (clearable && hasValue)
                        IconButton(
                          icon: const Icon(Icons.clear),
                          tooltip: 'Effacer la date',
                          onPressed: () {
                            onTap?.call(null);
                            state.didChange(null);
                          },
                        ),
                    ],
                  ),
                  if (showHour)
                    Text(
                      hasValue ? KrCommon.formaterForHour.format(value) : '   ',
                      style: TextStyle(fontSize: hasValue ? 14 : 10),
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
}
