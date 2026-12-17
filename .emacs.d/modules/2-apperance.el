;;; -*- lexical-binding: t; -*-
;; https://stackoverflow.com/a/3282132
(menu-bar-mode -1)  
(tool-bar-mode -1)
(scroll-bar-mode -1)

;;most useful module ever!
(add-hook 'emacs-startup-hook
          (lambda ()
            (which-key-mode)
			 (tab-bar-mode)
			 (global-display-line-numbers-mode 1)
			 (global-visual-line-mode t)
			 (toggle-frame-maximized)
			 ))

(setq
 line-number-mode t
 column-number-mode t
 redisplay-dont-pause t
 inhibit-startup-screen 1
 font-lock-maximum-decoration t
 color-theme-is-global t
 visible-bell nil
 truncate-partial-width-windows nil
 initial-scratch-message ""
 )

;; Show hidden directories (except . and ..)
(setq speedbar-directory-unshown-regexp "^\\(CVS\\|RCS\\|SCCS\\|\\.\\.*$\\)\\'")

;; Show hidden files (dotfiles)
(setq speedbar-file-unshown-regexp "^\\(\\.\\.*$\\)\\'")

;; Optional: Show files with unrecognized extensions
(setq speedbar-show-unknown-files t)
