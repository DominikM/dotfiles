;; -*- lexical-binding: t; -*-

(require 'package)
(add-to-list 'package-archives '("nongnu" . "https://elpa.nongnu.org/nongnu/") t)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(setq custom-file (concat user-emacs-directory "custom.el"))

;; ENV
(setenv "GDK_BACKEND" "wayland")
(setenv "WAYLAND_DISPLAY" "wayland-1")

;;
(setq gc-cons-threshold (* 1000 1000))

(add-to-list 'load-path "~/.emacs.d/lisp")
(setq auto-save-file-name-transforms
      `((".*" "~/.emacs-saves/" t)))
(setq backup-directory-alist `(("." . "~/.emacs-saves")))
(setq-default indent-tabs-mode nil)

(setq split-height-threshold nil)

(use-package doom-themes
  :ensure t
  :config
  (load-theme 'doom-wilmersdorf t))

(add-to-list 'default-frame-alist '(font . "Iosevka Extended 10"))
(blink-cursor-mode 0)
(setq initial-scratch-message "")
(setq inhibit-startup-message t)
(setq visible-bell t)
(setq inhibit-startup-echo-area-message "dominik")
(scroll-bar-mode 0)
(tool-bar-mode 0)
(menu-bar-mode 0)

(setq inferior-lisp-program "/sbin/sbcl --dynamic-space-size 4096")

(use-package org
  :bind (("C-c a" . org-agenda)
	 ("C-c c" . org-capture))
  :hook ((org-mode . org-indent-mode)
	 (org-mode . visual-line-fill-column-mode)
	 (org-mode . auto-revert-mode))
  :config
  (setq org-modules (cons 'org-habit org-modules))
  :custom
  (org-directory "~/notes")
  (org-default-notes-file (concat org-directory "/notes.org"))
  (org-agenda-include-diary t)
  (org-agenda-files '("~/notes"))
  (org-capture-templates
   '(("t" "todo" entry (file+headline "~/notes/cal.org" "todos")
      "* TODO %?\n"))))

(use-package pdf-tools
  :ensure t
  :init (pdf-tools-install))

;; (use-package reader
;;   :vc t
;;   :load-path "/home/dominik/.emacs.d/elpa/reader")

(use-package eshell
  :config
  (add-to-list 'eshell-modules-list 'eshell-elecslash)
  (add-to-list 'eshell-modules-list 'eshell-tramp))

(use-package em-term
  :config
  (setq eshell-visual-commands
        (append eshell-visual-commands '("iwctl" "fzf"))))

(use-package completion-preview
  :hook prog-mode
  :bind (:map completion-preview-active-mode-map
	      ("C-n" . completion-preview-next-candidate)
	      ("C-p" . completion-preview-prev-candidate)))

(use-package icomplete
  :config (fido-vertical-mode))

(use-package which-key
  :config (which-key-mode))

(use-package imenu
  :custom (imenu-flatten 'annotation))

;; (use-package ligature
;;   :config
;;   ;; Enable all Iosevka ligatures in programming modes
;;   (ligature-set-ligatures 'prog-mode '("<---" "<--"  "<<-" "<-" "->" "-->" "--->" "<->" "<-->" "<--->" "<---->" "<!--"
;;                                        "<==" "<===" "<=" "=>" "=>>" "==>" "===>" ">=" "<=>" "<==>" "<===>" "<====>" "<!---"
;;                                        "<~~" "<~" "~>" "~~>" "::" ":::" "==" "!=" "===" "!=="
;;                                        ":=" ":-" ":+" "<*" "<*>" "*>" "<|" "<|>" "|>" "+:" "-:" "=:" "<******>" "++" "+++"))
;;   ;; Enables ligature checks globally in all buffers. You can also do it
;;   ;; per mode with `ligature-mode'.
;;   (global-ligature-mode t))


(use-package workgroups2
  :ensure t
  :config (workgroups-mode 1))

(use-package nov
  :ensure t
  :config
  (setq nov-text-width t
        visual-fill-column-center-text t)
  :hook
  ((nov-mode . visual-line-mode)
   (nov-mode . visual-fill-column-mode)))

(use-package calc
  :config
  (setq math-additional-units
        ;; Base units. Note "b" is Barns in math-standard-units, while convention "B" is Bytes, so
        ;; there's no conflict.
        '((bits nil "bits")
          (B "8 * bits" "Bytes")

          ;; Decimal units
          (kB  "1000   B"  "kilobyte")
          (MB  "1000^2 B"  "megabyte")
          (GB  "1000^3 B"  "gigabyte")
          (TB  "1000^4 B"  "terabyte")
          (PB  "1000^5 B"  "petabyte")
          (EB  "1000^6 B"  "exabyte")
          (ZB  "1000^7 B"  "zettabyte")
          (YB  "1000^8 B"  "yottabyte")

          ;; Binary units
          (KiB  "1024   B"  "kibibyte")
          (MiB  "1024^2 B"  "mebibyte")
          (GiB  "1024^3 B"  "gibibyte")
          (TiB  "1024^4 B"  "tebibyte")
          (PiB  "1024^5 B"  "pebibyte")
          (EiB  "1024^6 B"  "exbibyte")
          (ZiB  "1024^7 B"  "zebibyte")
          (YiB  "1024^8 B"  "yobibyte"))
        math-units-table nil))

(use-package rust-mode
  :init
  (setq rust-mode-treesitter-derive t))

(load-file (concat user-emacs-directory "private.el"))
