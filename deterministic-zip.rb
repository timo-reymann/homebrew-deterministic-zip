# Documentation: https://www.rubydoc.info/github/Homebrew/brew/master/Formula

class DeterministicZip < Formula
    desc "Simple (almost drop-in) replacement for zip that produces deterministic files."
    version "v7.1.1"

    on_macos do
      on_intel do
        url "https://github.com/timo-reymann/deterministic-zip/releases/download/v7.1.1/deterministic-zip_darwin-amd64"
        sha256 "3a4fdf9941de960284fe2deb2621bf67af0df6697ef17855236b7dffb06aa211"
      end
      on_arm do
        url "https://github.com/timo-reymann/deterministic-zip/releases/download/v7.1.1/deterministic-zip_darwin-arm64"
        sha256 "2e2036b36e9b4521a773b75eba51ee234c71529d7a5ff96960b55b8bc045275e"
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

