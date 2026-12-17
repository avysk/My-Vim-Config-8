if !get(g:, 'ollama_enabled', 0)
  finish
endif

runtime autoload/ollama.vim

function! ollama#UpdatePreview(suggestion) abort
  call ollama#logger#Debug("UpdatePreview: suggestion='" .. json_encode(a:suggestion) .. "'")
  if empty(a:suggestion)
    return ollama#ClearPreview()
  endif
  let l:text = split(a:suggestion, "\r\n\\=\\|\n", 1)
  if empty(l:text[-1])
    call remove(l:text, -1)
  endif
  if empty(l:text) || !(has('patch-9.0.0185') && has('textprop'))
    return ollama#ClearPreview()
  endif
  call ollama#ClearPreview()
  if !empty(l:text[0])
    call prop_add(line('.'), col('.'), {'type': 'OllamaSuggestion', 'text': l:text[0]})
  endif
  for l:line in l:text[1:]
    call prop_add(line('.'), 0,
          \ {'type': 'OllamaSuggestion', 'text_align': 'below', 'text': l:line})
  endfor
endfunction
