;; Your casual vim.opt in emacs
(setq inhibit-startup-message t
      visible-bell t)
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode 1)
(global-display-line-numbers-mode 1)
(hl-line-mode t)
(save-place-mode 1)
(recentf-mode 1)

;; Setting the font and making it the default jsut bigger
(set-face-attribute 'default nil :height 210)
;; Making sure we are maximized
(add-to-list 'default-frame-alist '(fullscreen . fullboth))

;; Your casual lazy package manager in emacs
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)
;; Install use-package
(unless (package-installed-p 'use-package)
    (package-refresh-contents)
    (package-install 'use-package))
(require 'use-package)
(setq use-package-always-ensure t)

;; Your casual vim motins in emacs (thank god)
(use-package evil
    :init
    (setq evil-want-integration t)
    (setq evil-want-keybinding nil)
    (setq evil-want-C-u-scroll t)
    (setq evil-want-C-i-jump t)
    :config
    (evil-mode 1)
    (define-key evil-insert-state-map (kbd "C-g") 'evil-normal-state)
    (define-key evil-insert-state-map (kbd "C-h") 'evil-delete-backward-char-and-join)
    ;; Use visual line motions even outside of visual-line-mode buffers
    (evil-global-set-key 'motion "j" 'evil-next-visual-line)
    (evil-global-set-key 'motion "k" 'evil-previous-visual-line)
    (evil-set-initial-state 'messages-buffer-mode 'normal)
    (evil-set-initial-state 'dashboard-mode 'normal))

(use-package evil-collection
             :after evil
             :config
             (evil-collection-init))

;;Theme
(use-package doom-themes
  :ensure t
  :config
  ;; Optional: Enable bold/italic globally (recommended for doom-themes)
  (setq doom-themes-enable-bold t
        doom-themes-enable-italic t))
(load-theme 'doom-palenight t)

;; No idea
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

