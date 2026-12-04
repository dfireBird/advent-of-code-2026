(define-module (day03)
  #:export (part1 part2))

(use-modules (modules input)
             (srfi srfi-1))

(define (process-input input)
  (let* ((filtered-input (string->list (string-filter (λ (x) (not (eq? x #\newline))) input)))
         (lines (split-by-line input))
         (size (length lines)))
    (cons filtered-input size)))

(define (build-tree-set grid size)
  (reverse
   (cdr
    (fold
     (λ (elem idx-set-pair)
       (let* ((idx (car idx-set-pair))
              (x (euclidean/ idx size))
              (y (modulo idx size))
              (old-list (cdr idx-set-pair))
              (new-list (if (eq? elem #\#)
                            (cons* (cons x y) old-list)
                            old-list)))
         (cons (1+ idx) new-list)))
     (cons 0 (list))
     grid))))

(define (get-square-nums square-fn tree-set coord size)
  (if (eq? size 0)
      0
      (+ (if (every (λ (x) (member x tree-set)) (square-fn coord size)) 1 0)
         (get-square-nums square-fn tree-set coord (1- size)))))

(define (run input square-fn)
  (let* ((processed-input (process-input input))
         (input (car processed-input))
         (size (cdr processed-input))
         (tree-set (build-tree-set input size)))
    (fold (λ (elem prev) (+ prev (get-square-nums square-fn tree-set elem size))) 0 tree-set)))

(define (square-coords coord size)
  (let* ((x (car coord))
         (y (cdr coord))
         (nx (+ x size))
         (ny (+ y size)))
    (if (eq? size 0)
        (list)
        (list (cons x ny) (cons nx y) (cons nx ny)))))

(define (part1 input)
  (run input square-coords))

(define (part2 input)
  "unimplemented")
