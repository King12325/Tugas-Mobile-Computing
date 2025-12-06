import 'package:flutter/material.dart';

class CustomToggleSwitch extends StatefulWidget {
  final bool initialValue;
  final Function(bool) onChanged;
  final String label;

  const CustomToggleSwitch({
    Key? key,
    required this.initialValue,
    required this.onChanged,
    required this.label,
  }) : super(key: key);

  @override
  _CustomToggleSwitchState createState() => _CustomToggleSwitchState();
}

class _CustomToggleSwitchState extends State<CustomToggleSwitch>
    with SingleTickerProviderStateMixin {
  late bool _isEnabled;

  @override
  void initState() {
    super.initState();
    _isEnabled = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Label kiri
        Text(
          widget.label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        GestureDetector(
          onTap: () {
            setState(() {
              _isEnabled = !_isEnabled;
            });
            widget.onChanged(_isEnabled);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: 70,
            height: 32,
            padding: const EdgeInsets.symmetric(horizontal: 5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              color: _isEnabled
                  ? Colors.green.withOpacity(0.85)
                  : Colors.red.withOpacity(0.85),
            ),
            child: Stack(
              children: [
                // Icon (berubah sesuai toggle)
                Align(
                  alignment:
                      _isEnabled ? Alignment.centerRight : Alignment.centerLeft,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    transitionBuilder:
                        (Widget child, Animation<double> animation) {
                      return ScaleTransition(scale: animation, child: child);
                    },
                    child: Icon(
                      _isEnabled ? Icons.check_circle : Icons.cancel,
                      key: ValueKey(_isEnabled),
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
