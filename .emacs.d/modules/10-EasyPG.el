;;; -*- lexical-binding: t; -*-
;; https://yitang.uk/2023/12/28/gpg-in-emacs-first-step-towards-data-security/
;; https://gist.github.com/don9z/2823076
(require 'epa-file)
(epa-file-enable)
(setq epg-pinentry-mode 'loopback)
(defun yt/gpg--kill-gpg-buffers ()
  "It attempts to close all the file visiting buffers whose filename ends with .gpg. It will ask for confirmation if the buffer is modified but unsaved."
  (kill-matching-buffers "\\.gpg$" nil t)
  )
;; (setq epa-file-cache-passphrase-for-symmetric-encryption t)
(setq epa-file-inhibit-auto-save nil)
