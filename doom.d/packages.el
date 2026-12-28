;; (package! some-package)
;;
;;
(package! pdf-tools)

(package! gptel :recipe (:nonrecursive t))

(package! gnuplot)

;; Disable SLY (Doom's default)
(package! sly :disable t)
(package! sly-macrostep :disable t)
(package! sly-repl-ansi-color :disable t)

(package! slime)

(package! manim-mode
  :recipe (:host github :repo "d-matsui/emacs-manim")
  :pin "a76ef94759e36343de42fa4a61628fb753b7ced2")

(package! exwm)
