;;; -*- lexical-binding: t; -*-
(require 'eglot)
(use-package eglot
  :hook ((lua-mode) . eglot-ensure)
  )
