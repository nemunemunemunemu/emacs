(add-to-list 'load-path "~/.emacs.d/elisp")

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(blink-cursor-mode nil)
 '(circe-default-realname "narehate")
 '(circe-default-user "narehate")
 '(custom-enabled-themes '(parchment))
 '(custom-safe-themes
   '("5c64430cb8e12e2486cd9f74d4ce5172e00f8e633095d27edd212787a4225245"
     "2422f18687980d29da5e276547171c99f1cc1b2cb4cdbec124a53e1f34143001"
     "058ba0ed929f801fc4077617e816797654c7775382943520875642d5507d8696"
     "44e6d6845e571402c149a12acbf698391e62928443b3d1924478bbc54a573b32"
     "d323d7aa432e9d02647069b1ecc58b8c3ab2f1104a399c5df7427e8ddc13505e"
     "ad7d874d137291e09fe2963babc33d381d087fa14928cb9d34350b67b6556b6d"
     "0407bc59241a431e71d639f8fe8049f2490428a4c073b657edf5f5f915ae2aa0"
     "f1c8202c772d1de83eda4765fe21429a528a4fb350a28394d3705fe9678ed1f9"
     default))
 '(elfeed-feeds '("https://bimshwel.com/?feed=rss2"))
 '(empv-invidious-instance "http://mitty:3000")
 '(package-selected-packages
   '(abc-mode abyss-theme acme-theme cape circe company corfu
	      dark-mint-theme dirvish elfeed elpher empv
	      evangelion-theme exwm faff-theme heaven-and-hell helm
	      helm-core "helm-core" "helm-find-file" helm-xref
	      inkpot-theme inverse-acme-theme lsp-mode markdown-mode
	      mingus nasm-mode nerd-icons pass vmd-mode ytdious))
 '(rmail-spool-directory "/home/tate/Mail/INBOX")
 '(tab-bar-mode t)
 '(tool-bar-mode nil)
 '(transient-mark-mode nil))

;;(require 'laptop-settings)
(require 'irc-settings)
(require 'appearance-settings)
(require 'keybind-settings)
(require 'blog-settings)
(require 'openbsd-knf-style)
;;(require 'exwm-settings)
(c-add-style "OpenBSD" openbsd-knf-style)
(setq c-default-style '((c-mode . "OpenBSD")))


;; melpa

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
;; Comment/uncomment this line to enable MELPA Stable if desired.  See `package-archive-priorities`
;; and `package-pinned-packages`. Most users will not need or want to do this.
;;(add-to-list 'package-archives '("melpa-stable" . "https://stable.melpa.org/packages/") t)
(package-initialize)


(put 'upcase-region 'disabled nil)
(require 'helm)
(helm-mode)
(require 'helm-xref)
(define-key global-map [remap find-file] #'helm-find-files)
(define-key global-map [remap execute-extended-command] #'helm-M-x)
(define-key global-map [remap switch-to-buffer] #'helm-mini)
(setq gc-cons-threshold (* 50 1000 1000))
(setq read-process-output-max (* 1024 1024)) ;; 1mb
(setq company-minimum-prefix-length 1
      company-idle-delay 0.0) ;; default is 0.2
(defun revert-buffer-no-confirm ()
    "Revert buffer without confirmation."
    (interactive)
    (revert-buffer :ignore-auto :noconfirm))
(setq make-backup-files nil)
(setq auto-save-default nil)
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:inherit nil :extend nil :stipple nil :inverse-video nil :box nil :strike-through nil :overline nil :underline nil :slant normal :weight regular :height 130 :width normal :foundry "mlss" :family "Anonymous Pro")))))
