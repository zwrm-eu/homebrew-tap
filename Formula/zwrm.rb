class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.44.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.0/zwrm-darwin-arm64"
      sha256 "b8487aadfb23b6e067ff92da1bc6cffd60ec0de8743639f4ea5596cb1f2c9819"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.0/zwrm-darwin-amd64"
      sha256 "4034ff11ef28e8904483348fa06080dce776a402be4974957909aa29e0afab84"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.0/zwrm-linux-arm64"
      sha256 "4ed517347a7d3018c2d472d91c8e7be794b3205aa0a31f05bedf97e260e4255c"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.0/zwrm-linux-amd64"
      sha256 "787ced739c5842a9dc52a4ff5ed468ace84f8c82007542dba1a93dca715c43db"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
