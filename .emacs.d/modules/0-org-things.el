;;; -*- lexical-binding: t; -*-
(define-skeleton org-gavyt
"info for an Org file."
"Title:" "#+TITLE:" str " \n"
"#+AUTHOR:" "gavyt" "\n"
"#+EMAIL:" "-" "\n"
"#+DATE:" (format-time-string "%Y-%m-%d %H:%M:%S") "\n"
"#+SETUPFILE:" "gavyt.setup" "\n"
"#+OPTIONS:" "timestamp:nil" "\n"
)
(setq org-startup-with-inline-images t)
