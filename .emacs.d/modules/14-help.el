;;; -*- lexical-binding: t; -*-
(setq gavyt-help "KEYBINDING                  COMMAND / ACTION                        NOTES / CONTEXT

C-x t 2                     tab-new                                 Create a new tab
C-x t 0                     tab-close                               Close current tab
C-x t 1                     tab-close-other                         Close all tabs except current
C-x t o                     tab-next                                Switch to next tab
C-x t O                     tab-previous                            Switch to previous tab
C-x t r                     tab-rename                              Rename current tab
C-x t RET                   tab-select                              Switch to tab by name
C-x t m                     tab-move                                Move tab right (C-u -1 for left)
C-x t u                     tab-bar-undo-close-tab                  Reopen last closed tab

C-x C-f                     find-file                               Open file into a buffer
C-x C-s                     save-buffer                             Save current buffer
C-x s                       save-some-buffers                       Prompt to save all modified buffers
C-x C-w                     write-file                              Save buffer under a new name
C-x b                       switch-to-buffer                        Switch to another open buffer
C-x C-b                     list-buffers                            Open interactive buffer list
C-x k                       kill-buffer                             Close current buffer
C-x <right>                 next-buffer                             Cycle to next buffer
C-x <left>                  previous-buffer                         Cycle to previous buffer
C-x C-q                     read-only-mode                          Toggle read-only status

C-f / C-b                   forward-char / backward-char            Move 1 char forward / backward
M-f / M-b                   forward-word / backward-word            Move 1 word forward / backward
C-n / C-p                   next-line / previous-line               Move down / up 1 line
C-a / C-e                   move-beginning/end-of-line              Jump to start / end of line
M-m                         back-to-indentation                     Jump to first non-whitespace char
M-a / M-e                   backward / forward-sentence             Move 1 sentence backward / forward
M-{ / M-}                   backward / forward-paragraph            Move 1 paragraph backward / forward
M-< / M->                   beginning / end-of-buffer               Jump to top / bottom of file
C-v / M-v                   scroll-up / scroll-down                 Page down / Page up
C-l                         recenter-top-bottom                     Center screen on cursor
M-g g                       goto-line                               Jump to specific line number
C-s / C-r                   isearch-forward / backward              Incremental search forward / back

C-SPC                       set-mark-command                        Start text selection (region)
C-w                         kill-region                             Cut selected text
M-w                         kill-ring-save                          Copy selected text
C-y                         yank                                    Paste most recent cut/copy
M-y                         yank-pop                                Cycle older clipboard items
C-k                         kill-line                               Cut from cursor to end of line
C-d / M-d                   delete-char / kill-word                 Delete next char / next word
DEL / M-DEL                 delete-backward-char / word             Delete previous char / word
C-/ or C-_                  undo                                    Undo last change
M-%                         query-replace                           Interactive find and replace
M-;                         comment-dwim                            Comment / uncomment line or region
C-t / M-t                   transpose-chars / words                 Swap two characters / words
M-u / M-l / M-c             upcase / downcase / capitalize          Change case of next word
M-/                         dabbrev-expand                          Autocomplete word from buffers
C-g                         keyboard-quit                           Cancel command or selection

M-x gptel                   Open dedicated chat buffer              Starts interactive LLM session
C-c RET                     gptel-send                              Send prompt (in chat buffer)
C-u C-c RET                 gptel-send (with menu)                  Open options menu before sending
M-x gptel-menu              Open transient settings menu            Set model, backend, system, tools
M-x gptel-rewrite           Inline rewrite / refactor               Rewrites selected region in place
M-x gptel-add               Add context to gptel                    Adds region/buffer/file to context
M-x gptel-add-file          Add file to context                     Attaches external file to prompt
M-x gptel-abort             Cancel active LLM request               Stops streaming response

M-x gptel-agent             Start agent session                     Opens project chat with tools
C-u M-x gptel-agent         Start agent with options                Choose preset/dir before starting
C-c RET                     gptel-send                              Send task to agent (in buffer)
M-x gptel-agent-update      Reload agent definitions                Refreshes Markdown/Org agent specs
M-x gptel-menu              Switch agent/plan preset                Toggle between agent and plan

M-x eglot                   Start LSP server                        Connects project to LSP
M-.                         xref-find-definitions                   Jump to symbol definition
M-,                         xref-go-back                            Jump back from definition
M-?                         xref-find-references                    List all references to symbol
C-h .                       display-local-help / eldoc              Show type signature & docs
M-x eglot-rename            Rename symbol across project            LSP-aware variable/function rename
M-x eglot-code-actions      Apply quick-fix / refactor              Triggers LSP code actions at point
M-x eglot-format            Format buffer or region                 Runs LSP formatter on code
M-g n / M-g p               next-error / previous-error             Jump to next / previous diagnostic
M-x eglot-reconnect         Restart LSP server                      Reconnects if server stalls
")

(defun gavyt-help-function()
  (interactive)
  (switch-to-buffer "gavyt-help")
     (with-current-buffer
          (insert gavyt-help)))

(keymap-global-set "C-c h" #'gavyt-help-function)
