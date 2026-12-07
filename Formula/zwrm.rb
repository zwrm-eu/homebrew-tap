class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.20"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.20/zwrm-darwin-arm64"
      sha256 "d0829c386fc545b65ee28fac745ee478be0a4d5b2d70bbf25fe16d3b1a28c5f4"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.20/zwrm-darwin-amd64"
      sha256 "eb22b3a75cf0e31514f0ab9faf316ed31464f66e50589d82f5ab1a3b55891ce3"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.20/zwrm-linux-arm64"
      sha256 "57831db8e53fbdb1d96e2d1f3d04b5d1aadc4d16f1f1aae9934adb0ba25221de"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.20/zwrm-linux-amd64"
      sha256 "0c3d24f07916867637497a77416e317916092dee61a15541dd3136c2418663ce"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
