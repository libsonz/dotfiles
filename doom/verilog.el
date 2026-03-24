;;; ~/.config/doom/verilog.el -*- lexical-binding: t; -*-
;; (use-package! verilog-ext
;;   :hook ((verilog-mode . verilog-ext-mode))
;;   :init
;;   (setq verilog-ext-feature-list
;;         '(font-lock
;;           xref
;;           ;; capf
;;           hierarchy
;;           ;; eglot
;;           lsp
;;           ;; lsp-brigde
;;           ;; lspce
;;           ;; flycheck
;;           beautify
;;           navigation
;;           template
;;           formatter
;;           compilation
;;           imenu
;;           which-func
;;           hideshow
;;           typedefs
;;           time-stamp
;;           block-end-comments
;;           ports))
;;   :config
;;   (verilog-ext-mode-setup))


;; (require 'lsp-mode)
;; (add-to-list 'lsp-language-id-configuration '(verilog-mode . "verilog"))
;; (lsp-register-client
;;  (make-lsp-client :new-connection (lsp-stdio-connection "verible-verilog-ls")
;;                   :major-modes '(verilog-mode)
;;                   :server-id 'verible-ls))

;; (add-hook 'verilog-mode-hook 'lsp)
;; (require 'verilog-ext)
;; (verilog-ext-mode-setup)
;; (verilog-ext-lsp-set-server 've-verible-ls)   ; `lsp' config

;; (after! flycheck
;;   (setq-default flycheck-disabled-checkers '(verilog-verible-ls))
;;   ;; Force flycheck to use verilator if it's installed on your system
;;   (add-hook 'verilog-mode-hook
;;             (lambda () (flycheck-select-checker 'verilog-verilator))))

;; (after! verilog-mode
;;   (set-company-backend! 'verilog-mode
;;     '(:separate
;;       company-yasnippet
;;       company-dabbrev-code
;;       company-keywords
;;       company-files
;;       company-capf
;;       )))
