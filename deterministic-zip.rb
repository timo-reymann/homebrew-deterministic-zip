# Documentation: https://www.rubydoc.info/github/Homebrew/brew/master/Formula

class DeterministicZip < Formula
    desc "Simple (almost drop-in) replacement for zip that produces deterministic files."
    version "v7.1.0"

    on_macos do
      on_intel do
        url "https://github.com/timo-reymann/deterministic-zip/releases/download/v7.1.0/deterministic-zip_darwin-amd64"
        sha256 "75b4436d21d7f75ad0635e1a338e092fab38b302388f97568326c715c90e97c7"
      end
      on_arm do
        url "https://github.com/timo-reymann/deterministic-zip/releases/download/v7.1.0/deterministic-zip_darwin-arm64"
        sha256 "2fce9e44b2081cc05556c653b5e2a1cfc2eee1b7aa9465251f9361ea0793e292"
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

