;; Packages  -*- lexical-binding: t; -*-
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(add-to-list 'package-archives '("org" . "https://orgmode.org/elpa/") t)
(package-initialize)

(use-package tetris-60
  :ensure t)

(use-package diff-hl
  :ensure t
  :config
  (global-diff-hl-mode 1)
  (diff-hl-flydiff-mode 1))

;; Catppuccin
(use-package catppuccin-theme
  :ensure t
  :config
  (setq catppuccin-flavor 'mocha)
  (catppuccin-reload)
  (load-theme 'catppuccin t))

;; Evil mode
(use-package evil
  :ensure t
  :config
  (require 'evil)
  (evil-mode 1))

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
(use-package company
  :ensure t
  :config
  (global-company-mode 1)
  (global-eldoc-mode 1))

(use-package eldoc-box
  :ensure t
  :config
  (add-hook 'after-change-major-mode-hook
			(lambda ()
			  (eldoc-box-hover-mode 1))))

;; Languages
(use-package go-mode
  :ensure t)

(use-package haskell-mode
  :ensure t)

;; Fonts
(set-face-attribute 'default nil :font "DepartureMono Nerd Font" :height 110)

;; Modes and Settings
(tool-bar-mode -1)
(scroll-bar-mode -1)
(menu-bar-mode -1)
;; weird wayland fix?
(setq frame-resize-pixelwise t)
(setq inhibit-startup-screen t)
(setq make-backup-files nil)
;, line numbers
(global-display-line-numbers-mode 1)
(setq global-display-line-numbers 'relative)
(setq-default tab-width 4)
;; Show whitespaces and newlines
(global-whitespace-mode 1)
(setq whitespace-display-mappings
      '((newline-mark ?\n [?\u21B5 ?\n] [?\n])))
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
   '("c4df9006b9eb32599d758800a32f3487c2cdf13826084511783b47d419024af2"
	 default))
 '(package-selected-packages
   '(catppuccin-theme company corfu diff-hl eldoc-box evil go-mode
					  haskell-mode magit tetris-60 vertico vterm)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
