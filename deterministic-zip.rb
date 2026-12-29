# Documentation: https://www.rubydoc.info/github/Homebrew/brew/master/Formula

class DeterministicZip < Formula
    desc "Simple (almost drop-in) replacement for zip that produces deterministic files."
    version "7.1.1"

    on_macos do
      on_intel do
        url "https://github.com/timo-reymann/deterministic-zip/releases/download/7.1.1/deterministic-zip_darwin-amd64"
        sha256 "d8d239597c802e24e030f6284492be13b3b732572ced2b79ad1598aec7282894"
      end
      on_arm do
        url "https://github.com/timo-reymann/deterministic-zip/releases/download/7.1.1/deterministic-zip_darwin-arm64"
        sha256 "dcd0a7badc9ec63d5042d505a5b64cc8f49730b6594e4c8d295cbdbe3d15c3f3"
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

