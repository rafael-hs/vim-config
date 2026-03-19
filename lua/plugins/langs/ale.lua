vim.cmd[[
let g:ale_fixers = {
      \  '*': ['remove_trailing_lines', 'trim_whitespace'],
      \ 'javascript': ['eslint'],
      \ 'typescript': ['prettier'],
      \ 'html': ['prettier'],
      \ 'css': ['prettier'],
      \ 'scss': ['prettier'],
      \ 'json': ['prettier'],
      \ 'markdown': ['prettier'],
      \ 'vue': ['prettier'],
      \ 'angular': ['prettier'],
      \ 'sass': ['prettier'],
      \ 'elixir': ['mix_format'],
      \ 'go': ['gofmt'],
      \ 'yaml': ['prettier'],
      \ 'yml': ['prettier'],
      \}
]]

vim.g.ale_fix_on_save = true
