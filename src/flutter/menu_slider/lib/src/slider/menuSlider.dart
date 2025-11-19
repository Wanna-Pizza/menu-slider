import 'package:flutter/material.dart';

class Swithcer extends StatefulWidget {
  final List<dynamic> tabNames;
  final int initialIndex;
  final double? BorderRadius;
  final double height;
  final double menuPadding;
  final double innerPadding;
  final double tabGap;
  final int animationDuration;
  final Curve animationCurve;
  final Color? activeColor;
  final Color? inactiveColor;
  final ValueChanged<int>? onChange;

  const Swithcer({
    super.key,
    required this.tabNames,
    this.initialIndex = 0,
    this.BorderRadius,
    this.height = 40,
    this.menuPadding = 6,
    this.innerPadding = 12,
    this.tabGap = 8,
    this.animationDuration = 500,
    this.animationCurve = Curves.linearToEaseOut,
    this.activeColor,
    this.inactiveColor,
    this.onChange,
  });

  @override
  State<Swithcer> createState() => _SwithcerState();
}

class _SwithcerState extends State<Swithcer> {
  bool pressed = false;
  late int activeIndex;
  double sliderPosition = 0;
  double sliderWidth = 0;
  double? dragOffsetX;
  double? previousDragPosition;

  final GlobalKey _menuKey = GlobalKey();
  late List<double> tabOffsets;
  late List<double> tabWidths;
  late double totalMenuWidth;

  double getTextWidth(String text, TextStyle style) {
    final tp = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout();
    return tp.width;
  }

  @override
  void initState() {
    super.initState();
    activeIndex = widget.initialIndex;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateTabOffsets();
      setState(() {
        sliderPosition = tabOffsets[activeIndex];
        sliderWidth = tabWidths[activeIndex];
      });
    });
  }

  void _updateTabOffsets() {
    final textStyle = Theme.of(context).textTheme.bodyMedium!;
    tabWidths = widget.tabNames
        .map((t) => getTextWidth(t, textStyle) + widget.innerPadding * 2)
        .toList();

    tabOffsets = [];
    double offset = widget.menuPadding;

    for (int i = 0; i < widget.tabNames.length; i++) {
      tabOffsets.add(offset);
      offset += tabWidths[i] + widget.tabGap;
    }

    totalMenuWidth = offset - widget.tabGap + widget.menuPadding;
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.bodyMedium!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeColor = widget.activeColor ?? (isDark ? Colors.white : Colors.white);
    final inactiveColor = widget.inactiveColor ?? (isDark ? Colors.white70 : Colors.black54);

    _updateTabOffsets();

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onPanStart: (details) {
        final menuBox = _menuKey.currentContext!.findRenderObject() as RenderBox;
        final localPosition = menuBox.globalToLocal(details.globalPosition);
        
        // Проверяем, начинается ли драг на слайдере
        final isOnSlider = localPosition.dx >= sliderPosition && 
                          localPosition.dx <= sliderPosition + sliderWidth;
        
        if (isOnSlider) {
          setState(() {
            pressed = true;
            previousDragPosition = null;
            dragOffsetX = localPosition.dx - sliderPosition;
          });
        }
      },
      onPanEnd: (_) {
        setState(() {
          pressed = false;
          double minDist = double.infinity;
          int newIndex = 0;
          final currentSliderCenter = sliderPosition + sliderWidth / 2;
          for (int i = 0; i < tabOffsets.length; i++) {
            final tabCenter = tabOffsets[i] + tabWidths[i] / 2;
            final dist = (currentSliderCenter - tabCenter).abs();
            if (dist < minDist) {
              minDist = dist;
              newIndex = i;
            }
          }
          activeIndex = newIndex;
          sliderPosition = tabOffsets[newIndex];
          sliderWidth = tabWidths[newIndex];
        });
        widget.onChange?.call(activeIndex);
      },
      onPanUpdate: (details) {
        if (!pressed) return;
        
        final menuBox = _menuKey.currentContext!.findRenderObject() as RenderBox;
        final localPosition = menuBox.globalToLocal(details.globalPosition);

        setState(() {
          final currentDragPosition = localPosition.dx;
          final isMovingLeft = previousDragPosition != null && currentDragPosition < previousDragPosition!;
          previousDragPosition = currentDragPosition;

          double newPosition = localPosition.dx - (dragOffsetX ?? sliderWidth / 2);
          newPosition = newPosition.clamp(widget.menuPadding, totalMenuWidth - sliderWidth - widget.menuPadding);
          sliderPosition = newPosition;

          final sliderCenter = sliderPosition + sliderWidth / 2;
          for (int i = 0; i < tabOffsets.length; i++) {
            final tabStart = tabOffsets[i];
            final tabEnd = tabStart + tabWidths[i];
            if (sliderCenter >= tabStart && sliderCenter <= tabEnd) {
              if (activeIndex != i) {
                activeIndex = i;
                final oldWidth = sliderWidth;
                final newWidth = tabWidths[i];
                
                if (isMovingLeft) {
                  final rightEdge = sliderPosition + sliderWidth;
                  sliderPosition = rightEdge - newWidth;
                  dragOffsetX = dragOffsetX! * (newWidth / oldWidth);
                } else {
                }
                
                sliderPosition = sliderPosition.clamp(widget.menuPadding, totalMenuWidth - newWidth - widget.menuPadding);
                sliderWidth = newWidth;
              }
              break;
            }
          }
        });
      },
      child: Container(
        key: _menuKey,
        width: totalMenuWidth,
        height: widget.height,
        decoration: BoxDecoration(
          color: isDark 
              ? Colors.white.withOpacity(0.08)
              : Colors.black.withOpacity(0.1),
          borderRadius: BorderRadius.circular(widget.BorderRadius ?? widget.height / 2),
        ),
        child: Stack(
          children: [
            // Slider
            AnimatedPositioned(
              curve: widget.animationCurve,
              duration: Duration(milliseconds: widget.animationDuration),
              left: sliderPosition,
              top: 0,
              child: IgnorePointer(
                child: AnimatedContainer(
                  duration: Duration(milliseconds: widget.animationDuration),
                  curve: widget.animationCurve,
                  width: sliderWidth,
                  height: widget.height,
                  alignment: Alignment.center,
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: widget.animationDuration),
                    curve: widget.animationCurve,
                    width: sliderWidth,
                    height: widget.height - 10,
                    decoration: BoxDecoration(
                      color: isDark 
                          ? Colors.white.withOpacity(pressed ? 0.2 : 0.15)
                          : Colors.black.withOpacity(pressed ? 0.12 : 0.20),
                      borderRadius: BorderRadius.circular((widget.BorderRadius ?? widget.height / 2) - widget.menuPadding),
                      boxShadow: [
                        BoxShadow(
                          color: isDark
                              ? Colors.black.withOpacity(pressed ? 0.8: 0.0) 
                              : const Color.fromARGB(255, 255, 255, 255).withOpacity(pressed ? 1 : 0.0),
                          blurRadius: 30,
                          offset: Offset(0, 0),
                          blurStyle: BlurStyle.outer,
                        ),
                      ],
                      border: Border(
                        top: BorderSide(
                          color: isDark
                              ? Colors.white.withOpacity(pressed ? 0.4 : 0.3)
                              : const Color.fromARGB(255, 255, 255, 255).withOpacity(pressed ? 0.1 : 0.05),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Tabs
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < widget.tabNames.length; i++)
                  Container(
                    height: widget.height,
                    padding: EdgeInsets.only(
                      left: i == 0 ? widget.menuPadding : 0,
                      right: i == widget.tabNames.length - 1 ? widget.menuPadding : widget.tabGap,
                    ),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          activeIndex = i;
                          sliderPosition = tabOffsets[i];
                          sliderWidth = tabWidths[i];
                        });
                        widget.onChange?.call(i);
                      },
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        width: tabWidths[i],
                        alignment: Alignment.center,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: widget.innerPadding),
                          child: Text(
                            widget.tabNames[i],
                            style: textStyle.copyWith(
                              color: activeIndex == i ? activeColor : inactiveColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}