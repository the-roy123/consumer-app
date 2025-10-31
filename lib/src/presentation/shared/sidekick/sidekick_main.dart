// import 'package:flutter/foundation.dart';
// import 'package:flutter/widgets.dart';

// typedef SidekickFlightShuttleBuilder = Widget Function(
//   BuildContext flightContext,
//   Animation<double> animation,
//   SidekickFlightDirection flightDirection,
//   BuildContext fromSidekickContext,
//   BuildContext toSidekickContext,
// );

// typedef SidekickAnimationBuilder = Animation<double> Function(
//   Animation<double> animation,
// );

// typedef _OnFlightEnded = void Function(_SidekickFlight flight);

// Animation<double> _sameAnimation(Animation<double> animation) => animation;

// enum SidekickFlightDirection {
//   toTarget,

//   toSource,
// }

// Rect _globalBoundingBoxFor(BuildContext context) {
//   final RenderObject? box = context.findRenderObject();

//   return MatrixUtils.transformRect(box!.getTransformTo(null), Rect.zero);
// }

// class Sidekick extends StatefulWidget {
//   const Sidekick({
//     Key? key,
//     required this.tag,
//     this.targetTag,
//     this.createRectTween,
//     this.flightShuttleBuilder,
//     this.placeholderBuilder,
//     required SidekickAnimationBuilder animationBuilder,
//     required this.child,
//   })  : animationBuilder = animationBuilder,
//         super(key: key);

//   final Object tag;
//   final Object? targetTag;
//   final CreateRectTween? createRectTween;
//   final Widget? child;
//   final SidekickFlightShuttleBuilder? flightShuttleBuilder;
//   final TransitionBuilder? placeholderBuilder;
//   final SidekickAnimationBuilder? animationBuilder;

//   static Map<Object, _SidekickState> _allSidekicksFor(BuildContext context) {
//     final Map<Object, _SidekickState> result = <Object, _SidekickState>{};
//     void visitor(Element element) {
//       if (element.widget is Sidekick) {
//         final StatefulElement sidekick = element;
//         final Sidekick sidekickWidget = element.widget;
//         final Object tag = sidekickWidget.tag;
//         assert(tag != null);
//         assert(() {
//           if (result.containsKey(tag)) {
//             throw FlutterError(
//                 'There are multiple sidekicks that share the same tag within a subtree.\n'
//                 'Within each subtree for which sidekicks are to be animated, '
//                 'each Sidekick must have a unique non-null tag.\n'
//                 'In this case, multiple sidekicks had the following tag: $tag\n'
//                 'Here is the subtree for one of the offending sidekicks:\n'
//                 '${element.toStringDeep(prefixLineOne: "# ")}');
//           }
//           return true;
//         }());
//         final _SidekickState sidekickState = sidekick.state;
//         result[tag] = sidekickState;
//       }
//       element.visitChildren(visitor);
//     }

//     context.visitChildElements(visitor);
//     return result;
//   }

//   @override
//   _SidekickState createState() => _SidekickState();

//   @override
//   void debugFillProperties(DiagnosticPropertiesBuilder properties) {
//     super.debugFillProperties(properties);
//     properties.add(DiagnosticsProperty<Object>('tag', tag));
//   }
// }

// class _SidekickState extends State<Sidekick> with TickerProviderStateMixin {
//   final GlobalKey _key = GlobalKey();
//   Size _placeholderSize;

//   void startFlight() {
//     assert(mounted);
//     final RenderBox box = context.findRenderObject();
//     assert(box != null && box.hasSize);
//     setState(() {
//       _placeholderSize = box.size;
//     });
//   }

//   void endFlight() {
//     if (mounted) {
//       setState(() {
//         _placeholderSize = Size.zero;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_placeholderSize != null) {
//       if (widget.placeholderBuilder == null) {
//         return SizedBox(
//           width: _placeholderSize.width,
//           height: _placeholderSize.height,
//         );
//       } else {
//         return widget.placeholderBuilder(context, widget.child);
//       }
//     }
//     return KeyedSubtree(
//       key: _key,
//       child: widget.child,
//     );
//   }
// }

// class _SidekickFlightManifest {
//   _SidekickFlightManifest({
//     required this.type,
//     required this.overlay,
//     required this.rect,
//     required this.fromSidekick,
//     required this.toSidekick,
//     required this.createRectTween,
//     required this.shuttleBuilder,
//     required this.animationController,
//   }) : assert((type == SidekickFlightDirection.toTarget &&
//                 fromSidekick.widget.targetTag == toSidekick.widget.tag) ||
//             (type == SidekickFlightDirection.toSource &&
//                 toSidekick.widget.targetTag == fromSidekick.widget.tag));

//   final SidekickFlightDirection type;
//   final OverlayState overlay;
//   final Rect rect;
//   final _SidekickState fromSidekick;
//   final _SidekickState toSidekick;
//   final CreateRectTween createRectTween;
//   final SidekickFlightShuttleBuilder shuttleBuilder;
//   final Animation<double> animationController;

//   Object get tag => fromSidekick.widget.tag;

//   Object get targetTag => toSidekick.widget.tag;

//   Animation<double> get animation {
//     return fromSidekick.widget.animationBuilder!(animationController);
//   }

//   @override
//   String toString() {
//     return '_SidekickFlightManifest($type from $tag to $targetTag';
//   }
// }

// class _SidekickFlight {
//   _SidekickFlight(this.onFlightEnded) {
//     _proxyAnimation = ProxyAnimation()
//       ..addStatusListener(_handleAnimationUpdate);
//   }

//   final _OnFlightEnded onFlightEnded;

//   Tween<Rect> sidekickRectTween;
//   Widget shuttle;

//   Animation<double> _sidekickOpacity = kAlwaysCompleteAnimation;
//   ProxyAnimation _proxyAnimation;
//   _SidekickFlightManifest manifest;
//   OverlayEntry overlayEntry;
//   bool _aborted = false;

//   Tween<Rect> _doCreateRectTween(Rect begin, Rect end) {
//     final CreateRectTween createRectTween =
//         manifest.toSidekick.widget.createRectTween ?? manifest.createRectTween;
//     if (createRectTween != null) return createRectTween(begin, end);
//     return RectTween(begin: begin, end: end);
//   }

//   static final Animatable<double> _reverseTween =
//       Tween<double>(begin: 1.0, end: 0.0);

//   Widget _buildOverlay(BuildContext context) {
//     assert(manifest != null);
//     shuttle ??= manifest.shuttleBuilder(
//       context,
//       manifest.animation,
//       manifest.type,
//       manifest.fromSidekick.context,
//       manifest.toSidekick.context,
//     );
//     assert(shuttle != null);

//     return AnimatedBuilder(
//       animation: _proxyAnimation,
//       child: shuttle,
//       builder: (BuildContext context, Widget child) {
//         final RenderBox toSidekickBox =
//             manifest.toSidekick.context?.findRenderObject();
//         if (_aborted || toSidekickBox == null || !toSidekickBox.attached) {
//           if (_sidekickOpacity.isCompleted) {
//             _sidekickOpacity = _proxyAnimation.drive(
//               _reverseTween.chain(CurveTween(
//                   curve: Interval(_proxyAnimation.value.clamp(0.0, 1.0), 1.0))),
//             );
//           }
//         } else if (toSidekickBox.hasSize) {
//           final Offset toSidekickOrigin =
//               toSidekickBox.localToGlobal(Offset.zero);
//           if (toSidekickOrigin != sidekickRectTween.end.topLeft) {
//             final Rect sidekickRectEnd =
//                 toSidekickOrigin & sidekickRectTween.end.size;
//             sidekickRectTween =
//                 _doCreateRectTween(sidekickRectTween.begin, sidekickRectEnd);
//           }
//         }

//         final Rect rect = sidekickRectTween.evaluate(_proxyAnimation);
//         final Size size = manifest.rect.size;
//         final RelativeRect offsets = RelativeRect.fromSize(rect, size);

//         return Positioned(
//           left: offsets.left,
//           top: offsets.top,
//           width: rect.width,
//           height: rect.height,
//           child: IgnorePointer(
//             child: RepaintBoundary(
//               child: Opacity(
//                 opacity: _sidekickOpacity.value,
//                 child: child,
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   void _handleAnimationUpdate(AnimationStatus status) {
//     if (status == AnimationStatus.completed ||
//         status == AnimationStatus.dismissed) {
//       _proxyAnimation.parent = null;

//       assert(overlayEntry != null);
//       overlayEntry.remove();
//       overlayEntry = null;

//       manifest.toSidekick.endFlight();
//       onFlightEnded(this);
//     }
//   }

//   void start(_SidekickFlightManifest initialManifest) {
//     assert(!_aborted);
//     manifest = initialManifest;

//     if (manifest.type == SidekickFlightDirection.toSource)
//       _proxyAnimation.parent = ReverseAnimation(manifest.animation);
//     else
//       _proxyAnimation.parent = manifest.animation;

//     manifest.fromSidekick.startFlight();
//     manifest.toSidekick.startFlight();

//     sidekickRectTween = _doCreateRectTween(
//       _globalBoundingBoxFor(manifest.fromSidekick.context),
//       _globalBoundingBoxFor(manifest.toSidekick.context),
//     );

//     overlayEntry = OverlayEntry(builder: _buildOverlay);
//     manifest.overlay.insert(overlayEntry);
//   }

//   void divert(_SidekickFlightManifest newManifest) {
//     assert(manifest.tag == newManifest.tag);

//     if (manifest.type == SidekickFlightDirection.toTarget &&
//         newManifest.type == SidekickFlightDirection.toSource) {
//       assert(newManifest.animation.status == AnimationStatus.reverse);
//       assert(manifest.fromSidekick == newManifest.toSidekick);
//       assert(manifest.toSidekick == newManifest.fromSidekick);

//       _proxyAnimation.parent = ReverseAnimation(newManifest.animation);
//       sidekickRectTween = ReverseTween<Rect>(sidekickRectTween);
//     } else if (manifest.type == SidekickFlightDirection.toSource &&
//         newManifest.type == SidekickFlightDirection.toTarget) {
//       assert(newManifest.animation.status == AnimationStatus.forward);
//       assert(manifest.toSidekick == newManifest.fromSidekick);

//       _proxyAnimation.parent = newManifest.animation.drive(
//         Tween<double>(
//           begin: manifest.animation.value,
//           end: 1.0,
//         ),
//       );

//       if (manifest.fromSidekick != newManifest.toSidekick) {
//         manifest.fromSidekick.endFlight();
//         newManifest.toSidekick.startFlight();
//         sidekickRectTween = _doCreateRectTween(sidekickRectTween.end,
//             _globalBoundingBoxFor(newManifest.toSidekick.context));
//       } else {
//         sidekickRectTween =
//             _doCreateRectTween(sidekickRectTween.end, sidekickRectTween.begin);
//       }
//     } else {
//       assert(manifest.fromSidekick != newManifest.fromSidekick);
//       assert(manifest.toSidekick != newManifest.toSidekick);

//       sidekickRectTween = _doCreateRectTween(
//           sidekickRectTween.evaluate(_proxyAnimation),
//           _globalBoundingBoxFor(newManifest.toSidekick.context));
//       shuttle = null;

//       if (newManifest.type == SidekickFlightDirection.toSource)
//         _proxyAnimation.parent = ReverseAnimation(newManifest.animation);
//       else
//         _proxyAnimation.parent = newManifest.animation;

//       manifest.fromSidekick.endFlight();
//       manifest.toSidekick.endFlight();

//       newManifest.fromSidekick.startFlight();
//       newManifest.toSidekick.startFlight();

//       overlayEntry.markNeedsBuild();
//     }

//     _aborted = false;
//     manifest = newManifest;
//   }

//   void abort() {
//     _aborted = true;
//   }

//   @override
//   String toString() {
//     final Object tag = manifest.tag;
//     final Object targetTag = manifest.targetTag;
//     return 'SidekickFlight(from: $tag, to: $targetTag, ${_proxyAnimation.parent})';
//   }
// }

// class SidekickController extends Animation<double> {
//   SidekickController({
//     this.createRectTween,
//     Duration duration = const Duration(milliseconds: 300),
//     @required TickerProvider vsync,
//   })  : assert(vsync != null),
//         assert(duration != null),
//         _controller = AnimationController(
//           vsync: vsync,
//           duration: duration,
//         );

//   final CreateRectTween createRectTween;

//   final AnimationController _controller;

//   @override
//   void addListener(VoidCallback listener) {
//     _controller.addListener(listener);
//   }

//   @override
//   void removeListener(VoidCallback listener) {
//     _controller.removeListener(listener);
//   }

//   @override
//   void addStatusListener(AnimationStatusListener listener) {
//     _controller.addStatusListener(listener);
//   }

//   @override
//   void removeStatusListener(AnimationStatusListener listener) {
//     _controller.removeStatusListener(listener);
//   }

//   AnimationStatus get status => _controller.status;

//   @override
//   double get value => _controller.value;

//   @mustCallSuper
//   void dispose() {
//     _controller?.dispose();
//   }

//   final Map<Object, _SidekickFlight> _flights = <Object, _SidekickFlight>{};

//   TickerFuture move(
//     BuildContext context,
//     SidekickFlightDirection direction, {
//     List<Object> tags,
//   }) {
//     assert(direction != null);
//     if (direction == SidekickFlightDirection.toTarget) {
//       return moveToTarget(context, tags: tags);
//     } else {
//       return moveToSource(context, tags: tags);
//     }
//   }

//   TickerFuture moveToTarget(
//     BuildContext context, {
//     List<Object> tags,
//   }) {
//     _controller.reset();
//     if (status == AnimationStatus.forward ||
//         status == AnimationStatus.completed) {
//       return TickerFuture.complete();
//     }

//     WidgetsBinding.instance.addPostFrameCallback((Duration value) {
//       _startSidekickTransition(context, SidekickFlightDirection.toTarget, tags);
//     });
//     return _controller.forward();
//   }

//   TickerFuture moveToSource(
//     BuildContext context, {
//     List<Object> tags,
//   }) {
//     _controller.value = 1.0;
//     if (status == AnimationStatus.reverse ||
//         status == AnimationStatus.dismissed) {
//       return TickerFuture.complete();
//     }

//     WidgetsBinding.instance.addPostFrameCallback((Duration value) {
//       _startSidekickTransition(context, SidekickFlightDirection.toSource, tags);
//     });
//     return _controller.reverse();
//   }

//   void _startSidekickTransition(
//     BuildContext context,
//     SidekickFlightDirection flightType,
//     List<Object> tags,
//   ) {
//     final Rect rect = _globalBoundingBoxFor(context);

//     final Map<Object, _SidekickState> sidekicks =
//         Sidekick._allSidekicksFor(context);

//     for (Object tag in tags ?? sidekicks.keys) {
//       final _SidekickState sidekick = sidekicks[tag];
//       if (sidekick != null) {
//         Object targetTag = sidekick.widget.targetTag;
//         if (flightType == SidekickFlightDirection.toSource) {
//           final Object tempTag = tag;
//           tag = targetTag;
//           targetTag = tempTag;
//         }

//         if (sidekicks[tag] != null) {
//           final Sidekick fromSidekick = sidekicks[tag].widget;
//           final Sidekick toSidekick = sidekicks[targetTag]?.widget;

//           if (toSidekick != null) {
//             final SidekickFlightShuttleBuilder fromShuttleBuilder =
//                 fromSidekick.flightShuttleBuilder;
//             final SidekickFlightShuttleBuilder toShuttleBuilder =
//                 toSidekick.flightShuttleBuilder;

//             final _SidekickFlightManifest manifest = _SidekickFlightManifest(
//               type: flightType,
//               overlay: Overlay.of(context),
//               rect: rect,
//               fromSidekick: sidekicks[tag],
//               toSidekick: sidekicks[targetTag],
//               createRectTween: createRectTween,
//               shuttleBuilder: toShuttleBuilder ??
//                   fromShuttleBuilder ??
//                   _defaultSidekickFlightShuttleBuilder,
//               animationController: _controller.view,
//             );

//             if (_flights[tag] != null) {
//               _flights[tag].divert(manifest);
//             } else {
//               _flights[tag] = _SidekickFlight(_handleFlightEnded)
//                 ..start(manifest);
//             }
//           } else if (_flights[tag] != null) {
//             _flights[tag].abort();
//           }
//         }
//       }
//     }
//   }

//   void _handleFlightEnded(_SidekickFlight flight) {
//     _flights.remove(flight.manifest.tag);
//   }

//   static final SidekickFlightShuttleBuilder
//       _defaultSidekickFlightShuttleBuilder = (
//     BuildContext flightContext,
//     Animation<double> animation,
//     SidekickFlightDirection flightDirection,
//     BuildContext fromSidekickContext,
//     BuildContext toSidekickContext,
//   ) {
//     final Sidekick toSidekick = toSidekickContext.widget;
//     return toSidekick.child;
//   };
// }
