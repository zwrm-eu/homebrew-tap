class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.40.43"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.43/zwrm-darwin-arm64"
      sha256 "bbc084ffb40925ca4956c3c1fce393c80ce6a44c43176a1afa3af731bc321f9e"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.43/zwrm-darwin-amd64"
      sha256 "2d1d1bfcd5808e01a78043515e51920e77ce19990ca10deaf7c33dd3f641e269"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.43/zwrm-linux-arm64"
      sha256 "79f79702d7d1a3438138fb3e29e2584e3715c638b3fc57bcba86bde17cdd269f"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.43/zwrm-linux-amd64"
      sha256 "3dd38397adea3d61312c4d333875e9dd703f5ccea4d97fa1a50cefe9fa59c39e"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
