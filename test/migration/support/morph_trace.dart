/// The controller's requested interval, not a measured elapsed duration.
const morphPeriod = Duration(milliseconds: 16);

/// Detached controller presentation at selection or after a timer callback.
class MorphSample {
  const MorphSample(
    this.moduleId,
    this.previousModuleId,
    this.isMorphing,
    this.progress,
  );

  final String moduleId;
  final String? previousModuleId;
  final bool isMorphing;
  final double progress;

  /// Compact row order shared by the host capture and Rust reader.
  List<Object?> toJson() => [moduleId, previousModuleId, isMorphing, progress];
}

/// Captured Mandelbrot → Julia rows for native tests without file access.
/// Index zero is selection; indices 1–36 are post-callback, not notifications.
const morphSamples = [
  MorphSample('julia', 'mandelbrot', true, 0.0),
  MorphSample('julia', 'mandelbrot', true, 0.08103995198902614),
  MorphSample('julia', 'mandelbrot', true, 0.15757887517146785),
  MorphSample('julia', 'mandelbrot', true, 0.22974537037037046),
  MorphSample('julia', 'mandelbrot', true, 0.2976680384087792),
  MorphSample('julia', 'mandelbrot', true, 0.3614754801097392),
  MorphSample('julia', 'mandelbrot', true, 0.42129629629629617),
  MorphSample('julia', 'mandelbrot', true, 0.4772590877914952),
  MorphSample('julia', 'mandelbrot', true, 0.5294924554183813),
  MorphSample('julia', 'mandelbrot', true, 0.578125),
  MorphSample('julia', 'mandelbrot', true, 0.6232853223593964),
  MorphSample('julia', 'mandelbrot', true, 0.6651020233196159),
  MorphSample('julia', 'mandelbrot', true, 0.7037037037037036),
  MorphSample('julia', 'mandelbrot', true, 0.7392189643347051),
  MorphSample('julia', 'mandelbrot', true, 0.7717764060356652),
  MorphSample('julia', 'mandelbrot', true, 0.8015046296296298),
  MorphSample('julia', 'mandelbrot', true, 0.8285322359396433),
  MorphSample('julia', 'mandelbrot', true, 0.8529878257887518),
  MorphSample('julia', 'mandelbrot', true, 0.875),
  MorphSample('julia', 'mandelbrot', true, 0.8946973593964335),
  MorphSample('julia', 'mandelbrot', true, 0.9122085048010974),
  MorphSample('julia', 'mandelbrot', true, 0.9276620370370371),
  MorphSample('julia', 'mandelbrot', true, 0.9411865569272977),
  MorphSample('julia', 'mandelbrot', true, 0.9529106652949245),
  MorphSample('julia', 'mandelbrot', true, 0.9629629629629629),
  MorphSample('julia', 'mandelbrot', true, 0.9714720507544582),
  MorphSample('julia', 'mandelbrot', true, 0.9785665294924554),
  MorphSample('julia', 'mandelbrot', true, 0.984375),
  MorphSample('julia', 'mandelbrot', true, 0.9890260631001372),
  MorphSample('julia', 'mandelbrot', true, 0.9926483196159123),
  MorphSample('julia', 'mandelbrot', true, 0.9953703703703703),
  MorphSample('julia', 'mandelbrot', true, 0.9973208161865569),
  MorphSample('julia', 'mandelbrot', true, 0.9986282578875172),
  MorphSample('julia', 'mandelbrot', true, 0.9994212962962963),
  MorphSample('julia', 'mandelbrot', true, 0.9998285322359396),
  MorphSample('julia', 'mandelbrot', true, 0.9999785665294925),
  MorphSample('julia', null, false, 1.0),
];
