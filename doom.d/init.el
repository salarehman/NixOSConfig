(doom! :input
       :completion
       company
       vertico
       :ui
       doom
       doom-dashboard
       hl-todo
       modeline
       ophints
       (popup +defaults)
       vc-gutter
       vi-tilde-fringe
       workspaces
       :editor
       (evil +everywhere)
       file-templates
       fold
       snippets
       :emacs
       dired
       electric
       undo
       vc
       (eww +bindings)
       :checkers
       syntax
       :tools
       (eval +overlay)
       lsp
       lookup       
       magit
        llm
       :lang
       nix
       (latex +cdlatex)
       emacs-lisp
       common-lisp
       (cc +lsp)
       markdown
       schemm
       (julia +lsp) 
       org
       sh
       (python +lsp)
       (java +lsp)
       (csharp +lsp)
       
       
       :config
       (default +bindings +smartparens))


(add-to-list 'auto-mode-alist '("\\.pdf\\'" . doc-view-mode))

