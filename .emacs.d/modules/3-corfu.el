;;; -*- lexical-binding: t; -*-
;;https://github.com/minad/corfu
(require 'corfu)
(use-package corfu
  :custom
  (corfu-cycle t)                ;; Enable cycling for `corfu-next/previous'
  (corfu-auto t)                 ;; Enable auto completion
  (corfu-auto-prefix 2)          ;; Minimum prefix length before popup appears
  (corfu-auto-delay 0.2)         ;; Delay in seconds before showing popup
  :init
  (global-corfu-mode))

(use-package emacs
  :custom
  (tab-always-indent 'complete)  ;; TAB indents first, then triggers completion
  (text-mode-ispell-word-completion nil)) ;; Recommended on Emacs 30+ if using Cape

