# Documentation: https://www.rubydoc.info/github/Homebrew/brew/master/Formula

class DeterministicZip < Formula
    desc "Simple (almost drop-in) replacement for zip that produces deterministic files."
    version "7.2.1"

    on_macos do
      on_intel do
        url "https://github.com/timo-reymann/deterministic-zip/releases/download/7.2.1/deterministic-zip_darwin-amd64"
        sha256 "efb59bbba3110b56685bc8b5c3b5253ed45fb558d235ea1398a2f78343f24fc3"
      end
      on_arm do
        url "https://github.com/timo-reymann/deterministic-zip/releases/download/7.2.1/deterministic-zip_darwin-arm64"
        sha256 "95293b4a6a3cac41cdb780dd4222fd5805b385c40018830c236409c9aa8aa085"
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

