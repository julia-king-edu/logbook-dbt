import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../core/models/log_item_config.dart';
import '../../../l10n/app_localizations.dart';
import '../../shared/app_snackbar.dart';

class AddCustomItemWizardDialog extends StatefulWidget {
  const AddCustomItemWizardDialog({
    super.key,
    required this.section,
    required this.existingItems,
    required this.l10n,
    this.initialItem,
  });

  final String section;
  final List<LogItemConfig> existingItems;
  final AppLocalizations l10n;
  final LogItemConfig? initialItem;

  @override
  State<AddCustomItemWizardDialog> createState() =>
      AddCustomItemWizardDialogState();
}

class AddCustomItemWizardDialogState
    extends State<AddCustomItemWizardDialog> {
  int _step = 0; // 0: Title & Type, 1: Min/Max/Interpretation, 2: Values & Meanings

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _unitController = TextEditingController();
  final TextEditingController _numberMinController = TextEditingController();
  final TextEditingController _numberMaxController = TextEditingController();
  final TextEditingController _numberStepsController = TextEditingController();
  final TextEditingController _hintController = TextEditingController();
  final TextEditingController _weeklyTitleController = TextEditingController();
  LogItemType _selectedType = LogItemType.scale;

  int _min = 0;
  int _max = 5;
  String _interpretation = 'negative'; // 'positive', 'negative', 'neutral', 'custom'
  bool _unitPrefix = false;
  bool _allowPartial = false;

  final Map<int, TextEditingController> _meaningControllers = {};
  final Map<int, String> _valueColors = {};

  @override
  void initState() {
    super.initState();
    if (widget.initialItem != null) {
      final it = widget.initialItem!;
      _titleController.text = it.customTitle ?? it.localizedTitle(widget.l10n);
      _selectedType = it.type;
      _min = it.min;
      _max = it.max;
      _interpretation = it.interpretation;
      _allowPartial = it.allowPartial;
      _unitController.text = it.unit;
      _unitPrefix = it.unitPrefix;
      if (it.numberMin != null) {
        _numberMinController.text = '${it.numberMin}';
      }
      if (it.numberMax != null) {
        _numberMaxController.text = '${it.numberMax}';
      }
      if (it.numberSteps.isNotEmpty) {
        _numberStepsController.text = it.numberSteps.join(', ');
      }
      _hintController.text = it.hintText;
      _weeklyTitleController.text = it.weeklyTitle;
      for (final e in it.valueLabels.entries) {
        _meaningControllers[e.key] = TextEditingController(text: e.value);
      }
      for (final e in it.valueColors.entries) {
        _valueColors[e.key] = e.value;
      }
    } else if (widget.section == 'whatHappened') {
      _selectedType = LogItemType.text;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _unitController.dispose();
    _numberMinController.dispose();
    _numberMaxController.dispose();
    _numberStepsController.dispose();
    _hintController.dispose();
    _weeklyTitleController.dispose();
    for (final c in _meaningControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  bool _isTitleInvalid() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return true;
    final lower = title.toLowerCase();
    return widget.existingItems.any((item) {
      if (widget.initialItem != null && item.id == widget.initialItem!.id) {
        return false;
      }
      final t = (item.customTitle ?? item.localizedTitle(widget.l10n))
          .trim()
          .toLowerCase();
      return t == lower;
    });
  }

  void _initValuesStep() {
    for (var v = _min; v <= _max; v++) {
      _meaningControllers[v] ??= TextEditingController();
      _valueColors[v] ??= LogItemConfig.plannedColorName(
        interpretation: _interpretation,
        value: v,
        min: _min,
        max: _max,
      );
    }
  }

  void _finish() {
    final title = _titleController.text.trim();
    if (title.isEmpty || _isTitleInvalid()) return;

    final id = widget.initialItem?.id ??
        'custom_${DateTime.now().millisecondsSinceEpoch}';
    final labels = <int, String>{};
    for (var v = _min; v <= _max; v++) {
      final t = _meaningControllers[v]?.text.trim();
      if (t != null && t.isNotEmpty) {
        labels[v] = t;
      }
    }

    final item = LogItemConfig(
      id: id,
      section: widget.initialItem?.section ?? widget.section,
      type: _selectedType,
      customTitle: title,
      min: _selectedType == LogItemType.scale ? _min : 0,
      max: _selectedType == LogItemType.scale ? _max : 5,
      interpretation:
          (_selectedType == LogItemType.scale ||
                  _selectedType == LogItemType.toggle)
              ? _interpretation
              : 'neutral',
      allowPartial:
          _selectedType == LogItemType.toggle ? _allowPartial : false,
      valueLabels: labels,
      valueColors: _selectedType == LogItemType.scale ? _valueColors : const {},
      unit: _selectedType == LogItemType.number
          ? _unitController.text.trim()
          : (widget.initialItem?.unit ?? ''),
      unitPrefix: _selectedType == LogItemType.number
          ? _unitPrefix
          : (widget.initialItem?.unitPrefix ?? false),
      numberMin: _selectedType == LogItemType.number
          ? int.tryParse(_numberMinController.text.trim())
          : widget.initialItem?.numberMin,
      numberMax: _selectedType == LogItemType.number
          ? int.tryParse(_numberMaxController.text.trim())
          : widget.initialItem?.numberMax,
      numberSteps: _selectedType == LogItemType.number
          ? _numberStepsController.text
              .split(RegExp(r'[,\s]+'))
              .map((s) => int.tryParse(s.trim()))
              .whereType<int>()
              .where((v) => v != 0)
              .toList()
          : (widget.initialItem?.numberSteps ?? const []),
      hintText: _selectedType == LogItemType.text
          ? _hintController.text.trim()
          : (widget.initialItem?.hintText ?? ''),
      weeklyTitle: (widget.initialItem?.section ?? widget.section) ==
              'whatHappened'
          ? _weeklyTitleController.text.trim()
          : (widget.initialItem?.weeklyTitle ?? ''),
      enabled: widget.initialItem?.enabled ?? true,
      archived: widget.initialItem?.archived ?? false,
    );
    Navigator.pop(context, item);
  }

  Future<void> _pickColorForValue(int value) async {
    final options = [
      (
        'positiveGreen',
        widget.l10n.colorPositiveGreen,
        LogbookColors.positiveGreen,
      ),
      ('default', widget.l10n.colorDefault, LogbookColors.aqua),
      ('amber', widget.l10n.colorAmber, LogbookColors.amber),
      ('coral', widget.l10n.colorCoral, LogbookColors.coral),
    ];

    final chosen = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        backgroundColor: LogbookColors.panel,
        title: Text('${widget.l10n.interpretationLabel}: $value'),
        children: [
          for (final (key, label, color) in options)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, key),
              child: Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Text(
                    label,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
        ],
      ),
    );

    if (chosen != null) {
      setState(() {
        _valueColors[value] = chosen;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    switch (_step) {
      case 1:
        return switch (_selectedType) {
          LogItemType.scale => _buildStep1ScaleParams(),
          LogItemType.toggle => _buildStep1ToggleParams(),
          LogItemType.number => _buildStep1NumberParams(),
          LogItemType.text => _buildStep1TextParams(),
          LogItemType.entityGroup => _buildStep0TitleAndType(),
        };
      case 2:
        return _buildStep2Values();
      case 0:
      default:
        return _buildStep0TitleAndType();
    }
  }

  Widget _buildStep0TitleAndType() {
    return AlertDialog(
      backgroundColor: LogbookColors.panel,
      title: Text(
        widget.initialItem != null
            ? widget.l10n.editItem
            : widget.l10n.addField,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textLarge,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _titleController,
            autofocus: true,
            decoration: InputDecoration(
              labelText: widget.l10n.fieldTitle,
            ),
          ),
          const SizedBox(height: LogbookGaps.medium),
          Text(
            widget.l10n.fieldType,
            style: TextStyle(
              color: LogbookColors.muted,
              fontSize: LogbookFontSizes.textSmall,
            ),
          ),
          DropdownButton<LogItemType>(
            value: _selectedType,
            isExpanded: true,
            dropdownColor: LogbookColors.panel,
            items: [
              if (widget.section != 'whatHappened') ...[
                DropdownMenuItem(
                  value: LogItemType.scale,
                  child: Text(
                    widget.l10n.typeScale,
                    style: const TextStyle(
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                ),
                DropdownMenuItem(
                  value: LogItemType.toggle,
                  child: Text(
                    widget.l10n.typeToggle,
                    style: const TextStyle(
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                ),
                DropdownMenuItem(
                  value: LogItemType.number,
                  child: Text(
                    widget.l10n.typeNumber,
                    style: const TextStyle(
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                ),
              ],
              DropdownMenuItem(
                value: LogItemType.text,
                child: Text(
                  widget.l10n.typeText,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
              ),
            ],
            onChanged: widget.section == 'whatHappened'
                ? null
                : (val) {
                    if (val != null) {
                      setState(() {
                        _selectedType = val;
                        if (widget.initialItem == null &&
                            val == LogItemType.toggle) {
                          _interpretation = 'positive';
                        }
                      });
                    }
                  },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(widget.l10n.cancel),
        ),
        FilledButton(
          onPressed: () {
            final title = _titleController.text.trim();
            if (title.isEmpty || _isTitleInvalid()) {
              showAppSnackBar(context, widget.l10n.nameCannotBeBlankOrDuplicate);
              return;
            }
            setState(() => _step = 1);
          },
          child: Text(widget.l10n.nextStep),
        ),
      ],
    );
  }

  Widget _buildStep1ToggleParams() {
    return AlertDialog(
      backgroundColor: LogbookColors.panel,
      title: Text(
        '${_titleController.text.trim()} – ${widget.l10n.typeToggle}',
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textLarge,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.l10n.interpretationLabel,
            style: TextStyle(
              color: LogbookColors.muted,
              fontSize: LogbookFontSizes.textSmall,
            ),
          ),
          DropdownButton<String>(
            value: (_interpretation == 'positive' ||
                    _interpretation == 'negative' ||
                    _interpretation == 'neutral')
                ? _interpretation
                : 'neutral',
            isExpanded: true,
            dropdownColor: LogbookColors.panel,
            items: [
              DropdownMenuItem(
                value: 'positive',
                child: Text(
                  widget.l10n.interpretationPositive,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
              ),
              DropdownMenuItem(
                value: 'negative',
                child: Text(
                  widget.l10n.interpretationNegative,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
              ),
              DropdownMenuItem(
                value: 'neutral',
                child: Text(
                  widget.l10n.interpretationNeutral,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
              ),
            ],
            onChanged: (val) {
              if (val != null) {
                setState(() => _interpretation = val);
              }
            },
          ),
          const SizedBox(height: LogbookGaps.small),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            title: Text(
              widget.l10n.allowPartialToggleLabel,
              style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
            ),
            value: _allowPartial,
            activeThumbColor: LogbookColors.aqua,
            onChanged: (val) => setState(() => _allowPartial = val),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => setState(() => _step = 0),
          child: Text(widget.l10n.back),
        ),
        FilledButton(
          onPressed: _finish,
          child: Text(
            widget.initialItem != null ? widget.l10n.save : widget.l10n.add,
          ),
        ),
      ],
    );
  }

  bool _validateNumberParams() {
    final minText = _numberMinController.text.trim();
    final maxText = _numberMaxController.text.trim();
    final minVal = minText.isEmpty ? null : int.tryParse(minText);
    final maxVal = maxText.isEmpty ? null : int.tryParse(maxText);
    if ((minText.isNotEmpty && minVal == null) ||
        (maxText.isNotEmpty && maxVal == null) ||
        (minVal != null && maxVal != null && minVal >= maxVal)) {
      showAppSnackBar(context, widget.l10n.invalidNumberRange);
      return false;
    }

    final stepsText = _numberStepsController.text.trim();
    if (stepsText.isNotEmpty) {
      final parts = stepsText.split(',').map((s) => s.trim()).toList();
      final valid = parts.every((p) {
        final v = int.tryParse(p);
        return p.isNotEmpty && v != null && v != 0;
      });
      if (!valid) {
        showAppSnackBar(context, widget.l10n.invalidNumberSteps);
        return false;
      }
    }
    return true;
  }

  Widget _buildStep1NumberParams() {
    return AlertDialog(
      backgroundColor: LogbookColors.panel,
      title: Text(
        '${_titleController.text.trim()} – ${widget.l10n.typeNumber}',
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textLarge,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: TextField(
                    controller: _unitController,
                    decoration: InputDecoration(
                      labelText: widget.l10n.unitLabel,
                      hintText: widget.l10n.unitHint,
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: LogbookGaps.small),
                Text(
                  widget.l10n.unitPreLabel,
                  style: TextStyle(
                    color: _unitPrefix
                        ? LogbookColors.aqua
                        : LogbookColors.muted,
                    fontSize: LogbookFontSizes.textSmall,
                    fontWeight:
                        _unitPrefix ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
                Switch(
                  value: !_unitPrefix,
                  activeThumbColor: LogbookColors.aqua,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  onChanged: (isPost) => setState(() => _unitPrefix = !isPost),
                ),
                Text(
                  widget.l10n.unitPostLabel,
                  style: TextStyle(
                    color: !_unitPrefix
                        ? LogbookColors.aqua
                        : LogbookColors.muted,
                    fontSize: LogbookFontSizes.textSmall,
                    fontWeight:
                        !_unitPrefix ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: LogbookGaps.medium),
            Text(
              widget.l10n.numberRangeLabel,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
            const SizedBox(height: LogbookGaps.small),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _numberMinController,
                    keyboardType: const TextInputType.numberWithOptions(
                      signed: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[-\d]')),
                    ],
                    decoration: InputDecoration(
                      hintText: widget.l10n.numberMinLabel,
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: LogbookGaps.medium),
                Expanded(
                  child: TextField(
                    controller: _numberMaxController,
                    keyboardType: const TextInputType.numberWithOptions(
                      signed: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[-\d]')),
                    ],
                    decoration: InputDecoration(
                      hintText: widget.l10n.numberMaxLabel,
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: LogbookGaps.medium),
            TextField(
              controller: _numberStepsController,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[\d,\s-]')),
              ],
              decoration: InputDecoration(
                labelText: widget.l10n.numberStepsLabel,
                hintText: widget.l10n.numberStepsHint,
                isDense: true,
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => setState(() => _step = 0),
          child: Text(widget.l10n.back),
        ),
        FilledButton(
          onPressed: () {
            if (_validateNumberParams()) {
              _finish();
            }
          },
          child: Text(
            widget.initialItem != null ? widget.l10n.save : widget.l10n.add,
          ),
        ),
      ],
    );
  }

  Widget _buildStep1TextParams() {
    return AlertDialog(
      backgroundColor: LogbookColors.panel,
      title: Text(
        '${_titleController.text.trim()} – ${widget.l10n.typeText}',
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textLarge,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _hintController,
            decoration: InputDecoration(
              labelText: widget.l10n.placeholderTextLabel,
              hintText: widget.l10n.placeholderTextHint,
            ),
          ),
          if ((widget.initialItem?.section ?? widget.section) ==
              'whatHappened') ...[
            const SizedBox(height: LogbookGaps.medium),
            TextField(
              controller: _weeklyTitleController,
              decoration: InputDecoration(
                labelText: widget.l10n.weeklyHighlightTitleLabel,
                hintText: widget.l10n.weeklyHighlightTitleHint,
              ),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => setState(() => _step = 0),
          child: Text(widget.l10n.back),
        ),
        FilledButton(
          onPressed: _finish,
          child: Text(
            widget.initialItem != null ? widget.l10n.save : widget.l10n.add,
          ),
        ),
      ],
    );
  }

  Widget _buildStep1ScaleParams() {
    return AlertDialog(
      backgroundColor: LogbookColors.panel,
      title: Text(
        '${_titleController.text.trim()} – ${widget.l10n.typeScale}',
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textLarge,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.l10n.scaleMinLabel,
                        style: TextStyle(
                          color: LogbookColors.muted,
                          fontSize: LogbookFontSizes.textSmall,
                        ),
                      ),
                      DropdownButton<int>(
                        value: _min,
                        isExpanded: true,
                        dropdownColor: LogbookColors.panel,
                        items: [
                          for (var i = 0; i <= 5; i++)
                            DropdownMenuItem(
                              value: i,
                              child: Text('$i'),
                            ),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setState(() {
                              _min = val;
                              if (_max <= _min) {
                                _max = (_min + 1).clamp(0, 6);
                              }
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: LogbookGaps.medium),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.l10n.scaleMaxLabel,
                        style: TextStyle(
                          color: LogbookColors.muted,
                          fontSize: LogbookFontSizes.textSmall,
                        ),
                      ),
                      DropdownButton<int>(
                        value: _max,
                        isExpanded: true,
                        dropdownColor: LogbookColors.panel,
                        items: [
                          for (var i = _min + 1; i <= 6; i++)
                            DropdownMenuItem(
                              value: i,
                              child: Text('$i'),
                            ),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _max = val);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: LogbookGaps.medium),
            Text(
              widget.l10n.interpretationLabel,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
            DropdownButton<String>(
              value: _interpretation,
              isExpanded: true,
              dropdownColor: LogbookColors.panel,
              items: [
                DropdownMenuItem(
                  value: 'positive',
                  child: Text(
                    widget.l10n.interpretationPositive,
                    style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                  ),
                ),
                DropdownMenuItem(
                  value: 'negative',
                  child: Text(
                    widget.l10n.interpretationNegative,
                    style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                  ),
                ),
                DropdownMenuItem(
                  value: 'neutral',
                  child: Text(
                    widget.l10n.interpretationNeutral,
                    style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                  ),
                ),
                DropdownMenuItem(
                  value: 'custom',
                  child: Text(
                    widget.l10n.interpretationCustom,
                    style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                  ),
                ),
              ],
              onChanged: (val) {
                if (val != null) {
                  setState(() => _interpretation = val);
                }
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => setState(() => _step = 0),
          child: Text(widget.l10n.back),
        ),
        FilledButton(
          onPressed: () {
            _initValuesStep();
            setState(() => _step = 2);
          },
          child: Text(widget.l10n.nextStep),
        ),
      ],
    );
  }

  Widget _buildStep2Values() {
    return AlertDialog(
      backgroundColor: LogbookColors.panel,
      title: Text(
        widget.l10n.scaleStepValuesTitle,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textLarge,
        ),
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.l10n.scaleStepValuesSubtitle,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textSmall,
                ),
              ),
              const SizedBox(height: LogbookGaps.medium),
              for (var v = _min; v <= _max; v++) ...[
                Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: LogItemConfig.resolveColor(
                          _valueColors[v] ?? 'default',
                        ),
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '$v',
                        style: TextStyle(
                          color: LogbookColors.ink,
                          fontWeight: FontWeight.w800,
                          fontSize: LogbookFontSizes.textSmall,
                        ),
                      ),
                    ),
                    const SizedBox(width: LogbookGaps.small),
                    Expanded(
                      child: TextField(
                        controller: _meaningControllers[v],
                        decoration: InputDecoration(
                          hintText: '$v: ${widget.l10n.substantiveMeaningHint}',
                          hintStyle: TextStyle(
                            color: LogbookColors.muted,
                            fontSize: LogbookFontSizes.textSmall,
                            fontStyle: FontStyle.italic,
                          ),
                          isDense: true,
                          filled: true,
                          fillColor: LogbookColors.ink.withValues(alpha: .3),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(LogbookRadii.medium),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    if (_interpretation == 'custom') ...[
                      const SizedBox(width: LogbookGaps.small),
                      InkWell(
                        borderRadius: BorderRadius.circular(LogbookRadii.pill),
                        onTap: () => _pickColorForValue(v),
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: LogbookColors.panelLight,
                              width: 2,
                            ),
                          ),
                          child: Container(
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              color: LogItemConfig.resolveColor(
                                _valueColors[v] ?? 'default',
                              ),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: LogbookGaps.small),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => setState(() => _step = 1),
          child: Text(widget.l10n.back),
        ),
        FilledButton(
          onPressed: _finish,
          child: Text(widget.l10n.add),
        ),
      ],
    );
  }
}
