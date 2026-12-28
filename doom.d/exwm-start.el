;;; exwm-start.el --- Description -*- lexical-binding: t; -*-
;;
;; Copyright (C) 2026 SaboTabby
;;
;; Author: SaboTabby <salarehman0@gmail.com>
;; Maintainer: SaboTabby <salarehman0@gmail.com>
;; Created: Dezember 03, 2026
;; Modified: Dezember 03, 2026
;; Version: 0.0.1
;; Keywords: abbrev bib c calendar comm convenience data docs emulations extensions faces files frames games hardware help hypermedia i18n internal languages lisp local maint mail matching mouse multimedia news outlines processes terminals tex text tools unix vc wp
;; Homepage: https://github.com/sabotabby/exwm-start
;; Package-Requires: ((emacs "24.3"))
;;
;; This file is not part of GNU Emacs.
;;
;;; Commentary:
;;
;;  Description
;;
;;; Code:

(require 'exwm)
(require 'exwm-config)

;; Basic configuration (adjust according to your habits)
(setq exwm-workspace-number 4)

;; Load EXWM's default configuration (comment out if you want to write it yourself)
(exwm-config-default)

;; Enable EXWM
(exwm-enable)

;; Evil mode
(require 'exwm-evil)

(provide 'exwm-start)
;;; exwm-start.el ends here
