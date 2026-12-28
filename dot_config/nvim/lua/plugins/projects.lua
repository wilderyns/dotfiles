return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        projects = {
          -- Automatically discover projects
          dev = {
            vim.fn.expand("~/Projects"),
          },

          -- Search nested directories
          max_depth = 6,

          -- Include previously opened projects
          recent = true,

          -- Project root indicators
          patterns = {
            -- Version control
            ".git",
            ".hg",
            ".svn",

            -- PHP / Symfony
            "composer.json",
            "symfony.lock",

            -- JavaScript / TypeScript
            "package.json",

            -- Go
            "go.mod",
            "go.work",

            -- Rust
            "Cargo.toml",

            -- Python
            "pyproject.toml",
            "requirements.txt",
            "setup.py",

            -- Ruby / Rails
            "Gemfile",

            -- Flutter / Dart
            "pubspec.yaml",

            -- Java / Kotlin
            "pom.xml",
            "build.gradle",
            "build.gradle.kts",

            -- Infrastructure
            "compose.yaml",
            "compose.yml",
            "docker-compose.yml",
            "docker-compose.yaml",

            -- General
            "Makefile",
            "Justfile",
            ".projectile",
            ".nvim.lua",
          },
        },
      },
    },
  },
}
