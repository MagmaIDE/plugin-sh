# Pure-Janet JetBrains-style language intelligence for sh.

(def- sh-keywords ["if" "then" "else" "elif" "fi" "case" "esac" "for" "select" "while" "until" "do" "done" "in" "function" "time" "local" "export" "readonly" "unset" "return" "exit" "source" "echo" "printf" "set" "shift" "trap"])
(def- sh-stdlib ["set -euo pipefail" "echo" "printf" "grep" "sed" "awk" "find" "xargs" "mkdir -p"])
(def- sh-symbol-rules [["function " "function"]])
(def- sh-import-prefixes ["source " ". "])

(lang-intel/define "sh"
  {:keywords sh-keywords
    :completions (janet-intel/context-completions "sh" sh-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "sh" buf path text sh-symbol-rules sh-import-prefixes))
    :hover (janet-intel/hover-with-ast "sh")
    :inspections [(janet-intel/todo-inspection "sh")
                  (janet-intel/trailing-ws-inspection "sh")]
    :intentions [(janet-intel/flip-eq-intention "sh")
                 (janet-intel/doc-comment-intention "sh" "#")]})
