enum JobStatus {
  requested,
  quoted,
  selected,
  booked,
  paid,
  inProgress,
  completed,
  cancelled,
}

enum QuoteStatus { submitted, viewed, accepted, declined, expired }

enum BookingStatus { pending, confirmed, rescheduled, cancelled, completed }

enum PaymentType { deposit, finalPayment }

enum PaymentStatus { created, pending, succeeded, failed, refunded }
