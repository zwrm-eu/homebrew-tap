class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.15/zwrm-darwin-arm64"
      sha256 "150f4e3e9dfe074f12ede7a71a9f56f571c8d46604024df27c0c6fc8a7ddd01d"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.15/zwrm-darwin-amd64"
      sha256 "634f9c0a7122a8c47b17600178559c04e5a0b2a5394cf9aa8481d85e5945bbf1"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.15/zwrm-linux-arm64"
      sha256 "bff1e90f83bc776da416d7c0ad415517e57b7cb24b52afd1f15e0a1afd9e0352"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.15/zwrm-linux-amd64"
      sha256 "a8badc984b2b5a965e98db3622157b8fa8220c5525467f20b775e4e6d55b5683"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
