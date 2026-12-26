;; Packages  -*- lexical-binding: t; -*-
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(add-to-list 'package-archives '("org" . "https://orgmode.org/elpa/") t)
(package-initialize)

(use-package tetris-60
  :ensure t)

;; Catppuccin
(use-package catppuccin-theme
  :ensure t
  :config
  (setq catppuccin-flavor 'mocha)
  (load-theme 'catppuccin t))

;; Nerd Icons
(use-package nerd-icons
  :ensure t)

;; Doom Modeline
(use-package doom-modeline
  :ensure t
  :init (doom-modeline-mode 1))

;; Evil mode
(use-package evil
  :ensure t
  :config
  (require 'evil)
  (evil-mode 1)
  (setq scroll-margin 8
		;; idk how this works. It's recommended to set a large value to get a small scroll step of one line
		scroll-conservatively 101))

;; Org mode
(use-package org
  :ensure t)

;; Vterm
(use-package vterm
  :ensure t)

;; Vertico
(use-package vertico
  :ensure t
  :config
  (vertico-mode 1))

;; lsp
(use-package corfu
  :ensure t
  :config
  (setq corfu-auto t)
  (global-corfu-mode 1))

;; Languages
(use-package go-mode
  :ensure t)

(use-package haskell-mode
  :ensure t)

;; Fonts
(set-face-attribute 'default nil :font "FiraCode Nerd Font Mono" :height 110)

;; Modes and Settings
(pixel-scroll-precision-mode t)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(menu-bar-mode -1)
;; weird wayland fix?
(setq frame-resize-pixelwise t)
(setq inhibit-startup-screen t)
(setq make-backup-files nil)
(setq-default tab-width 4)
;; Diagnostics
(setq flymake-show-diagnostics-at-end-of-line t)

;; Keybinds
(define-key evil-normal-state-map
  (kbd "SPC f") #'find-file)

(define-key evil-normal-state-map
  (kbd "SPC v") #'vterm)

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("8ca212d6ef076ad444f44bf6e57a9841930cbeb0c3f7d7525a21e20a57a3d7f6"
	 "6bdac64e63054091f250439eede14920055c25391c139b8e3cf71cac9ead7d71"
	 "7dafc13a94124433b68285e3a8860744a02042a40b0105fe4f4af8768676de91"
	 "324dfeb28b78ccd65b66d851b85fc79b6283fe1f5e816e3fdfcb6c96c023d988"
	 "c4df9006b9eb32599d758800a32f3487c2cdf13826084511783b47d419024af2"
	 default))
 '(package-selected-packages
   '(catppuccin-theme company corfu diff-hl eldoc-box evil go-mode
					  gruvbox-theme haskell-mode magit tetris-60
					  vertico vterm)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
