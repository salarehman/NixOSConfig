(setq user-full-name "SaboTabby"
      user-mail-address "salarehman0@gmail.com")

(setq doom-font (font-spec :family "monospace" :size 11.0))

;; Weist Doom Emacs an, deinen Agenda-Ordner zu scannen
(with-eval-after-load 'org
  (setq org-agenda-files
        (append (directory-files-recursively "~/notes/" "\\.org$")
                (directory-files-recursively "~/agenda/" "\\.org$"))))

(require 'ox-latex)

(unless (boundp 'org-latex-classes)
  (setq org-latex-classesnil))

(add-to-list 'org-latex-classes
             '("article"
               "\\documentclass{article}"
               ("\\section{%s}" . "\\section*{%s}")))

(defun my/manim-render-preview ()
  "Render the current Manim file in low quality and preview."
  (interactive)
  (let ((cmd (format "manim -pql %s" (shell-quote-argument (buffer-file-name)))))
    (compile cmd)))

(map! :after python
      :map python-mode-map
      :localleader
      "m" #'my/manim-render-preview)

(setq browse-url-browser-function 'eww-browse-url)
(setq browse-url-secondary-browser-function 'browse-url-firefox)

(custom-set-faces!
  ;; Changes the main editor canvas background and default text color
  '(default :background "#3b1d32" :foreground "#bbc2cf")

  ;; Changes the background of the line number gutter on the left
  '(line-number :background "#7a426a" :foreground "##1c0a47")

  ;; Changes the background of the current line you are typing on
  '(hl-line :background "#a13380")

  ;; Changes the background and text color of highlighted/selected text
  '(region :background "#3f444a" :foreground "#ffffff")

  ;; --- Code Comments ---
  ;; Changes the color of your code comments
  (set-face-attribute 'font-lock-comment-face nil :foreground "#f26900")

  ;; --- The Bottom Status Bar (Modeline) ---
  ;; Changes the background and text color of the active bottom bar
  '(doom-modeline-panel :background "#372a54" :foreground "#7a426a")
  '(doom-modeline-bar :background "#372a54")

  ;; 5. Variables (Names assigned to data values)
  '(font-lock-variable-name-face :foreground "#09b838"))

(add-hook 'after-load-theme-hook
          (lambda ()
            (set-face-attribute 'font-lock-comment-face nil :foreground "#f26900")))

(use-package pdf-tools
  ;; DO NOT include :ensure t here
  :config
  ;; Put your settings, modes, or variables here
  (pdf-tools-install))

(setq org-format-latex-options 
      '(:foreground default :background default :scale 1.5 :html-foreground "Black" :html-background "Transparent" :html-scale 1.0 :matchers ("begin" "$1" "$" "$$" "\\(" "\\[")))


(use-package eaf
  :load-path "~/.emacs.d/site-lisp/emacs-eaf" ; Adjust to your installation path
  :custom
  ; Use EAF Browser to open links
  (browse-url-browser-function 'eaf-open-browser) 
  :config
  (require 'eaf-browser))

(use-package vterm
:ensure t
  :custom
  (vterm-max-scrollback 10000))       ; Keeps up to 10,000 lines of history

;; 1. Set the keybind (C-c v) to quickly open vterm
(global-set-key (kbd "C-c v") #'vterm)

;; 2. Ensure vterm starts in Emacs state so keys pass directly to the terminal
(add-hook 'vterm-mode-hook #'evil-emacs-state)



    ;; 2. Explicitly force gptel to use this backend and model
    (setq gptel-backend openrouter-bk
          gptel-model 'deepseek/deepseek-chat:free)))

(defun my/append-semicolon-at-eol ()
  "Append a semicolon at the end of the current line and return to the original position."
  (interactive)
  (save-excursion
    (end-of-line)
    (unless (eq (char-before) ?\;)
(insert ";"))))


(map! :leader
      :desc "Append semicolon at EOL"
      "," #'my/append-semicolon-at-eol)
