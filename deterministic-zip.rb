# Documentation: https://www.rubydoc.info/github/Homebrew/brew/master/Formula

class DeterministicZip < Formula
    desc "Simple (almost drop-in) replacement for zip that produces deterministic files."
    version "7.1.1"

    on_macos do
      on_intel do
        url "https://github.com/timo-reymann/deterministic-zip/releases/download/7.1.1/deterministic-zip_darwin-amd64"
        sha256 "526a5ddffc7ba8b2e8a852e49144cd0e120496b4901de9fd7203ba918852e867"
      end
      on_arm do
        url "https://github.com/timo-reymann/deterministic-zip/releases/download/7.1.1/deterministic-zip_darwin-arm64"
        sha256 "0b2e988b2d38dd36e3c64c1e3755139e6e41f41a2f2857ab9ef0d4a662fb9325"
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

