lua << EOF
vim.pack.add({
    'https://github.com/ibhagwan/fzf-lua',

    -- LSP
    'https://github.com/neovim/nvim-lspconfig',

    -- Misc
    'https://github.com/liuchengxu/vim-which-key',
    'https://github.com/nvim-lualine/lualine.nvim',

    -- Languages
    'https://github.com/tikhomirov/vim-glsl',
    'https://github.com/mechatroner/rainbow_csv',

    -- Git
    'https://github.com/lewis6991/gitsigns.nvim',

    -- Theme
    'https://github.com/nvim-tree/nvim-web-devicons',
    'https://github.com/EdenEast/nightfox.nvim',
    'https://github.com/chrisbra/unicode.vim',

    -- illuminate symbols under cursor
    'https://github.com/RRethy/vim-illuminate',

    --" Images
    -- Clip image directly into neovim
    'https://github.com/HakonHarnes/img-clip.nvim',

    'https://github.com/echasnovski/mini.indentscope',

    -- Render image in markdown
    'https://github.com/3rd/image.nvim',
    -- Render math in markdown
    'https://github.com/Thiago4532/mdmath.nvim',

    -- Treesitter
    {
            src = 'https://github.com/nvim-treesitter/nvim-treesitter',
            version = 'main'
    },

    'https://github.com/suderio/autolang.nvim'

    -- Turns ansi code into nice colors
    ,'https://github.com/0xferrous/ansi.nvim'

    -- 
    , 'https://github.com/nvim-lua/plenary.nvim'
    ,'https://github.com/nvimtools/none-ls.nvim'
    
    , 'https://codeberg.org/mfussenegger/nvim-dap.git'
    , 'https://github.com/igorlfs/nvim-dap-view'
    , 'https://codeberg.org/mfussenegger/nvim-dap-python'
    , 'https://github.com/theHamsta/nvim-dap-virtual-text'

})

require('vim._core.ui2').enable({
  msg = {
    targets = 'msg'
  },
})
EOF

" set completeopt=menuone,noselect
set completeopt=menu,menuone,noselect

set inccommand=nosplit

let mapleader = "\<Space>"
set list

noremap <Leader><Space> <cmd>FzfLua jj_files<cr>
noremap <Leader>o <cmd>FzfLua oldfiles<cr>
noremap <Leader>b <cmd>FzfLua buffers<cr>
noremap <Leader>/ <cmd>FzfLua live_grep<cr>
noremap <Leader>* <cmd>:lua FzfLua.live_grep({search = vim.fn.expand('<cword>')})<cr>
noremap <Leader>s <cmd>:lua FzfLua.git_diff({ cmd = "jj diff --name-only", previewer = { cmd_modified    = "jj diff --git --no-pager --no-color {file} {ref}"} })<cr>
noremap <Leader>S <cmd>:lua FzfLua.git_diff({ cmd = "jj diff --from 'fork_point(trunk()..@)-' --name-only", previewer = { cmd_modified    = "jj diff --git --no-pager --no-color {file} {ref} --from 'fork_point(trunk()..@)-'"} })<cr>
noremap <Leader>ca <cmd>FzfLua lsp_code_actions previewer=codeaction_native<cr>

noremap <Leader>cD <cmd>FzfLua lsp_incoming_calls<cr>
noremap <Leader>cR <cmd>FzfLua lsp_references<cr>
noremap <Leader>cd <cmd>FzfLua lsp_definitions<cr>

noremap <Leader>ci <cmd>FzfLua lsp_implementations<cr>

noremap <Leader>cl :lua vim.lsp.codelens.run()<cr>
noremap <Leader>cr :lua vim.lsp.buf.rename()<cr>
noremap <Leader>ch :lua vim.lsp.buf.hover { border = "rounded" }<cr>
noremap <Leader>ct <cmd>FzfLua lsp_typedefs<cr>
noremap <Leader>cs <cmd>FzfLua lsp_live_workspace_symbols<cr>
noremap <Leader>cf :lua vim.lsp.buf.format()<cr>
noremap <Leader>ee :lua vim.diagnostic.open_float { border = "rounded" }<cr>

" Git things
noremap <Leader>gh <cmd>Gitsigns preview_hunk<cr>
noremap <Leader>gp <cmd>Gitsigns prev_hunk<cr>
noremap <Leader>gn <cmd>Gitsigns next_hunk<cr>
noremap <Leader>gU <cmd>Gitsigns reset_hunk<cr>
noremap <Leader>gs <cmd>Gitsigns stage_hunk<cr>
noremap <Leader>gtd <cmd>Gitsigns toggle_deleted<cr>
noremap <Leader>gbo <cmd>Gitsigns change_base origin/dev<cr>
noremap <Leader>gbh <cmd>Gitsigns change_base HEAD<cr>

set clipboard=unnamed,unnamedplus
set mouse=a

set spell
set smartcase
set ignorecase

set shiftwidth=4
set tabstop=4
set softtabstop=4
set expandtab

" save a file as sudo
cmap w!! $!sudo tee > /dev/null %

set scrolloff=10
set scrolloffpad=10

set updatetime=100

set signcolumn=yes

lua << EOF
vim.lsp.enable('rust_analyzer')
vim.lsp.enable('pyright')
vim.lsp.enable('ccls')
vim.lsp.enable('julials')

-- local symbols = {error = ' ', warn = ' ', info = ' ', hint = ' '}
local symbols = {error = ' ', warn = ' ', info = ' ', hint = ' '}

vim.diagnostic.config({
  virtual_text = true,
  signs = {
       text = {
         [vim.diagnostic.severity.ERROR] = symbols["error"],
         [vim.diagnostic.severity.WARN] = symbols["warn"],
         [vim.diagnostic.severity.INFO] = symbols["info"],
         [vim.diagnostic.severity.HINT] = symbols["hint"]
       }

      },
  underline = true,
  update_in_insert = true,
  severity_sort = true,
})


-- blink = require("blink.cmp")
-- blink.setup({
--   completion = {
--        documentation = {
--             -- Controls whether the documentation window will automatically show when selecting a completion item
--             auto_show = true,
--         },
--     },
--     signature = { enabled = true }
-- })


vim.lsp.enable('asm')
vim.lsp.config('asm', {
    single_file_support = true,
})

vim.lsp.enable('nil_ls')
vim.lsp.config('nil_ls', {
   settings = {
        ['nil'] = {
          formatting = {
            command = { "nixpkgs-fmt" },
          },
        }
   }
})

local default_caps = {
  workspace = {
    didChangeWatchedFiles = {
      dynamicRegistration = false,
    },
  },
}

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    -- Inlay hint
    vim.lsp.inlay_hint.enable(true, { 0 })

    -- Setup color
    vim.lsp.document_color.enable(true, { 0 } , {style = 'virtual'})

    -- Completion
    vim.lsp.completion.enable(true, ev.data.client_id, 0, {
		autotrigger = true,
      })
      vim.keymap.set("i", "<C-space>", vim.lsp.completion.get, { desc = "trigger autocompletion" })
  end,
})

vim.lsp.enable('yamlls')
vim.lsp.enable('cssls')

vim.lsp.enable('ts_ls')
vim.lsp.enable('vue_ls')

vim.lsp.enable('hls')
vim.lsp.config('hls', {
    single_file_support = true,
    cmd = {
      "haskell-language-server",
        "--lsp",
        -- "--debug", "--logfile", "/tmp/hls.log"
        -- "+RTS", "--nonmoving-gc", "-RTS"
        -- Run haskell language server memory profiling, every 10s, should not have impact of performance but I'll have a profile after long editing sessions.
        -- "+RTS", "-l", "-hT", "-i5", "-RTS"
    },

    -- https://github.com/neovim/neovim/pull/22405
    capabilities = default_caps,

    settings = {
        haskell = {
            -- checkProject = false,
            -- checkParents = "NeverCheck",

            plugin = {
                 ["hlint"] = {
                     globalOn = false;
                 },
                 ["importLens"] = {
                    inlayHintsOn = true;
                    codeActionOn = false;
                    codeLensOn = false;
                 };
                 ["explicit-fields"] = {
                    inlayHintsOn = false;
                 };
                 ["semanticTokens"] = {
                     globalOn = true;
                 };
            },
        }
    }
})

null_ls = require("null-ls")
null_ls.setup({
  sources = {
    -- python
    null_ls.builtins.formatting.black,
    -- javascript
    null_ls.builtins.formatting.prettier
  },
})

require('nightfox').setup({
    options = {
        styles = {
            comments = "italic",
        },
    }
})

-- fzflua logic
local fzflua = require'fzf-lua'
fzflua.register_ui_select()
fzflua.setup({
  winopts = {
      preview = {
          layout = "vertical";
      }
  }
})

-- Setup of the pyf parser
vim.api.nvim_create_autocmd('User', { pattern = 'TSUpdate',
callback = function()
  require('nvim-treesitter.parsers').pyf = {
    install_info = {
      -- I did NOT succeed at generating from the remote repo, I don't know
      -- why, so instead I've run the thing in my local checkout
      -- url = "https://github.com/guibou/PyF",
      path = "~/dev/PyF/tree-sitter-pyf/",
      -- location = 'tree-sitter-pyf', -- only needed if the parser is in subdirectory of a "monorepo"
      -- generate = true, -- only needed if repo does not contain pre-generated `src/parser.c`
      -- generate_from_json = false, -- only needed if repo does not contain `src/grammar.json` either
      queries = 'vim-plugin/after/queries/pyf', -- also install ueries from given directory
    },
  }
end})

-- It helps debugging, I can just open a .pyf file and see if it works, without the added step of haskell injection
vim.filetype.add({
  extension = {
    pyf = "pyf",
  },
})
vim.treesitter.language.register("pyf", { "pyf" })

-- Extend my haskell injections and highlight for quasiquotes so it detect the pyf namespace.
vim.treesitter.query.set(
          'haskell',
          'injections',
          [[
; extends
(quasiquote
  (quoter) @_name
  (#eq? @_name "fmt")
  ((quasiquote_body) @injection.content)
  (#set! injection.language "pyf"))

(quasiquote
  (quoter) @_name
  (#eq? @_name "fmtTrim")
  ((quasiquote_body) @injection.content)
  (#set! injection.language "pyf"))
        ]])

vim.treesitter.query.set(
          'haskell',
          'highlights',
          [[
; extends
(quasiquote_body) @string
(string) @spell
(haddock) @spell
]])
-- 
-- (ERROR) @error

local ts_lang = { "haskell", "json", "vim", "python", "lua", "markdown", "latex", "glsl", "pyf", "markdown_inline", "cpp"}
require('nvim-treesitter').install(ts_lang)

vim.api.nvim_create_autocmd('FileType', {
  pattern = ts_lang,
  callback = function() vim.treesitter.start() end,
})



require('gitsigns').setup {
    numhl = false,
    signcolumn = true,
    -- linehl = true,
    -- word_diff = true,
    -- current_line_blame = true,
}

statusline = {
  lualine_a = {'mode'},
  lualine_c = {
      -- 'branch',
      {'diagnostics',
      sources = {'nvim_workspace_diagnostic'},
      symbols = symbols}
  },
  lualine_b = {},

  lualine_z = {},
  lualine_y = {},
  lualine_x = {}
}


local function get_haskell_module(full_path)
  local rel_path = vim.fn.fnamemodify(full_path, ':.')
  local no_ext = rel_path:gsub('%.l?hs$', '')

  local segments = {}
  -- split into directoryies
  for segment in no_ext:gmatch('[^/\\]+') do
    table.insert(segments, segment)
  end

  local mod_parts = {}

  -- Starts from the back and go backward until there is no matching segment
  for i = #segments, 1, -1 do
    if segments[i]:match('^[A-Z]') then
      table.insert(mod_parts, 1, segments[i])
    else
      break
    end
  end

  return #mod_parts > 0 and table.concat(mod_parts, '.') or rel_path
end

local function copy_haskell_module_name(bufnr)
  local full_path = vim.api.nvim_buf_get_name(bufnr)
  if full_path == '' then return end

  local result = get_haskell_module(full_path)

  vim.fn.setreg('+', result)
  vim.fn.setreg('*', result)
  vim.notify('Copied: ' .. result, vim.log.levels.INFO)
end

copy_current_file_path = function(bufnr)
  local full_path = vim.api.nvim_buf_get_name(bufnr)
  if full_path == '' then return end

  local filename = vim.fn.fnamemodify(full_path, ':.')

  vim.fn.setreg('+', filename)
  vim.fn.setreg('*', filename)
  vim.notify('Copied: ' .. filename, vim.log.levels.INFO)
end


winbar = {
  lualine_b = {{'filetype', icon_only = true}, {
      'filename',
      path=1,
      on_click =
            function(_nb_of_clicks, button, _modifiers)
              -- Get the id of the currently focused window by the mouse
              -- This is important because I'm used to click on a window which
              -- in not the one focused and most of the time it does not copy as
              -- expected.

              local winid = vim.fn.getmousepos().winid
              if winid == 0 then return end
              local bufnr = vim.api.nvim_win_get_buf(winid)

              if button == 'l'
              then
                copy_current_file_path(bufnr)
              else
                copy_haskell_module_name(bufnr)
              end
            end,
      }},
      lualine_c = { },
  lualine_a = {},
  lualine_x = {{
      'diagnostics',
      sources = {'nvim_diagnostic'},
      symbols = symbols}
  },
  lualine_y = {'searchcount'},
  lualine_z = {'progress', 'location'}
}


require('lualine').setup {
  options = {
    global_status = true,
    icons_enabled = true,
    theme = 'auto',
    component_separators = { left = '', right = ''},
    section_separators = { left = '', right = ''},
    disabled_filetypes = {
      statusline = {},
      winbar = {"dap-view", "dap-view-term", "dap-view-hover", "dap-view-help"},
    },
    ignore_focus = {},
    always_divide_middle = true,
    globalstatus = true,
    refresh = {
      statusline = 1000,
      tabline = 1000,
      winbar = 1000,
    }
  },
  sections = statusline,
  sections_inactive = statusline,
  tabline = {},
  winbar = winbar,
  inactive_winbar = winbar,
  extensions = {}
}

-- LSP progress directly in the UI
vim.api.nvim_create_autocmd('LspProgress', {
  callback = function(ev)
    local value = ev.data.params.value
    if not value then return end

    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    local client_name = client and client.name or 'LSP'
    local msg = value.message or ''
    local title = value.title or ''

    local status = 'running'
    if value.kind == 'end'
        then
        status = 'success'
        end

    vim.api.nvim_echo({ { ('[%s] %s %s'):format(client_name, title, msg) } }, false, {
      id = 'lsp.' .. tostring(ev.data.params.token),
      kind = 'progress',
      source = 'vim.lsp',
      title = title,
      status = status,
      percent = value.percentage,
    })
  end,
})

local watchfiles = require('vim.lsp._watchfiles')
local default_watchfunc = watchfiles._watchfunc
watchfiles._watchfunc = function(path, opts, callback)
  if path == "/home/guillaume" or path == "/nix/store" or path == "/nix" or path == "/"
  then
      vim.api.nvim_echo({{"ignored watch_file: ".. path}}, true, {})
      return function()
        vim.api.nvim_echo({{"ignored watch_file_end:"..path}}, true, {})
      end
  else
    return default_watchfunc(path, opts, callback)
  end
end

require("image").setup()

require('mini.indentscope').setup(
{
    symbol = "▎",
    draw = {
        animation = require('mini.indentscope').gen_animation.none(),
    };
    options = {
        border = "none",
    },
})

-- autoformat on save
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp", { clear = true }),
  callback = function(args)
    -- Only enabling format on save for some directories
    jinko = "/home/guillaume/jinko"
    local v = args.file:match("%.hs$")
    if string.sub(args.file, 0, string.len(jinko)) == jinko and v
    then
    else
      print("format on save disabled for " .. args.file)
      return
    end


    -- 2
    vim.api.nvim_create_autocmd("BufWritePre", {
      -- pattern = {'*.hs'},
      -- 3
      buffer = args.buf,
      callback = function()
        -- 4 + 5
        vim.lsp.buf.format {async = false, id = args.data.client_id }
      end,
    })
  end
})


-- Override diagnostics in HLS
-- For me, error are stuffs which will completly block compilation
-- Warnings are stuff which are certainly incorrect and must be fixed first
-- Info are mostly irrelevant, that's most of the time for "beauty"
-- HINT: stuff that can be accepted in prod, that's usually deprecation
-- warning not yet addressed.
local haskell_diagnostic_severity = {
      -- No type signature at top level
      ["GHC-38417"] = vim.diagnostic.severity.INFO,
      -- Redundant import
      ["GHC-38856"] = vim.diagnostic.severity.INFO,
      -- Name shadowing
      ["GHC-63397"] = vim.diagnostic.severity.INFO,
      -- Defined but not used
      ["GHC-40910"] = vim.diagnostic.severity.INFO,
      -- Defaulting
      ["GHC-18042"] = vim.diagnostic.severity.INFO,
      -- Warnings and deprecated
      ["GHC-63394"] = vim.diagnostic.severity.HINT,
      -- Deprecated
      ["GHC-68441"] = vim.diagnostic.severity.HINT,
     }

-- Save the original handler
local orig_handler = vim.lsp.handlers["textDocument/publishDiagnostics"]

vim.lsp.handlers["textDocument/publishDiagnostics"] = function(err, result, ctx, config)
  if result and result.diagnostics then
    for _, diag in ipairs(result.diagnostics) do
      new_severity = haskell_diagnostic_severity[diag.code]
      if new_severity ~= nil
      then
        diag.severity = new_severity
      end
    end
  end
  -- Pass to original handler
  orig_handler(err, result, ctx, config)
end

vim.api.nvim_create_autocmd("LspTokenUpdate", {
  callback = function(args)
    local token = args.data.token
    if token.type == "variable" then
      vim.lsp.semantic_tokens.highlight_token(
        token, args.buf, args.data.client_id, "@lsp.type.variable", {priority = 200})
    end
  end,
})


-- local actions = require "telescope.actions"
-- local action_state = require "telescope.actions.state"
-- local function change_gitsign_base(prompt_bufnr, map)
--   actions.select_default:replace(function()
--     actions.close(prompt_bufnr)
--     local selection = action_state.get_selected_entry()
--     vim.cmd{ cmd = "Gitsigns", args = {"change_base", '"' .. selection.value .. '"'}}
--   end)
--   return true
-- end
-- 
-- gitsign_change_base_using_jj = function()
--   local opts = {
--     git_command={"jj","log","--no-graph","--template","telescope", "-r", "trunk()::@"},
--     attach_mappings = change_gitsign_base
--   }
--   require("telescope.builtin").git_commits(opts)
-- end


-- Change colorscheme when receiving signal
vim.api.nvim_create_autocmd({"Signal"}, {
     callback = function()
       vim.schedule(load_theme_from_os_preferences)
	end
})


function next_diag(offset)
   -- Try to jump to first error, if not, jump to every diag
   if vim.diagnostic.jump{ count = offset, float= { border = "rounded" }, severity =  vim.diagnostic.severity.ERROR } == nil
       then vim.diagnostic.jump{ count = offset, float= { border = "rounded" } }
    end
end

vim.keymap.set('n', '<leader>en', function() next_diag(1) end)
vim.keymap.set('n', '<leader>ep', function() next_diag(-1) end)

-- require("image").setup()
-- require("mdmath").setup({
--  hide_on_insert = false,
-- })

-- Display something when syntax error from treesitter
-- vim.api.nvim_set_hl(0, "@error", { standout = true})     
vim.api.nvim_create_autocmd({ "InsertEnter" }, {
callback = function()
    vim.api.nvim_set_hl(0, "@error", { standout = false})     
end
})

vim.api.nvim_create_autocmd({ "InsertLeave" }, {
callback = function()
    vim.api.nvim_set_hl(0, "@error", { standout = true})     
end
})

require('ansi').setup({
  -- Automatically enable for configured filetypes
  auto_enable = true,

  -- Automatically enable when buffer content was read from stdin
  -- Useful for commands like: cat file.log | nvim -
  auto_enable_stdin = true,

  -- Filetypes to auto-enable when auto_enable is true
  filetypes = { 'log' },
})

local dap = require('dap')
dap.adapters["haskell-debugger"] = {
  type = "server",
  port = "${port}",
  executable = {
    command = "/home/guillaume/.local/bin/hdb",
    args = {
      "server", "--port", "${port}"
    }
  }
}

dap.configurations.haskell = {
  {
    type = "haskell-debugger",
    request = "launch",
    name = "hdb:file:main",
    entryFile = "${file}",
    entryPoint = "main",
    projectRoot = "${workspaceFolder}",
    entryArgs = {},
    extraGhcArgs = {},
  },
}

require("dap-python").setup("python3")
require("nvim-dap-virtual-text").setup()

-- Open the documentation url (http) for the symbol under cursor
local function open_lsp_doc_url()
  local params = vim.lsp.util.make_position_params(0, "utf-8")

  vim.lsp.buf_request(0, "textDocument/hover", params, function(err, result, ctx, config)
    if err or not result or not result.contents then
      vim.notify("No documentation found", vim.log.levels.WARN)
      return
    end

    local lines = vim.lsp.util.convert_input_to_markdown_lines(result.contents)
    local text = table.concat(lines, "\n")

    -- the url is usually in markdown such as [Documentation](...), so I match until the parethesis
    local url = text:match("https?://[^)]+")

    if url then
      vim.ui.open(url)
      vim.notify("Opened doc for " .. url, vim.log.levels.INFO)
    else
      vim.notify("No documenation URL", vim.log.levels.INFO)
    end
  end)
end

-- Création du mapping sur <Leader>j
vim.keymap.set("n", "<Leader>j", open_lsp_doc_url, { desc = "Ouvrir l'URL de la doc LSP dans le navigateur" })


EOF

noremap <Leader>gb <cmd>lua gitsign_change_base_using_jj()<cr>
noremap <Leader>eh <cmd>FzfLua lsp_workspace_diagnostics<cr>
noremap <Leader>ei <cmd>FzfLua lsp_workspace_diagnostics severity_limit=3<cr>
noremap <Leader>ew <cmd>FzfLua lsp_workspace_diagnostics severity_limit=2<cr>
noremap <Leader>ee <cmd>FzfLua lsp_workspace_diagnostics severity_limit=1<cr>

" Folding: I don't like it
" set foldmethod=expr
" set foldexpr=nvim_treesitter#foldexpr()

" Setup which key
nnoremap <silent> <leader> :WhichKey '<Space>'<CR>

" Allow file change
set hidden

set list listchars=tab:\ \ ▸,trail:·,precedes:←,extends:→,nbsp:␣

" break at word boundaries
set linebreak
autocmd BufEnter *.hs setlocal shiftwidth=2

let g:mkdp_browser='firefox'

" Lenses updates
" I'm not fan of code lens. In haskell, it does not bring much benefit and is
" replaced by inlay hint on most use case I like.
" autocmd BufEnter,InsertLeave *.hs lua vim.lsp.codelens.refresh({ bufnr = 0})

tnoremap <Esc> <C-\><C-n>

set nu relativenumber

"sign define DiagnosticSignError text= linehl= texthl=DiagnosticSignError numhl=
"sign define DiagnosticSignWarn text= linehl= texthl=DiagnosticSignWarn numhl=
"sign define DiagnosticSignInfo text= linehl= texthl=DiagnosticSignInfo numhl=
"sign define DiagnosticSignHint text= linehl= texthl=DiagnosticSignHint numhl=

set laststatus=3
" set cmdheight=0

" TODO: tune the winbar so filename change color relative to the mode
" set winbar=%!WinBar()

" Actually, numbers are taking too much place
set nonu
set norelativenumber

" This way I can have signs and git line
set signcolumn=yes:2

" Some quick shortcut to file I care about
noremap <Leader>qv <cmd>:e ~/nixos_config/home/.vimrc<cr>
noremap <Leader>qh <cmd>:e ~/nixos_config/home.nix<cr>

"s Nice diff with commont parts in lines
set diffopt+=linematch:50

" Automatic compression/decompression of jsonzlib files
" The write file is not guranteed to be the same as the input file
augroup jsonzlib
  autocmd!
  autocmd BufReadPre,FileReadPre	*.jsonzlib set bin
  autocmd BufReadPost,FileReadPost	*.jsonzlib '[,']!jsonzlib-decompress
  autocmd BufReadPost,FileReadPost	*.jsonzlib set nobin
  autocmd BufReadPost,FileReadPost	*.jsonzlib set filetype=json
  autocmd BufReadPost,FileReadPost	*.jsonzlib execute ":doautocmd BufReadPost " .. expand("%:r")
  autocmd BufWritePost *.jsonzlib silent execute '!jsonzlib-compress < ' . shellescape(expand('%:p')) . ' > ' . shellescape(expand('%:p') . '.tmp') . ' && mv ' . shellescape(expand('%:p') . '.tmp') . ' ' . shellescape(expand('%:p'))
augroup END

