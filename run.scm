(define-module (run)
  #:export (main))

(use-modules (ice-9 format)
             (modules input))

(define (main args)
  (when (null? args)
    (error "usage: aoc DAY"))
  (let* ((day (car args))
         (module (resolve-module (list (string->symbol (string-append "day" day)))))
         (part1 (module-ref module 'part1))
         (part2 (module-ref module 'part2))
         (input (read-input day)))
    (format #t "part 1: ~a~%" (part1 input))
    (format #t "part 2: ~a~%" (part2 input))))

(main (cdr (command-line)))
