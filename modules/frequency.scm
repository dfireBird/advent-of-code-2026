(define-module (modules frequency)
  #:export (build-frequency-map))

(use-modules (srfi srfi-1)
             (ice-9 format))

(define (build-frequency-map list)
  (sort
   (fold (λ (elem map)
           (let ((value (assoc-ref map elem)))
             (assoc-set! map elem (if value (+ 1 value) 1))))
         '()
         list)
   (λ (x y) (< (cdr x) (cdr y)))))
