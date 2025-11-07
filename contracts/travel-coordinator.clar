;; Corporate Travel Management
(define-constant contract-owner tx-sender)
(define-data-var booking-nonce uint u0)
(define-map bookings { booking-id: uint }
    { traveler: principal, destination: (string-utf8 128), cost: uint, approved: bool })
(define-public (create-booking (traveler principal) (destination (string-utf8 128)) (cost uint))
    (let ((booking-id (+ (var-get booking-nonce) u1)))
        (map-set bookings { booking-id: booking-id }
            { traveler: traveler, destination: destination, cost: cost, approved: false })
        (var-set booking-nonce booking-id)
        (ok booking-id)))
(define-read-only (get-booking (booking-id uint))
    (ok (map-get? bookings { booking-id: booking-id })))
