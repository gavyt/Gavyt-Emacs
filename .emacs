;;; -*- lexical-binding: t -*-
;; Gavyt emacs config!
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(mapc #'load-file (directory-files (concat user-emacs-directory "modules") t "[0-9]-.*\.el$"))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-enabled-themes '(misterioso))
 '(nil nil t)
 '(package-selected-packages '(auctex corfu gptel gptel-agent markdown-mode transient))
 '(speedbar-show-unknown-files t))

(add-hook 'emacs-startup-hook
          (lambda ()
            (when (get-buffer "*scratch*")
              (with-current-buffer "*scratch*"
				(setq initial-major-mode 'fundamental-mode)
				(setq path-to-scratch-image "c:/Users/гыук/AppData/Roaming/.emacs.d/scratch.png")
				(insert-image (create-image path-to-scratch-image  nil )
)))))

;;https://github.com/jackrusher/dotemacs/blob/master/modules/08-appearance.el
;; https://www.reddit.com/r/emacs/comments/pliu42/how_to_insert_some_metadata_in_newly_created_org/
;; https://stackoverflow.com/a/27262934
(put 'upcase-region 'disabled nil)
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:slant normal :weight regular :height 140 :width normal :foundry "outline" :family "Iosevka")))))
(put 'downcase-region 'disabled nil)
