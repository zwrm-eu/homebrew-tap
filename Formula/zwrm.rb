class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.27"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.27/zwrm-darwin-arm64"
      sha256 "9d48a4c0224b04d543d58094dffcf3b433f7de303dfce00d0fd5f62eb85e863d"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.27/zwrm-darwin-amd64"
      sha256 "4f58ba3361bab6444f7b97ba810e1f7acb9748f6777fd42c911e6e3484fd70f6"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.27/zwrm-linux-arm64"
      sha256 "72dc031b3c005744cee591ab6126330f7e770fb9afa81ba32a1a478db39309b7"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.27/zwrm-linux-amd64"
      sha256 "2a25cc41c12d79255fb0c04f3159b5351023a3b26c4dd820eff4fac428941d91"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
