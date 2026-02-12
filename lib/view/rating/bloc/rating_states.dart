class RatingState {
  final Set<String> ratedBookings;

  RatingState({required this.ratedBookings});

  RatingState copyWith({Set<String>? ratedBookings}) {
    return RatingState(
      ratedBookings: ratedBookings ?? this.ratedBookings,
    );
  }
}