# Documentation: https://www.rubydoc.info/github/Homebrew/brew/master/Formula

class DeterministicZip < Formula
    desc "Simple (almost drop-in) replacement for zip that produces deterministic files."
    version "7.1.1"

    on_macos do
      on_intel do
        url "https://github.com/timo-reymann/deterministic-zip/releases/download/7.1.1/deterministic-zip_darwin-amd64"
        sha256 "12edfd98c91bdf410f354437f4f1cbfd41cc0d9d04bdf013ca82f8e745b73c8a"
      end
      on_arm do
        url "https://github.com/timo-reymann/deterministic-zip/releases/download/7.1.1/deterministic-zip_darwin-arm64"
        sha256 "5ce1ac433dd30de065a8428bded9d93995f39d0500a443ba073eb483c4580f43"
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

