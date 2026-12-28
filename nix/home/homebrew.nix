# docs: https://daiderd.com/nix-darwin/manual/index.html#opt-homebrew.enable

{
  enable = true;

  taps = [
    "akiomik/dev"                     # safe-chain
    "homebrew/test-bot"               # brew test-bot
    "kayac/tap"                       # ecspresso
    "atlassian/homebrew-acli"         # acli
    "messense/macos-cross-toolchains" # aarch64-unknown-linux-gnu
    "probe-rs/probe-rs"               # probe-rs
  ];

  brews = [
    # File Format
    "brotli"
    "snappy"
    "webp"
    "zstd"

    # Editor
    "emacs" # for agda
    "neovim"

    # Language
    "agda"
    "mise"
    "odin"
    "rustup"

    # Language server
    "elixir-ls"
    "ruby-lsp"
    "solargraph"

    # Package Manager
    "cocoapods"
    "mas"
    "uv"
    "yarn"

    # Build Tool
    "aarch64-unknown-linux-gnu" # bela
    "just"
    "llvm" # incl. clang-format and clang-tidy
    "make"
    "meson"
    "ninja"
    "rgbds" # disasm for DMG(GB)
    "sccache"
    "wasm-pack"

    # Linter & Formatter
    "actionlint"
    "biome"
    "ruff"
    "shfmt"
    "staticcheck"
    "tflint"
    "typos-cli"

    # Git
    "gh"
    "ghq"
    "gibo"
    "git"
    "git-delta"
    "git-lfs"

    # AWS
    "awscli"
    "copilot"
    "ecspresso"

    # SaaS
    "acli"

    # Container
    "colima"
    "container"
    "docker"
    "docker-completion"
    "docker-compose"

    # Performance
    "htop"
    "hyperfine"
    "k6"
    "samply"

    # Audio & Video
    "ffmpeg"
    "flac"
    "yt-dlp"

    # Image
    "imagemagick"

    # Utility
    "coreutils"
    "fdupes"
    "gnu-sed"
    "gnupg"
    "jq"
    "peco"
    "probe-rs"
    "ripgrep"
    "sd"
    "tokei"
    "tree"

    # Network Tools
    "curl"
    "iperf3"
    "openssh"
    "websocat"
    "wget"

    # Terminal
    "tmux"
    "tpm"

    # Database
    "postgresql@15"
    "redis"

    # Shell
    "starship"
    "zplug"
    "zsh-syntax-highlighting"

    # Security
    "age"
    "govulncheck"
    "safe-chain"
    "trivy"

    # AI
    "ollama"
    "opencode"
    "rtk"
  ];

  casks = [
    # 📕Books
    "kindle"

    # 💼Business
    "adobe-acrobat-reader"
    "slack"
    "zoom"

    # 🛠️Developer Tools
    "android-studio"
    "chromedriver"
    "docker"
    "hex-fiend"
    "intellij-idea-ce"
    "kiro"
    "leapp"
    "ngrok"
    "proxyman"
    "rapidapi"
    "raspberry-pi-imager"
    "session-manager-plugin" # for leapp
    "utm"
    "visual-studio-code"
    "vmware-fusion"

    # 🎓Education

    # 🍿Entertainment
    
    # 💳Finance
    "tradingview"

    # 🍽️Food & Drink

    # 🎮Games
    "curseforge"
    "minecraft"
    "sameboy"
    "steam"

    # 🎨Graphics & Design
    "affinity-designer"
    "affinity-publisher"
    "figma"
    "kicad"

    # 🚲Health & Fitness

    # 🎈Kids

    # 🛋️Lifestyle

    # 📰Magazines & Newspapers

    # 🩺Medical

    # 🎵Music
    "arturia-software-center"
    "audacity"
    "blackhole-2ch"
    "elektron-overbridge"
    "elektron-transfer"
    "ik-product-manager"
    "ilok-license-manager"
    "izotope-product-portal"
    "musescore"
    "native-access"
    "sysex-librarian"

    # 🧭Navigation

    # 🆕News

    # 📷Photo & Video
    "affinity-photo"
    "blu-ray-player"
    "fujifilm-x-raw-studio"
    "obs"

    # 🚀Productivity
    "bitwarden"
    "chatgpt"
    "claude"
    "claude-code"
    "claude-duet"
    "cloudflare-warp"
    "codex"
    "deepl"
    "dropbox"
    "firefox"
    "google-chrome"
    "malwarebytes"
    "notion"
    "raycast"
    "rectangle"
    "rustdesk"
    "synologyassistant"
    "tor-browser"

    # 👀Reference

    # 🧩Safari Extensions

    # 🛍️Shopping

    # 💬Social Networking
    "discord"
    "keybase"

    # ⚽️Sports

    # 🧮Utility
    "appcleaner"
    "hhkb-keymap-tool"
    "keepingyouawake"
    "the-unarchiver"

    # 🌤️Weather

    # TODO: Add the followings
    # "bsnes+"
    # "uvi-portal"
    # "toast-20-titanium"
    # "blackmagic-media-express"
    # "beringer-vintage"
    # "adsr-sample-manager"
  ];

  # Mac App Store using mas
  # NOTE: iOS & iPadOS apps are currently not supported
  # https://github.com/mas-cli/mas
  masApps = {
    ADGUARD_FOR_SAFARI = 1440147259;
    BITWARDEN = 1352778147;
    GARAGEBAND = 682658836;
    # HAYAEMON = 717639970;
    IMOVIE = 408981434;
    KEYNOTE = 409183694;
    LADIOCAST = 411213048;
    LINE = 539883307;
    NOSTORE = 1666553677;
    NUMBERS = 409203825;
    PAGES = 409201541;
    SAVE_TO_RAINDROP = 1549370672;
    SLACK = 803453959;
    TAILSCALE = 1475387142;
  };
}
