# Documentation: https://www.rubydoc.info/github/Homebrew/brew/master/Formula

class DeterministicZip < Formula
    desc "Simple (almost drop-in) replacement for zip that produces deterministic files."
    version "7.1.0"

    on_macos do
      on_intel do
        url "https://github.com/timo-reymann/deterministic-zip/releases/download/7.1.0/deterministic-zip_darwin-amd64"
        sha256 "b080f3c378f09131166848a504ff62f3d29394f89b36c3564963d45b0ca07abc"
      end
      on_arm do
        url "https://github.com/timo-reymann/deterministic-zip/releases/download/7.1.0/deterministic-zip_darwin-arm64"
        sha256 "9814a93f65b7a3519fc05228baa60b2f87746da846532d1ca2c94e6bded23f72"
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

