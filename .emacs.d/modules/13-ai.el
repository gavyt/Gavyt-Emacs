;;; -*- lexical-binding: t; -*-
(use-package gptel
  :ensure t
 )
;; Llama.cpp offers an OpenAI compatible API
;; llama serve --reasoning off -m 'D:\models\LFM3-1.7B-F16.gguf'
(gptel-make-openai "llama-cpp"          ;Any name
  :stream t                             ;Stream responses
  :protocol "http"
  :host "localhost:9931"                ;Server location (llama.cpp defaults to 9931, llamafile to 8080)
  :models '(llama-cpp))                      ;Any names, doesn't matter for Llama

(use-package gptel-agent
  :vc ( :url "https://github.com/karthink/gptel-agent"
        :rev :newest)
  :config (gptel-agent-update))         ;Read files from agents directories

(defun prompt-fast-answer ()
  (interactive)
  (insert " Answer short, like its tl;dr."))

(keymap-global-set  "C-c p" 'prompt-fast-answer)
