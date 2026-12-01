(define-module (day01)
  #:export (part1 part2))

(use-modules (modules input)
             (modules frequency))
;; `input` is the entire contents of inputs/01.txt as a string.
;; Replace the bodies below with the real solutions.

(define (get-frequency-map-on-input input)
  (let* ((id-list (split-by-line input))
         (id-list (map string->number id-list))
         (frequency-map (build-frequency-map id-list)))
    frequency-map))

(define (part1 input)
  (let* ((frequency-map (get-frequency-map-on-input input))
         (len (length frequency-map))
         (top3 (list-tail frequency-map (- len 3))))
    (apply * (map car top3))))

(define (part2 input)
  (let* ((frequency-map (get-frequency-map-on-input input))
         (bot3 (list-head frequency-map 3)))
    (apply * (map car bot3))))
