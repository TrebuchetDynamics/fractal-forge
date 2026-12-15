import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:vector_math/vector_math_64.dart';

class CountingPanView extends FractalViewState {
  CountingPanView()
      : super(
          pan: Vector2(0.375, -0.625),
          zoom: 2.75,
          rotation: Vector3.zero(),
        );

  int reads = 0;

  @override
  Vector2 get pan {
    reads++;
    return super.pan;
  }
}
