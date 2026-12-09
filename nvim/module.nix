{
  pkgs,
  lib,
  ...
}:
let
  inherit (pkgs) vimPlugins;

  treesitterGrammars = vimPlugins.nvim-treesitter.withPlugins (
    p: with p; [
      bash
      c
      comment
      cpp
      css
      diff
      dockerfile
      html
      hyprlang
      java
      javascript
      json
      latex
      lua
      markdown
      markdown_inline
      nix
      python
      query
      regex
      rust
      svelte
      toml
      tsx
      typescript
      vim
      vimdoc
      yaml
    ]
  );

  mkEntry = drv: {
    name = lib.getName drv;
    path = drv;
  };
  mini = name: {
    inherit name;
    path = vimPlugins.mini-nvim;
  };

  lazyFarm = pkgs.linkFarm "lazy-plugins" (
    [
      {
        name = "nvim-treesitter";
        path = treesitterGrammars;
      }
    ]
    ++ map mkEntry (
      with vimPlugins;
      [
        LazyVim
        lazy-nvim
        snacks-nvim
        tokyonight-nvim
        lualine-nvim
        bufferline-nvim
        indent-blankline-nvim
        which-key-nvim
        trouble-nvim
        noice-nvim
        nui-nvim
        dressing-nvim
        nvim-web-devicons
        gitsigns-nvim
        persistence-nvim
        todo-comments-nvim
        grug-far-nvim
        ts-comments-nvim
        nvim-lspconfig
        conform-nvim
        nvim-lint
        lazydev-nvim
        nvim-treesitter-textobjects
        nvim-ts-autotag
        telescope-nvim
        telescope-fzf-native-nvim
        plenary-nvim
        neo-tree-nvim
        nvim-cmp
        cmp-nvim-lsp
        cmp-buffer
        cmp-path
        cmp_luasnip
        luasnip
        friendly-snippets
        toggleterm-nvim
        nvim-autopairs
        nvim-surround
      ]
    )
    ++ map mini [
      "mini.ai"
      "mini.icons"
      "mini.pairs"
      "mini.surround"
      "mini.hipatterns"
      "mini.files"
      "mini.indentscope"
      "mini.comment"
    ]
  );
in
{
  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    vimdiffAlias = true;

    globals.mapleader = " ";

    extraPackages = with pkgs; [
      ripgrep
      fd
      git
      bash-language-server
      clang-tools
      jdt-language-server
      lua-language-server
      nil
      pyright
      rust-analyzer
      svelte-language-server
      taplo
      texlab
      typescript
      typescript-language-server
      vscode-langservers-extracted
      yaml-language-server
      black
      nixfmt
      prettier
      rustfmt
      stylua
    ];

    extraPlugins = [ vimPlugins.lazy-nvim ];

    keymaps = [
      {
        mode = "t";
        key = "<Esc><Esc>";
        action = "<C-\\><C-n>";
        options.desc = "Выйти из terminal-mode";
      }
    ];

    extraConfigLuaPost = ''
      require("lazy").setup({
        spec = {
          { "LazyVim/LazyVim", import = "lazyvim.plugins" },

          { "LazyVim/LazyVim", opts = { news = { lazyvim = false } } },

          { "mason-org/mason.nvim", enabled = false },
          { "mason-org/mason-lspconfig.nvim", enabled = false },

          { "neovim/nvim-lspconfig", opts = { servers = {
            bashls = {},
            clangd = {},
            jdtls = {},
            nil_ls = {},
            pyright = {},
            rust_analyzer = {
              settings = { ["rust-analyzer"] = { check = { command = "clippy" } } },
            },
            svelte = {},
            taplo = {},
            texlab = {},
            ts_ls = {
              filetypes = { "javascript", "typescript", "javascriptreact", "typescriptreact", "svelte" },
            },
            yamlls = { settings = { yaml = { format = { enable = true } } } },
            cssls = {},
            html = {},
            jsonls = {},
          } } },

          { "stevearc/conform.nvim", opts = { formatters_by_ft = {
            lua = { "stylua" },
            python = { "black" },
            rust = { "rustfmt" },
            nix = { "nixfmt" },
            toml = { "taplo" },
            javascript = { "prettier" },
            javascriptreact = { "prettier" },
            typescript = { "prettier" },
            typescriptreact = { "prettier" },
            json = { "prettier" },
            jsonc = { "prettier" },
            css = { "prettier" },
            scss = { "prettier" },
            html = { "prettier" },
          } } },

          { "folke/tokyonight.nvim", opts = {
            style = "night",
            styles = {
              comments = { italic = true },
              keywords = { italic = true },
              sidebars = "dark",
              floats = "dark",
            },
            sidebars = { "qf", "help", "neo-tree", "trouble" },
          } },

          { "nvim-lualine/lualine.nvim", opts = {
            options = {
              theme = "tokyonight",
              globalstatus = true,
              component_separators = { left = "", right = "" },
              section_separators = { left = "", right = "" },
              disabled_filetypes = { statusline = { "neo-tree", "toggleterm" } },
            },
            sections = {
              lualine_a = { "mode" },
              lualine_b = { "branch", "diff", "diagnostics" },
              lualine_c = { { "filename", path = 1 } },
              lualine_x = { "filetype" },
              lualine_y = { "progress" },
              lualine_z = { "location" },
            },
          } },

          { "akinsho/bufferline.nvim", opts = { options = {
            mode = "buffers",
            diagnostics = "nvim_lsp",
            show_buffer_close_icons = false,
            show_close_icon = false,
            separator_style = "thin",
            always_show_bufferline = false,
            offsets = {
              { filetype = "neo-tree", text = "Explorer", text_align = "left", separator = true },
            },
          } } },

          { "lukas-reineke/indent-blankline.nvim", opts = {
            indent = { char = "│" },
            scope = { enabled = true, show_start = false, show_end = false },
            exclude = {
              filetypes = { "help", "neo-tree", "trouble", "toggleterm", "terminal", "markdown" },
            },
          } },

          { "lewis6991/gitsigns.nvim", opts = {
            current_line_blame = false,
            signs = {
              add = { text = "│" },
              change = { text = "│" },
              delete = { text = "_" },
              topdelete = { text = "‾" },
              changedelete = { text = "~" },
              untracked = { text = "┆" },
            },
            on_attach = function(bufnr)
              local gitsigns = require("gitsigns")
              local function bmap(mode, lhs, rhs, desc)
                vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
              end
              bmap("n", "]h", gitsigns.next_hunk, "Следующий хунк")
              bmap("n", "[h", gitsigns.prev_hunk, "Предыдущий хунк")
              bmap("n", "<leader>hp", gitsigns.preview_hunk, "Просмотр хунка")
              bmap("n", "<leader>hs", gitsigns.stage_hunk, "Застейджить хунк")
              bmap("n", "<leader>hr", gitsigns.reset_hunk, "Откатить хунк")
              bmap("v", "<leader>hs", function()
                gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
              end, "Застейджить выделение")
              bmap("n", "<leader>hb", function()
                gitsigns.blame_line({ full = true })
              end, "Blame строки")
              bmap("n", "<leader>hd", gitsigns.diffthis, "Diff файла")
            end,
          } },

          { "nvim-neo-tree/neo-tree.nvim", opts = {
            close_if_last_window = true,
            enable_git_status = true,
            enable_diagnostics = true,
            filesystem = {
              follow_current_file = { enabled = true },
              use_libuv_file_watcher = true,
              filtered_items = { hide_dotfiles = false, hide_gitignored = true },
            },
            window = { width = 34 },
          }, keys = {
            { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Проводник" },
            { "<leader>o", "<cmd>Neotree focus<cr>", desc = "Фокус в проводник" },
          } },

          { "nvim-telescope/telescope.nvim", opts = {
            defaults = {
              prompt_prefix = "  ",
              selection_caret = " ",
              path_display = { "smart" },
              file_ignore_patterns = {
                "%.git/",
                "node_modules",
                "__pycache__",
                "%.venv",
                "venv/",
                "%.env",
                "target/",
                "dist/",
                "build/",
                "result",
                ".DS_Store",
                ".pytest_cache",
              },
              mappings = {
                i = {
                  ["<C-j>"] = "move_selection_next",
                  ["<C-k>"] = "move_selection_previous",
                  ["<C-q>"] = "send_selected_to_qflist",
                },
              },
            },
            extensions = {
              fzf = {
                fuzzy = true,
                override_generic_sorter = true,
                override_file_sorter = true,
                case_mode = "smart_case",
              },
            },
          } },

          { "hrsh7th/nvim-cmp", opts = function(_, opts)
            local cmp = require("cmp")
            local luasnip = require("luasnip")
            require("luasnip.loaders.from_vscode").lazy_load()
            opts.snippet = {
              expand = function(args)
                luasnip.lsp_expand(args.body)
              end,
            }
            opts.window = {
              completion = cmp.config.window.bordered(),
              documentation = cmp.config.window.bordered(),
            }
            opts.mapping = cmp.mapping.preset.insert({
              ["<C-Space>"] = cmp.mapping.complete(),
              ["<C-e>"] = cmp.mapping.abort(),
              ["<CR>"] = cmp.mapping.confirm({ select = false }),
              ["<Tab>"] = cmp.mapping(function(fallback)
                if cmp.visible() then
                  cmp.select_next_item()
                elseif luasnip.expand_or_locally_jumpable() then
                  luasnip.expand_or_jump()
                else
                  fallback()
                end
              end, { "i", "s" }),
              ["<S-Tab>"] = cmp.mapping(function(fallback)
                if cmp.visible() then
                  cmp.select_prev_item()
                elseif luasnip.locally_jumpable(-1) then
                  luasnip.jump(-1)
                else
                  fallback()
                end
              end, { "i", "s" }),
            })
            opts.sources = {
              { name = "nvim_lsp" },
              { name = "luasnip" },
              { name = "buffer" },
              { name = "path" },
            }
            return opts
          end },

          { "nvim-mini/mini.pairs", enabled = false },
          { "windwp/nvim-autopairs", opts = { check_ts = true },
            config = function(_, opts)
              local autopairs = require("nvim-autopairs")
              autopairs.setup(opts)
              require("cmp").event:on(
                "confirm_done",
                require("nvim-autopairs.completion.cmp").on_confirm_done()
              )
            end },
          { "kylechui/nvim-surround", opts = {} },

          { "akinsho/toggleterm.nvim", lazy = false, opts = {
            size = 20,
            open_mapping = [[<c-\>]],
            direction = "float",
            shade_terminals = true,
            start_in_insert = true,
            persist_size = true,
            close_on_exit = true,
          }, keys = {
            { "<leader>tt", "<cmd>ToggleTerm direction=float<cr>", desc = "Терминал (float)" },
            { "<leader>tb", "<cmd>ToggleTerm direction=horizontal size=15<cr>", desc = "Терминал (снизу)" },
          } },

          { "folke/trouble.nvim", keys = {
            { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Диагностика (Trouble)" },
            { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Диагностика буфера" },
            { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix" },
            { "<leader>xl", "<cmd>Trouble loclist toggle<cr>", desc = "Loclist" },
            { "<leader>xs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Символы" },
          } },

          { "folke/which-key.nvim", opts = {
            preset = "classic",
            win = { border = "rounded" },
            icons = { breadcrumb = "»", separator = "➜", group = "+" },
          } },

          { "nvim-treesitter/nvim-treesitter",
            build = function() end,
            opts = function(_, opts)
              opts.ensure_installed = {}
              return opts
            end,
          },
        },
        defaults = { lazy = true },
        dev = {
          path = "${lazyFarm}",
          patterns = { "" },
          fallback = true,
        },
        checker = { enabled = false },
        change_detection = { enabled = false, notify = false },
        ui = { border = "rounded" },
      })
    '';
  };

  xdg.configFile = {
    "nvim/lua/config/options.lua".source = ./lua/config/options.lua;
    "nvim/lua/config/autocmds.lua".source = ./lua/config/autocmds.lua;
  };
}
