;;; -*- lexical-binding: t; -*-
(keymap-global-set "C-c e" #'eshell)
(keymap-global-set "C-c d" #'sr-speedbar-toggle)
(keymap-global-set "C-c c" #'completion-at-point)
(keymap-global-set "C-c r" #'restart-emacs)
(setq sr-speedbar-show-unknown-files t)
(custom-set-variables '(speedbar-show-unknown-files t))
(setq sr-speedbar-max-width 30)      ; Maximum allowed width in columns
(setq sr-speedbar-default-width 30)  ; Initial width when opened
(setq-default indent-tabs-mode t)
(setq-default tab-width 4)

;; Set UTF-8 as the default encoding
(set-language-environment "UTF-8")
(set-default-coding-systems 'utf-8)
(set-keyboard-coding-system 'utf-8)
(set-terminal-coding-system 'utf-8)
(prefer-coding-system 'utf-8)
(setq default-process-coding-system '(utf-8 . utf-8))
(setenv "LANG" "en_US.UTF-8")
(setenv "LC_ALL" "en_US.UTF-8")
;; Tell Emacs to communicate with cmdproxy/cmd using UTF-8
(add-to-list 'process-coding-system-alist '("cmd" . (windows-1251)))
(add-to-list 'process-coding-system-alist '("cmdproxy" . (windows-1251)))
; always install use package
(setq use-package-always-ensure t)

(setq-default TeX-engine 'luatex)
