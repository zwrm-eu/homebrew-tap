class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.8/zwrm-darwin-arm64"
      sha256 "b4a2f216ef61158baa0ff676d6052e7c2e859de7c825b40181e0700565c6e575"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.8/zwrm-darwin-amd64"
      sha256 "31df10e26c8bf1b73ccbe8dbbe3d0144c240867d2a94b61a1b12fb51213b5e5f"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.8/zwrm-linux-arm64"
      sha256 "4afce3c6d5805d79be62dedfd34d10bba460fe50dddbf55c8e7455c27879c219"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.8/zwrm-linux-amd64"
      sha256 "d984b87ba84575b391d094f977a40cd5b113a284621b9df085c9a02816c0deda"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
