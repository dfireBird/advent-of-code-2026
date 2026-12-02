(define-module (day02)
  #:export (part1 part2))

(use-modules (modules frequency))

(define color-score '((#\r . 6)
                      (#\o . 5)
                      (#\y . 4)
                      (#\g . 3)
                      (#\b . 2)
                      (#\v . 1)))

(define color-score-2 '((#\o . 5)
                        (#\y . 4)
                        (#\g . 3)
                        (#\b . 2)
                        (#\v . 1)
                        (#\r . 0)))

(define (distance-mod dist)
  (let ((value (modulo dist 6)))
    (if (eq? value 0) 6 value)))

(define (distance from to)
  (distance-mod
   (-
    (assoc-ref color-score from)
    (assoc-ref color-score to))))

(define (part1 input)
  (cdr (string-fold
        (λ (next current-distance-pair)
          (cons next (+
                      (cdr current-distance-pair)
                      (distance (car current-distance-pair) next))))
        '(#\r . 0)
        input)))

(define (part2 input)
  (part1
   (sort input (λ (x y)
                 (<
                  (assoc-ref color-score-2 x)
                  (assoc-ref color-score-2 y))))))
