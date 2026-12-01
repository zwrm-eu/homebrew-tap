class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.40.42"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.42/zwrm-darwin-arm64"
      sha256 "dd054964ee513ef00758095aa58fd10f54d1bb9178f661e3edef154a232d034c"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.42/zwrm-darwin-amd64"
      sha256 "5813f08e6411a9fddbc4a58c72b32b1850d5443fa0274f0dd1ada110d80075d8"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.42/zwrm-linux-arm64"
      sha256 "b5110289bc19e8cc053c9e0b47f28db3e77370bdec01261a292908288940aea4"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.42/zwrm-linux-amd64"
      sha256 "18a0b04ee1549daccb57beda3dc926e717004b0df0cc4b919ef2466e0b81bfa3"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
