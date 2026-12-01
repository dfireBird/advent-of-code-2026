(define-module (modules input)
  #:use-module (ice-9 textual-ports)
  #:export (read-input split-by-line))

(define* (read-input day #:optional (directory "inputs"))
  "Return the contents of the input file for DAY as a string.

DAY may be a number or a string and is zero-padded to two digits, so
both 1 and \"01\" read inputs/01.txt.  DIRECTORY defaults to \"inputs\"
and is resolved relative to the current working directory."
  (let* ((number (if (string? day) (string->number day) day))
         (name (if (< number 10)
                   (string-append "0" (number->string number))
                   (number->string number)))
         (path (string-append directory "/" name ".txt")))
    (string-trim-both (call-with-input-file path get-string-all))))

(define (split-by-line input)
  "Returns the contents of INPUT by splitting on the new lines and
filtering empty lines."
  (map string-trim-both (string-split input #\newline)))
