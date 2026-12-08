class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.25"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.25/zwrm-darwin-arm64"
      sha256 "9bc479bf7242701d7f8757ccc72ffce197b2a6f429298ff1fb9d8f0f24c44b18"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.25/zwrm-darwin-amd64"
      sha256 "b40526ca6daa5c79e75b8014f622b577aa0cdf9f1634b9b4719e80bfa7bd8475"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.25/zwrm-linux-arm64"
      sha256 "70d6307254b3e8a77d9cbc5e1e2c184aef686c33e5d44164a9861427802d6f32"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.25/zwrm-linux-amd64"
      sha256 "86c24059efc18e7f003378d9e36aeadd614bb83c4ba0697864d934acc0cf3313"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
