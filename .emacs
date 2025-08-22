(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-enabled-themes '(deeper-blue))
 '(org-cycle-hide-block-startup t)
 '(org-id-link-to-org-use-id 'create-if-interactive-and-no-custom-id)
 '(org-id-method 'ts)
 '(org-id-ts-format "%Y%m%d-%H%M%S.%6N")
 '(org-indent-mode-turns-on-hiding-stars nil)
 '(org-log-into-drawer t)
 '(org-startup-folded t)
 '(org-startup-indented 1))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

(define-key key-translation-map (kbd "C-<escape>") (kbd "ESC"))
(global-set-key (kbd "C-c l") #'org-store-link)
(global-set-key (kbd "C-c a") #'org-agenda)
(global-set-key (kbd "C-c c") #'org-capture)

(defun my-org-faces ()
  (set-face-foreground 'org-headline-done "dark slate gray")
  (set-face-attribute 'org-level-1 nil :height 1.5)
  (set-face-attribute 'org-level-2 nil :height 1.4)
  (set-face-attribute 'org-level-3 nil :height 1.2)
  )

(add-hook 'org-mode-hook #'my-org-faces)
(setq org-todo-keyword-faces
      '(
	("TODO" . "red")
	("PROG" . "orange")
	("WAIT" . "green")
	("DONE" . "dark slate gray")
	)
      )
