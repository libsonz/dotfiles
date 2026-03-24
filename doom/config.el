;;; $DOOM

;; Load other configures
(load! "py")
(load! "verilog")

(setq treesit-load-name-override-list
      '((verilog "verilog" "tree_sitter_verilog")
        (systemverilog "verilog" "tree_sitter_verilog")))
(setq org-hugo-base-dir "~/Documents/blogs")
(setq org-element-use-cache nil)

;; (Org + Org Agenda)_begin
(setq org-agenda-files '("~/Documents/notes/org/deadline.org"))
;; (Org + Org Agenda)_end

;; (Theme+Font)_begin
(setq doom-theme 'doom-gruvbox)
(setq doom-font (font-spec :family "Iosevka Nerd Font" :size 16 :weight 'bold))
;; doom-variable-pitch-font (font-spec :family "Ubuntu" :size 16))
(setq doom-modeline-height 22)
(setq scroll-margin 160)
(setq display-line-numbers-type t)
;; (set-frame-parameter nil 'alpha-background 90)
;; (add-to-list 'default-frame-alist '(alpha-background. 90))
(set-frame-parameter nil 'alpha 90)
(add-to-list 'default-frame-alist '(alpha . 90))
                                        ; (Theme+Font)_end

;; GDB_begin
(setq gdb-many-windows t)
(setq gdb-show-main t)
;; GDB_end

;; Cursor_begin
(blink-cursor-mode -1)
(setq evil-normal-state-cursor '(box . nil))
(setq evil-insert-state-cursor '(box . nil))
(setq evil-replace-state-cursor '(hbar . nil))
(add-hook 'evil-insert-state-exit-hook  (lambda () (blink-cursor-mode -1)))
(add-hook 'evil-insert-state-entry-hook  (lambda () (blink-cursor-mode +1)))
(remove-hook 'prog-mode-hook #'flyspell-prog-mode)

;; Cursor_end

(setq-default
 tab-width 4
 standard-indent 4
 indent-tabs-mode nil
 tab-always-indent t)

(save-place-mode 1)
(global-visual-line-mode t)

;;;;;;;;;;;;;;;;;;;;;;;
;; PACKAGE CONFIGURE ;;
;;;;;;;;;;;;;;;;;;;;;;;

(use-package! org
  :init
  (setq org-directory "~/Documents/notes/org")
  :custom
  (org-hide-emphasis-markers t)
  :hook (org-mode . (lambda ()
                      (auto-fill-mode 1)
                      (setq-local fill-column 58)))
  :config
  (add-to-list 'org-emphasis-alist
               '("*" (:foreground "#fe8019" :weight bold)))
  (add-to-list 'org-emphasis-alist
               '("/" (:foreground "#8ec07c" :slant italic)))
  (add-to-list 'org-emphasis-alist
               '("_" (:foreground "#fabd2f" :underline t))))

(use-package! org-roam
  :init
  (setq org-roam-directory "~/Documents/notes/org-roam")
  (setq org-roam-v2-ack t)
  :custom
  (setq org-roam-completion-everywhere t)
  :config
  (org-roam-db-autosync-mode)
  (org-roam-setup)
  (map! :map org-mode-map
        :i "C-M-i" #'completion-at-point))

(use-package! websocket
  :after org-roam)

(use-package! org-roam-ui
  :after org-roam
  :config
  (setq org-roam-ui-sync-theme t
        org-roam-ui-follow t
        org-roam-ui-update-on-save t
        org-roam-ui-open-on-start t
        org-roam-ui-browser-function #'browse-url-firefox))

(use-package! yasnippet
  :config
  (setq yas-snippet-dirs '("~/.config/emacs/snippets/"))
  (yas-global-mode 1))

(after! conda
  :init
  (setq conda-env-autoactivate-mode t
        conda-env-home-directory (expand-file-name "~/miniconda3/")))

(after! treemacs
  (setq treemacs-width 44
        treemacs-show-cursor t))

(after! treemacs-nerd-icons
  :config
  (treemacs-nerd-icons-config))

(after! multiple-cursors
  :config
  (global-set-key (kbd "C-S-<mouse-1>") 'mc/add-cursor-on-click)
  (global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
  (global-set-key (kbd "C->") 'mc/mark-next-like-this-symbol)
  (global-set-key (kbd "C-<") 'mc/mark-previous-like-this)
  (global-set-key (kbd "C-M->") 'mc/skip-to-next-like-this)
  (global-set-key (kbd "C-c C-<") 'mc/mark-all-like-this))

(use-package! drag-stuff
  :config
  (drag-stuff-global-mode 1)
  (global-set-key (kbd "M-k") 'drag-stuff-up)
  (global-set-key (kbd "M-j") 'drag-stuff-down)
  (global-set-key (kbd "M-h") 'drag-stuff-left)
  (global-set-key (kbd "M-l") 'drag-stuff-right))

(after! flycheck
  (setq-hook! 'c-mode-hook flycheck-checker 'c/c++-clang))

(use-package! verilog-ext
  :after yasnippet
  :hook ((verilog-mode . verilog-ext-mode))
  :init
  (setq verilog-ext-feature-list
        '(font-lock
          xref
          ;; capf
          hierarchy
          ;; eglot
          lsp
          ;; lsp-brigde
          ;; lspce
          ;; flycheck
          beautify
          navigation
          template
          formatter
          compilation
          imenu
          which-func
          hideshow
          typedefs
          time-stamp
          block-end-comments
          ports))
  :config
  (verilog-ext-mode-setup))

(use-package! company
  :delight
  :commands global-company-mode
  :bind ("C-SPC" . company-begin-commands)
  :hook (after-init-hook . global-company-mode)
  :config
  (define-key company-active-map (kbd "C-n") 'company-select-next-or-abort)
  (define-key company-active-map (kbd "C-p") 'company-select-previous-or-abort)
  (define-key company-active-map (kbd "<tab>") 'company-complete-selection)
  (setq company-backends '(company-capf company-files company-dabbrev))
  ;; (setq company-backends '((company-dabbrev-code company-keywords company-files)))
  (setq company-transformers '(company-sort-by-occurrence))
  (setq company-tooltip-limit 30)
  (setq company-idle-delay 0) ; Trigger company manually
  (setq company-echo-delay 0))

(use-package! lsp-mode
  :config
  (setq lsp-enable-snippet t)
  (setq lsp-enable-file-watchers nil)
  (setq lsp-response-timeout 120)
  (setq lsp-disabled-clients '(pyright mspyls ruff semgrep-ls pyls))
  (setq lsp-pylsp-server-command "/home/lamar/miniconda3/bin/pylsp")
  (setq lsp-enable-on-type-formatting nil)
  (setq lsp-signature-auto-activate t)
  (setq lsp-signature-render-documentation t)
  (setq lsp-pylsp-plugins-jedi-completion-include-params t)
  (setq lsp-semantic-tokens-enable nil)
  (setq lsp-enable-symbol-highlighting t)
  (setq lsp-pylsp-plugins-pydocstyle-enabled nil)
  (map! :map lsp-mode-map
        :i "C-S-SPC" #'lsp-signature-activate)
  :custom
  (lsp-log-max t)
  :hook
  (c-mode-hook . lsp)
  (python-mode-hook . lsp)
  :commands (lsp lsp-deferred))

(use-package! lsp-ui
  :commands
  lsp-ui-doc-mode
  lsp-ui-doc--hide-frame
  :custom
  (lsp-ui-sideline-enable nil)
  (lsp-ui-doc-enable nil)
  (lsp-doc-header t)
  (lsp-ui-doc-position 'at-point)
  (lsp-ui-doc-max-width 120)
  (lsp-ui-doc-max-height 30)
  (lsp-ui-doc-use-childframe nil)
  (lsp-ui-doc-use-webkit nil)
  (lsp-ui-flycheck-enable nil)
  (lsp-ui-imenu-enable t)
  (lsp-ui-imenu-kind-position 'top)
  (lsp-ui-peek-enable t)
  (lsp-ui-peek-peek-height 20)
  (lsp-ui-peek-list-width 50)
  (lsp-ui-peek-fontify 'on-demand)
  :preface
  (defun my-toggle-lsp-ui-doc ()
    (interactive)
    (if lsp-ui-doc-mode
        (progn
          (lsp-ui-doc-mode -1)
          (lsp-ui-doc--hide-frame))
      (lsp-ui-doc-mode 1)))
  :bind
  (:map lsp-mode-map
        ("C-c C-r" . lsp-ui-peek-find-references)
        ("C-c C-j" . lsp-ui-peek-find-definitions)
        ("C-c i"   . lsp-ui-peek-find-implementation)
        ("C-c m"   . lsp-ui-imenu)
        ("C-c s"   . lsp-ui-sideline-mode)
        ("C-c d"   . my-toggle-lsp-ui-doc))
  :hook
  (lsp-mode-hook . lsp-ui-mode))

(use-package! format-all
  :hook (prog-mode . format-all-mode) ;; Enable it for all programming languages
  :hook (emacs-lisp-mode . format-all-mode) ;; Enable it for all programming languages
  :config
  (setq-default format-all-formatters
                '(("C"     (clang-format))
                  ("Python" (yapf))
                  ("Verilog" (verible-verilog-format))))
  (map! :leader
        :v "c f" #'format-all-region
        :v "c F" #'format-all-region-or-buffer))

(after! verilog-mode
  (set-company-backend! 'verilog-mode
    '(:separate
      company-yasnippet
      company-capf
      ;; company-dabbrev-code
      company-keywords
      company-files
      ))
  (setq verilog-indent-level             4
        verilog-indent-level-module      4
        verilog-indent-level-declaration 4
        verilog-indent-level-behavioral  4
        verilog-indent-level-directive   4
        tab-width                        4))

(use-package! org-bullets
  :commands org-bullets-mode
  :init
  (add-hook 'org-mode-hook #'org-bullets-mode))

