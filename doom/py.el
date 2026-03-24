;;; ~/.config/doom/py.el -*- lexical-binding: t; -*-
;; *****************************
;; **** FUNCTION DEFINITIONS ***
;; *****************************
(defun my/python-run-from-root ()
  "Save and run python script from project root in an interactive vterm."
  (interactive)
  (when (eq major-mode 'python-mode)
    (save-buffer)
    ;; Ensure vterm is loaded so 'vterm-send-string' is defined
    (require 'vterm)
    (let* ((root (projectile-project-root))
           (file (buffer-file-name))
           (python-exec (executable-find "python3")))
      (if (and root python-exec)
          (let* ((relative-file (file-relative-name file root))
                 (python-cmd (concat python-exec " " relative-file))
                 (default-directory root))
            ;; Open a vterm popup and send the command
            (+vterm/toggle nil) ; Doom's built-in vterm popup toggle
            ;; Wait a tiny bit for vterm to initialize
            (run-at-time "0.3 sec" nil
                         (lambda (dir cmd)
                           (vterm-send-string (concat "cd " dir " && " cmd))
                           (vterm-send-return))
                         root python-cmd))
        (message "Ensure you are in a project and python3 is in your PATH.")))))

(map! :after python
      :map python-mode-map
      :n "<f5>" #'my/python-run-from-root)

(add-hook! 'python-mode-hook
  (lambda ()
    (when-let (root (doom-project-root))
      (setq-local default-directory root))))

