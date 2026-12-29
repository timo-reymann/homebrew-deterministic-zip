# Documentation: https://www.rubydoc.info/github/Homebrew/brew/master/Formula

class DeterministicZip < Formula
    desc "Simple (almost drop-in) replacement for zip that produces deterministic files."
    version "7.2.0"

    on_macos do
      on_intel do
        url "https://github.com/timo-reymann/deterministic-zip/releases/download/7.2.0/deterministic-zip_darwin-amd64"
        sha256 "29dad72e9379b5cf3eb8acf1ac0c2522ba036fc6e0f1e91c3b286957e9b43f93"
      end
      on_arm do
        url "https://github.com/timo-reymann/deterministic-zip/releases/download/7.2.0/deterministic-zip_darwin-arm64"
        sha256 "d2feeecb08c48746e46b5db7eb6b1d920b2f1f776396fcded77ec56fae93c6c3"
      end
    end

    def install
        if Hardware::CPU.arm?
            bin.install "deterministic-zip_darwin-arm64" => "deterministic-zip"
        else
            bin.install "deterministic-zip_darwin-amd64" => "deterministic-zip"
        end
    end

    test do
      system "false"
    end
  end

