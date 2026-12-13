;; Constants
(setq nil ())

;; Types
(setq t-int (? 1))
(setq t-cons (? (cons 1)))

;; Log levels
(setq LOG_ALLOC 0)
(setq LOG_DEBUG 1)
(setq LOG_INFO 2)
(setq LOG_WARNING 3)
(setq LOG_ERROR 4)

;; Logical not
(setq not (lambda (x) (if x nil 1)))

;; Arithmetic modulo
(setq mod (lambda (x y) (- x (* y (/ x y)))))

;; List
(setq list (lambda (() . args) args))

;; Variadic logical operators
(setq and (lambda (() . args)
            (setq and_r (lambda (args)
                          (if (not args) 1
                              (if (car args)
                                  (and_r (cdr args))))))
            (and_r args)))

(setq or (lambda (() . args)
           (setq or_r (lambda (args)
                        (if (not args) 1
                            (if (car args) 1
                                (or_r (cdr args))))))
           (or_r args)))

;; Set log level
(loglevel LOG_INFO)

;; (exit 0)
