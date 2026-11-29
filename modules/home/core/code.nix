{ pkgs, ... }: let
  nixd-flake-hostname = "thinkpad";
in {
  programs.zed-editor = {
    enable = true;
    package = pkgs.zed-editor;
    extensions = [
      "wakatime" "discord-presence"
      "catppuccin" "catppuccin-icons"
      "github-theme" "github-theme"
      "codebook" "emmet"
      "git-firefly" "nix"
      "html" "html-snippets"
      "svelte" "svelte-snippets"
    ];
    userSettings = {
      diff_view_style =  "unified";
      cli_default_open_behavior = "existing_window";
      format_on_save = "off";
      vim_mode = true;
      git.inline_blame.enabled = true;
      gutter.line_numbers = true;
      relative_line_numbers = "enabled";
      minimap.show = "never";
      autosave.after_delay.milliseconds = 1000;
      tab_size = 2;
      ui_font_size = 16;
      buffer_font_size = 15;
      base_keymap = "VSCode";
      file_types.tailwindcss = [ "*.css" ];
      auto_install_extensions.catppuccin-icons = true;
      icon_theme = "Catppuccin Mocha";
      git_panel.tree_view = true;
      diagnostics = {
        button = true;
        include_warnings = true;
        inline = {
          enabled = true;
          update_debounce_ms = 150;
          padding = 4;
          min_column = 0;
          max_severity = null;
        };
      };
      agent = {
        threads_sidebar.position = "right";
        tool_permissions.default = "allow";
        default_model = {
          provider = "9router";
          model = "claude-auto-route";
          effort = "low";
          enable_thinking = true;
        };
      };
      language_models = {
        ollama.api_url = "http://localhost:11434";
        openai_compatible = {
          "9router" = {
            api_url = "https://ai-router.proxy.satr14.my.id/v1";
            available_models = map (name: {
              inherit name;
              max_tokens = 1000000;
              max_output_tokens = 64000;
              capabilities = {
                tools = true;
                images = false;
                parallel_tool_calls = false;
                prompt_cache_key = false;
                chat_completions = false;
                interleaved_reasoning = false;
                max_tokens_parameter = false;
              };
            }) [
              "claude-fallbacks" "claude-auto-route" "paid-smart-route"
              # "claude-haiku-5.5" "claude-sonnet-5.5" "claude-opus-5.5"
              # "deepseek-v4-flash" "deepseek-v4-pro"
              # "kimi-k3" "glm-5.3"
            ];
          };
        };
      };
      theme = {
        mode = "dark";
        light = "Catppuccin Mocha (sapphire)";
        dark = "Catppuccin Mocha (sapphire)";
      };
      languages = {
        Svelte = {
          auto_indent = "preserve_indent";
          tab_size = 2;
        };
        HTML = {
          auto_indent = "preserve_indent";
          tab_size = 4;
        };
        CSS.language_servers = [
          "tailwindcss-intellisense-css"
          "!vscode-css-language-server"
          "..."
        ];
        Nix.language_servers = [
          "nixd"
          "!nil"
          "..."
        ];
      };
      lsp = {
        nixd.settings.options = {
          nixos.expr = "(builtins.getFlake (builtins.toString ./.)).nixosConfigurations.${nixd-flake-hostname}.options";
          home-manager.expr = "(builtins.getFlake (builtins.toString ./.)).nixosConfigurations.${nixd-flake-hostname}.options.home-manager.users.type.getSubOptions []";
        };
        tailwindcss-language-server.settings = {
          classFunctions = [ "cva" "cx" ];
          experimental.classRegex = [ "[cls|className]\\s\\:\\=\\s\"([^\"]*)" ];
        };
        discord_presence.initialization_options = {
          application_id = "1263505205522337886";
          base_icons_url = "https://raw.githubusercontent.com/xhyrom/zed-discord-presence/main/assets/icons/";
          state = "Working on {filename}";
          details = "In {workspace}";
          large_image = "{base_icons_url}/{language:lo}.png";
          large_text = "{language:u}";
          small_image = "{base_icons_url}/zed.png";
          small_text = "Zed";
          git_integration = true;
          idle = {
            timeout = 300;
            action = "change_activity";
            state = "Idling";
            details = "In Zed";
            large_image = "{base_icons_url}/zed.png";
            large_text = "Zed";
            small_image = "{base_icons_url}/idle.png";
            small_text = "Idle";
          };
        };
      };
    };
  };
}