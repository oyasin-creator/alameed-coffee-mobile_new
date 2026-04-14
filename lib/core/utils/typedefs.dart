/// Common type aliases used throughout the codebase.
///
/// Keeping these in one file makes imports trivial and prevents accidental
/// divergence (e.g., two features defining their own [VoidCallback] wrapper).
library;

// ---------------------------------------------------------------------------
// Either types are defined after `fpdart` is installed.
// EitherResult<T> = Either<Failure, T> from fpdart.
//
// See: lib/core/error/failures.dart for Failure definitions.
// ---------------------------------------------------------------------------

/// A generic mapper function.
typedef Mapper<A, B> = B Function(A input);

/// A function that takes no arguments and returns nothing.
typedef SimpleCallback = void Function();

/// JSON map shorthand.
typedef JsonMap = Map<String, dynamic>;
